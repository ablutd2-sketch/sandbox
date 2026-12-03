import hmac
import hashlib
import secrets

def create_api_token(prefix: str = "sbx") -> str:
    return f"{prefix}_{secrets.token_hex(16)}"

def sign_payload(secret_key: str, payload: str) -> str:
    return hmac.new(
        secret_key.encode("utf-8"),
        payload.encode("utf-8"),
        hashlib.sha256
    ).hexdigest()

# Szybki test w sandboxie
token = create_api_token()
signature = sign_payload("super_tajny_klucz", '{"event":"release_v1.2.0"}')

print("Nowy token API:", token)
print("Podpis HMAC:   ", signature)
