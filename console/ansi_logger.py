# Kolorowy logger konsolowy z wykorzystaniem kodow ANSI
COLORS = {
    "INFO": "\033[94m",     # Niebieski
    "SUCCESS": "\033[92m",  # Zielony
    "WARN": "\033[93m",     # Zolty
    "ERROR": "\033[91m",    # Czerwony
    "RESET": "\033[0m"
}

def log_console(level: str, message: str) -> None:
    color = COLORS.get(level.upper(), "")
    reset = COLORS["RESET"]
    print(f"{color}[{level.upper()}]{reset} {message}")

def render_progress(current: int, total: int, width: int = 20) -> str:
    filled = int(width * current // total)
    bar = "#" * filled + "-" * (width - filled)
    percent = int(100 * current / total)
    return f"[{bar}] {percent}% ({current}/{total})"

# Szybki test w sandboxie
log_console("INFO", "Uruchamianie modulu konsoli...")
log_console("SUCCESS", "Polaczono z repozytorium sandbox")
log_console("WARN", "Wysokie zuzycie pamieci w buforze")
print("Postep zadan:", render_progress(7, 10))
