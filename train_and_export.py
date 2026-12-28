import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import TensorDataset, DataLoader

CLASSES = ["circle", "square", "triangle", "stroke", "idle"]
NUM_CLASSES = 5
DEPLOY_FILTER = "iir"   # "iir" vagy "fir" (ezt exportalja a HLS header fajlokba)
SNN_STEPS = 20          # 100 minta -> 20 idolepes (5 minta/lepes)
SPIKE_THRESH = 0.35     # Delta-kuszob a spike kodolashoz
LIF_BETA = 0.875        # 7/8 = 1 - 2^-3 (hardverben bit-shift!)
LIF_THRESH = 1.0


# --- 1D CNN ARCHITEKTURA ---
class GestureCNN1D(nn.Module):
    def __init__(self):
        super().__init__()
        self.conv1 = nn.Conv1d(6, 16, kernel_size=5, stride=2, padding=2)
        self.conv2 = nn.Conv1d(16, 24, kernel_size=3, stride=2, padding=1)
        self.fc = nn.Linear(24, NUM_CLASSES)

    def forward(self, x):
        # x: (B, 100, 6) -> (B, 6, 100)
        x = x.permute(0, 2, 1)
        x = F.relu(self.conv1(x))     # (B, 16, 50)
        x = F.max_pool1d(x, 2)        # (B, 16, 25)
        x = F.relu(self.conv2(x))     # (B, 24, 13)
        x = x.mean(dim=-1)            # Global Average Pooling -> (B, 24)
        return self.fc(x)             # (B, 5)


# --- TEMPORALIS SNN (LIF + SURROGATE GRADIENT) ---
class SurrogateSpike(torch.autograd.Function):
    @staticmethod
    def forward(ctx, mem_minus_th):
        ctx.save_for_backward(mem_minus_th)
        return (mem_minus_th >= 0.0).float()

    @staticmethod
    def backward(ctx, grad_output):
        (mem_minus_th,) = ctx.saved_tensors
        grad = grad_output / (1.0 + 10.0 * torch.abs(mem_minus_th)) ** 2
        return grad


def encode_delta_spikes(x: torch.Tensor) -> torch.Tensor:
    # x: (B, 100, 6) -> 20 idolepesre tomoritve (5 minta atlagolasa lepesenkent)
    # Kimenet: (B, 20, 12) - csatornankent ON (+delta) es OFF (-delta) tuske
    B = x.shape[0]
    x_bins = x.view(B, SNN_STEPS, 5, 6).mean(dim=2)  # (B, 20, 6)
    diff = torch.zeros_like(x_bins)
    diff[:, 0, :] = x_bins[:, 0, :]
    diff[:, 1:, :] = x_bins[:, 1:, :] - x_bins[:, :-1, :]
    on_spikes = (diff > SPIKE_THRESH).float()
    off_spikes = (diff < -SPIKE_THRESH).float()
    return torch.cat([on_spikes, off_spikes], dim=-1)  # (B, 20, 12)


class GestureSNN(nn.Module):
    def __init__(self):
        super().__init__()
        self.fc1 = nn.Linear(12, 32)
        self.fc2 = nn.Linear(32, 24)
        self.fc_out = nn.Linear(24, NUM_CLASSES)

    def forward(self, x, return_spikes=False):
        spikes_in = encode_delta_spikes(x)  # (B, 20, 12)
        B = x.shape[0]
        mem1 = torch.zeros(B, 32, device=x.device)
        mem2 = torch.zeros(B, 24, device=x.device)
        out_acc = torch.zeros(B, NUM_CLASSES, device=x.device)
        total_spikes = 0.0

        for t in range(SNN_STEPS):
            s0 = spikes_in[:, t, :]
            mem1 = LIF_BETA * mem1 + self.fc1(s0)
            s1 = SurrogateSpike.apply(mem1 - LIF_THRESH)
            mem1 = mem1 - s1 * LIF_THRESH

            mem2 = LIF_BETA * mem2 + self.fc2(s1)
            s2 = SurrogateSpike.apply(mem2 - LIF_THRESH)
            mem2 = mem2 - s2 * LIF_THRESH

            out_acc = out_acc + self.fc_out(s2)
            total_spikes += (s0.sum() + s1.sum() + s2.sum()).item()

        logits = out_acc / float(SNN_STEPS)
        if return_spikes:
            return logits, total_spikes / float(B)
        return logits


