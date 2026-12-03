import time

# Prosty logger zapytań HTTP (Middleware)
def log_request(method: str, path: str, status_code: int, duration_ms: float) -> str:
    level = "INFO" if status_code < 400 else "ERROR"
    timestamp = time.strftime("%H:%M:%S")
    return f"[{timestamp}] [{level}] {method} {path} -> {status_code} ({duration_ms:.1f} ms)"

# Szybki test w sandboxie
print(log_request("GET", "/api/status", 200, 14.2))
print(log_request("POST", "/api/webhooks", 201, 48.7))
print(log_request("GET", "/api/secret", 403, 5.1))
