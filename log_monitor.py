def analyze_logs(log_file):
    counts = {"ERROR": 0, "WARN": 0, "CRITICAL": 0}
    alerts = []

    with open(log_file, mode="r") as file:
        for line in file:
            for level in counts:
                if f" {level} " in line:
                    counts[level] += 1
                    alerts.append(line.strip())

    print("\n--- Application Log Health Report ---")
    for level, count in counts.items():
        print(f"{level}: {count}")

    print("\n--- Flagged Events for Triage ---")
    for alert in alerts:
        print(f"- {alert}")

if __name__ == "__main__":
    analyze_logs("sample_app.log")
