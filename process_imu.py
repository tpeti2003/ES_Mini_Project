import csv
import glob
import os
import numpy as np
from scipy.signal import butter, firwin, lfilter

DATASET_DIR = "dataset"
CLASSES = ["circle", "square", "triangle", "stroke", "idle"]

FS_HZ = 100.0
CUTOFF_HZ = 12.0
FIR_TAPS = 15
WINDOW_LEN = 100  # 100 mintavételi lépés x 6 csatorna = 600 bájt

ACC_SENS_G = 0.000122     # +/- 4g -> g
GYRO_SENS_DPS = 0.0175    # +/- 500 dps -> deg/s
CHANNELS = ["ax", "ay", "az", "gx", "gy", "gz"]
SCALES = [ACC_SENS_G, ACC_SENS_G, ACC_SENS_G, GYRO_SENS_DPS, GYRO_SENS_DPS, GYRO_SENS_DPS]


def get_filter_coeffs():
    fir_b = firwin(numtaps=FIR_TAPS, cutoff=CUTOFF_HZ, fs=FS_HZ).astype(np.float32)
    iir_b, iir_a = butter(N=2, Wn=CUTOFF_HZ, btype="low", fs=FS_HZ)
    return fir_b, iir_b.astype(np.float32), iir_a.astype(np.float32)


def load_csv_6axis(filepath: str):
    rows = []
    with open(filepath, "r") as f:
        reader = csv.DictReader(f)
        for r in reader:
            rows.append({k: float(v) for k, v in r.items()})
    btn = np.array([r["btn"] for r in rows], dtype=np.int32)
    sig = np.column_stack([
        np.array([r[ch] for r in rows], dtype=np.float32) * sc
        for ch, sc in zip(CHANNELS, SCALES)
    ])
    return sig, btn


def extract_window(sig: np.ndarray, btn: np.ndarray, filter_mode: str, fir_b, iir_b, iir_a) -> np.ndarray:
    # 1. Nyugalmi (btn == 0) baseline levonasa (gyro bias + statikus gravitacios komponens)
    idle_mask = btn == 0
    if np.sum(idle_mask) >= 5:
        baseline = np.mean(sig[idle_mask], axis=0)
    else:
        baseline = np.mean(sig[:5], axis=0)
    sig_zeroed = sig - baseline

    # 2. Kauzalis szures a teljes felvetelen (tranziens lecseng a pre-pufferben)
    if filter_mode == "fir":
        sig_filt = np.column_stack([lfilter(fir_b, [1.0], sig_zeroed[:, c]) for c in range(6)])
    elif filter_mode == "iir":
        sig_filt = np.column_stack([lfilter(iir_b, iir_a, sig_zeroed[:, c]) for c in range(6)])
    else:
        sig_filt = sig_zeroed

    # 3. Aktiv szakasz (btn == 1) idobeli atmeretezese fix WINDOW_LEN=100 lepesre
    active = sig_filt[btn == 1]
    if len(active) < 2:
        return np.zeros((WINDOW_LEN, 6), dtype=np.float32)

    t_old = np.linspace(0.0, 1.0, len(active))
    t_new = np.linspace(0.0, 1.0, WINDOW_LEN)
    win = np.column_stack([np.interp(t_new, t_old, active[:, c]) for c in range(6)])
    return win.astype(np.float32)


def stratified_split(y: np.ndarray, seed: int = 42):
    rng = np.random.default_rng(seed)
    train_idx, val_idx, test_idx = [], [], []
    for cls_id in range(len(CLASSES)):
        idx = np.where(y == cls_id)[0]
        rng.shuffle(idx)
        n = len(idx)
        n_test = max(1, int(round(0.15 * n)))
        n_val = max(1, int(round(0.15 * n)))
        test_idx.extend(idx[:n_test])
        val_idx.extend(idx[n_test:n_test + n_val])
        train_idx.extend(idx[n_test + n_val:])
    return np.array(train_idx), np.array(val_idx), np.array(test_idx)


def main():
    fir_b, iir_b, iir_a = get_filter_coeffs()
    records = []
    labels = []

    for label_idx, cls in enumerate(CLASSES):
        files = sorted(glob.glob(os.path.join(DATASET_DIR, cls, "*.csv")))
        for fp in files:
            sig, btn = load_csv_6axis(fp)
            if np.sum(btn == 1) >= 10:
                records.append((sig, btn))
                labels.append(label_idx)

    if not records:
        print("Error: No CSV files in the 'dataset/' folder!")
        return

    y_all = np.array(labels, dtype=np.int64)
    tr_idx, va_idx, te_idx = stratified_split(y_all)
    print(f"All recordings: {len(y_all)} | Train: {len(tr_idx)}, Val: {len(va_idx)}, Test: {len(te_idx)}")

    for mode in ["raw", "fir", "iir"]:
        X_all = np.stack([extract_window(sig, btn, mode, fir_b, iir_b, iir_a) for sig, btn in records])

        # Normalizacio illesztese KIZAROLAG a train halmazon (adatszivargas elkerulese)
        X_tr = X_all[tr_idx]
        norm_mean = np.mean(X_tr, axis=(0, 1)).astype(np.float32)
        norm_std = (np.std(X_tr, axis=(0, 1)) + 1e-6).astype(np.float32)

        X_norm = (X_all - norm_mean) / norm_std

        out_name = f"dataset_{mode}.npz"
        np.savez(
            out_name,
            X_train=X_norm[tr_idx], y_train=y_all[tr_idx],
            X_val=X_norm[va_idx],     y_val=y_all[va_idx],
            X_test=X_norm[te_idx],   y_test=y_all[te_idx],
            norm_mean=norm_mean, norm_std=norm_std,
            fir_b=fir_b, iir_b=iir_b, iir_a=iir_a
        )
        print(f"Saved: {out_name} -> X_train={X_norm[tr_idx].shape}")


if __name__ == "__main__":
    main()
