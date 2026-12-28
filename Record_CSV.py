import csv
import os
import select
import sys
import time
from collections import deque
import serial

# --- BEÁLLÍTÁSOK ---
PORT = "/dev/ttyUSB1"
BAUD = 115200
DATASET_DIR = "dataset"
CLASSES = ["circle", "square", "triangle", "stroke", "idle"]

PRE_SAMPLES = 25          # ~0.25 mp nyugalmi elő-puffer (btn=0) a gyro bias kalibrációhoz
MIN_ACTIVE_SAMPLES = 25   # Ennél rövidebb (<0.25 mp) gombnyomásokat eldobja

ACC_SENS_G = 0.000122     # +/- 4g -> 0.122 mg/LSB
GYRO_SENS_DPS = 0.0175    # +/- 500 dps -> 17.50 mdps/LSB


def parse_line(raw_line: str):
    parts = raw_line.split(",")
    if len(parts) not in (7, 8):
        return None
    try:
        vals = list(map(int, parts))
    except ValueError:
        return None
    if len(vals) == 7:
        ax, ay, az, gx, gy, gz, btn = vals
        en = -1  # Régi bitstream, amiben még nincs bekötve az en bit
    else:
        ax, ay, az, gx, gy, gz, btn, en = vals
    return ax, ay, az, gx, gy, gz, btn, en


def get_next_filepath(class_name: str) -> str:
    class_dir = os.path.join(DATASET_DIR, class_name)
    os.makedirs(class_dir, exist_ok=True)
    idx = 1
    while True:
        path = os.path.join(class_dir, f"{class_name}_{idx:03d}.csv")
        if not os.path.exists(path):
            return path
        idx += 1


def count_existing(class_name: str) -> int:
    class_dir = os.path.join(DATASET_DIR, class_name)
    if not os.path.isdir(class_dir):
        return 0
    return len([f for f in os.listdir(class_dir) if f.endswith(".csv")])


def enter_pressed() -> bool:
    return sys.stdin in select.select([sys.stdin], [], [], 0)[0]


def live_imu_test(ser: serial.Serial) -> None:
    ser.reset_input_buffer()
    history = deque(maxlen=25)
    last_print = 0.0

    print("\n=== LIVE IMU AND EN (SW0) TEST ===")
    print("Move the board and switch on the SW0 then press BTN2!")
    print("Press ENTER to go back to the main menu.\n")

    while True:
        if enter_pressed():
            sys.stdin.readline()
            print("\n\n--- Quitting test mode ---")
            break

        try:
            raw_line = ser.readline().decode("utf-8", errors="ignore").strip()
        except serial.SerialException as e:
            print(f"\n[ERROR] Serial port lost: {e}")
            break

        if not raw_line:
            continue

        parsed = parse_line(raw_line)
        if parsed is None:
            continue

        ax, ay, az, gx, gy, gz, btn, en = parsed
        history.append((ax, ay, az, gx, gy, gz))

        now = time.monotonic()
        if now - last_print >= 0.12:
            last_print = now
            en_str = "ON (1)" if en == 1 else ("OFF (0)" if en == 0 else "N/A")
            btn_str = "PRESSED (1)" if btn == 1 else "UNPRESSED (0)"

            # Állapot-ellenőrzés az utolsó 25 minta alapján
            if len(history) >= 10:
                unique_samples = len(set(history))
                if unique_samples <= 1 and (ax in (0, -1) and az in (0, -1)):
                    status = "[ERROR: Frozen sensor! Press BTN0 (rst)]"
                elif unique_samples <= 2:
                    status = "[WARNING: Constant value]"
                else:
                    status = "[OK: IMU is measuring live]"
            else:
                status = "[Data gathering...]"

            line = (
                f"\rSW0 (en): {en_str:<6} | BTN2: {btn_str:<14} | "
                f"ACC [g]: ({ax*ACC_SENS_G:+5.2f}, {ay*ACC_SENS_G:+5.2f}, {az*ACC_SENS_G:+5.2f}) | "
                f"GYRO [dps]: ({gx*GYRO_SENS_DPS:+6.1f}, {gy*GYRO_SENS_DPS:+6.1f}, {gz*GYRO_SENS_DPS:+6.1f}) | "
                f"{status}   "
            )
            print(line, end="", flush=True)