def evaluate_model(model, X_te, y_te, is_snn=False):
    model.eval()
    with torch.no_grad():
        xt = torch.tensor(X_te, dtype=torch.float32)
        if is_snn:
            logits, avg_spikes = model(xt, return_spikes=True)
        else:
            logits = model(xt)
            avg_spikes = 0.0
        preds = logits.argmax(dim=1).numpy()

    acc = np.mean(preds == y_te) * 100.0
    cm = np.zeros((NUM_CLASSES, NUM_CLASSES), dtype=int)
    for t, p in zip(y_te, preds):
        cm[t, p] += 1
    return acc, cm, avg_spikes


def train_one(model, data, epochs=120, lr=2e-3):
    opt = torch.optim.Adam(model.parameters(), lr=lr, weight_decay=1e-4)
    ds = TensorDataset(
        torch.tensor(data["X_train"], dtype=torch.float32),
        torch.tensor(data["y_train"], dtype=torch.long)
    )
    loader = DataLoader(ds, batch_size=16, shuffle=True)

    best_val = -1.0
    best_state = None
    for _ in range(epochs):
        model.train()
        for xb, yb in loader:
            opt.zero_grad()
            # Enyhe zaj-augmentacio a robusztusabb altalanositashoz
            xb_aug = xb + 0.05 * torch.randn_like(xb)
            loss = F.cross_entropy(model(xb_aug), yb)
            loss.backward()
            opt.step()

        val_acc, _, _ = evaluate_model(model, data["X_val"], data["y_val"])
        if val_acc >= best_val:
            best_val = val_acc
            best_state = {k: v.cpu().clone() for k, v in model.state_dict().items()}

    model.load_state_dict(best_state)
    return model


def format_c_array(name: str, arr: np.ndarray, ctype: str = "int8_t") -> str:
    flat = arr.flatten()
    vals = ", ".join(str(int(v)) if "int" in ctype else f"{float(v):.8f}f" for v in flat)
    return f"static const {ctype} {name}[{len(flat)}] = {{\n    {vals}\n}};\n\n"


def quantize_q(arr: np.ndarray, scale: float, bits: int = 8) -> np.ndarray:
    qmin, qmax = -(1 << (bits - 1)), (1 << (bits - 1)) - 1
    return np.clip(np.round(arr * scale), qmin, qmax).astype(np.int32)


