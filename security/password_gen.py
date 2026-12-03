import hashlib
import secrets
import string

def generate_password(length: int = 16) -> str:
    alphabet = string.ascii_letters + string.digits + "!@#$%^&*"
    return "".join(secrets.choice(alphabet) for _ in range(length))

def hash_text(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()

# Test w sandboxie
new_pass = generate_password(16)
print("Wygenerowane haslo:", new_pass)
print("Hash SHA-256:", hash_text(new_pass))