def record_class(ser: serial.Serial, class_name: str) -> None:
    pre_buffer = deque(maxlen=PRE_SAMPLES)
    active_buffer = []
    recording = False
    t_start = 0.0
    last_en = -1

    ser.reset_input_buffer()
    print(f"\n>>> Active class: [{class_name.upper()}] (existing files: {count_existing(class_name)})")
    print(">>> Press down BTN2 to draw! (Press ENTER to change class)")

    while True:
        if enter_pressed():
            sys.stdin.readline()
            print("\n--- Going back to menu ---")
            break

        try:
            raw_line = ser.readline().decode("utf-8", errors="ignore").strip()
        except serial.SerialException as e:
            print(f"\n[ERROR] Serial port lost: {e}")
            break

        if not raw_line:
            continue

        parsed = parse_line(raw_line)
        if parsed is None:
            continue

        ax, ay, az, gx, gy, gz, btn, en = parsed
        if en != last_en and en != -1:
            last_en = en
            print(f"  [INFO] SW0 (en) state: {'ON (1)' if en == 1 else 'OFF (0)'}")

        now_ms = int(time.monotonic() * 1000)

        if btn == 1:
            if not recording:
                recording = True
                t_start = now_ms
                active_buffer = [
                    (ts - t_start, a_x, a_y, a_z, g_x, g_y, g_z, 0)
                    for (ts, a_x, a_y, a_z, g_x, g_y, g_z) in pre_buffer
                ]
                print("  [RECORDING IN PROGRESS...]", end="\r", flush=True)

            active_buffer.append((now_ms - t_start, ax, ay, az, gx, gy, gz, 1))

        else:  # btn == 0
            if recording:
                recording = False
                active_count = sum(1 for row in active_buffer if row[7] == 1)

                if active_count >= MIN_ACTIVE_SAMPLES:
                    filepath = get_next_filepath(class_name)
                    with open(filepath, "w", newline="") as f:
                        writer = csv.writer(f)
                        writer.writerow(["t_ms", "ax", "ay", "az", "gx", "gy", "gz", "btn"])
                        writer.writerows(active_buffer)
                    total = count_existing(class_name)
                    print(f"  [SAVED] {filepath} ({active_count} active sample | total: {total})")
                else:
                    print(f"  [DISCARDED] Too short of a button press ({active_count} sample)           ")

                active_buffer = []
                pre_buffer.clear()
            else:
                pre_buffer.append((now_ms, ax, ay, az, gx, gy, gz))


def main() -> None:
    try:
        ser = serial.Serial(PORT, BAUD, timeout=0.1)
    except serial.SerialException as e:
        print(f"Error when opening serial port ({PORT}): {e}")
        print("Close the Vitis Serial Terminal and check the port: ls /dev/ttyUSB*")
        return

    with ser:
        while True:
            print("\n=== IMU SHAPE RECORDER ===")
            print("  0. Live IMU & EN Test  ")
            for i, cls in enumerate(CLASSES, start=1):
                print(f"  {i}. {cls:<10} ({count_existing(cls)} saved)")
            print("  q. Quit")

            choice = input("Choose an option (0-5 or q): ").strip().lower()
            if choice == "q":
                break
            if choice == "0":
                live_imu_test(ser)
            elif choice.isdigit() and 1 <= int(choice) <= len(CLASSES):
                record_class(ser, CLASSES[int(choice) - 1])
            else:
                print("Invalid choice")


if __name__ == "__main__":
    main()