def export_headers(cnn: GestureCNN1D, snn: GestureSNN, data):
    # Kozos elofeldolgozasi es szuro konstansok (PS oldalra is hasznalhato)
    common_hdr = (
        "#ifndef PREPROC_PARAMS_H\n#define PREPROC_PARAMS_H\n\n"
        f"#define FIR_TAPS {len(data['fir_b'])}\n"
        + format_c_array("FIR_B", data["fir_b"], "float")
        + format_c_array("IIR_B", data["iir_b"], "float")
        + format_c_array("IIR_A", data["iir_a"], "float")
        + format_c_array("NORM_MEAN", data["norm_mean"], "float")
        + format_c_array("NORM_STD", data["norm_std"], "float")
        + "#endif\n"
    )
    with open("preproc_params.h", "w") as f:
        f.write(common_hdr)

    # CNN sulyok exportja (Q1.6 -> scale=64, input Q3.4 -> scale=16)
    W_SCALE = 64.0
    IN_SCALE = 16.0
    c1_w = quantize_q(cnn.conv1.weight.detach().numpy(), W_SCALE, 8)
    c1_b = quantize_q(cnn.conv1.bias.detach().numpy(), W_SCALE * IN_SCALE, 32)
    c2_w = quantize_q(cnn.conv2.weight.detach().numpy(), W_SCALE, 8)
    c2_b = quantize_q(cnn.conv2.bias.detach().numpy(), W_SCALE * IN_SCALE, 32)
    fc_w = quantize_q(cnn.fc.weight.detach().numpy(), W_SCALE, 8)
    fc_b = quantize_q(cnn.fc.bias.detach().numpy(), W_SCALE * IN_SCALE, 32)

    with open("cnn_weights.h", "w") as f:
        f.write("#ifndef CNN_WEIGHTS_H\n#define CNN_WEIGHTS_H\n#include <stdint.h>\n\n")
        f.write(format_c_array("CNN_C1_W", c1_w, "int8_t"))
        f.write(format_c_array("CNN_C1_B", c1_b, "int32_t"))
        f.write(format_c_array("CNN_C2_W", c2_w, "int8_t"))
        f.write(format_c_array("CNN_C2_B", c2_b, "int32_t"))
        f.write(format_c_array("CNN_FC_W", fc_w, "int8_t"))
        f.write(format_c_array("CNN_FC_B", fc_b, "int32_t"))
        f.write("#endif\n")

    # SNN sulyok exportja (Q1.6 -> scale=64, LIF_THRESH=64)
    s1_w = quantize_q(snn.fc1.weight.detach().numpy(), W_SCALE, 8)
    s1_b = quantize_q(snn.fc1.bias.detach().numpy(), W_SCALE, 16)
    s2_w = quantize_q(snn.fc2.weight.detach().numpy(), W_SCALE, 8)
    s2_b = quantize_q(snn.fc2.bias.detach().numpy(), W_SCALE, 16)
    so_w = quantize_q(snn.fc_out.weight.detach().numpy(), W_SCALE, 8)
    so_b = quantize_q(snn.fc_out.bias.detach().numpy(), W_SCALE, 16)

    with open("snn_weights.h", "w") as f:
        f.write("#ifndef SNN_WEIGHTS_H\n#define SNN_WEIGHTS_H\n#include <stdint.h>\n\n")
        f.write(format_c_array("SNN_FC1_W", s1_w, "int8_t"))
        f.write(format_c_array("SNN_FC1_B", s1_b, "int16_t"))
        f.write(format_c_array("SNN_FC2_W", s2_w, "int8_t"))
        f.write(format_c_array("SNN_FC2_B", s2_b, "int16_t"))
        f.write(format_c_array("SNN_OUT_W", so_w, "int8_t"))
        f.write(format_c_array("SNN_OUT_B", so_b, "int16_t"))
        f.write("#endif\n")

    print("Exported: preproc_params.h, cnn_weights.h, snn_weights.h")


def main():
    torch.manual_seed(42)
    deploy_cnn, deploy_snn, deploy_data = None, None, None

    print("=== 6 CONFIGURATIONS EVALUATION ===")
    for mode in ["raw", "fir", "iir"]:
        data = np.load(f"dataset_{mode}.npz")

        cnn = train_one(GestureCNN1D(), data)
        cnn_acc, cnn_cm, _ = evaluate_model(cnn, data["X_test"], data["y_test"], is_snn=False)

        snn = train_one(GestureSNN(), data, epochs=150, lr=3e-3)
        snn_acc, snn_cm, avg_spk = evaluate_model(snn, data["X_test"], data["y_test"], is_snn=True)

        print(f"\n[{mode.upper()}] CNN Test Acc: {cnn_acc:.1f}% | SNN Test Acc: {snn_acc:.1f}% (Avg spikes/window: {avg_spk:.1f})")
        print("  CNN Confusion Matrix:\n", cnn_cm)
        print("  SNN Confusion Matrix:\n", snn_cm)

        if mode == DEPLOY_FILTER:
            deploy_cnn, deploy_snn, deploy_data = cnn, snn, data

    export_headers(deploy_cnn, deploy_snn, deploy_data)


if __name__ == "__main__":
    main()
