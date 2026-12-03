# Prosty auto-responder reagujacy na slowa kluczowe w wiadomosci
TRIGGERS = {
    "hej": "Czesc! W czym moge pomoc?",
    "siema": "Siema! Milego testowania w sandboxie!",
    "status": "Wszystkie systemy bota dzialaja na 100%.",
    "github": "Sprawdz najnowsze Pull Requesty w repozytorium!"
}

def check_auto_response(message: str) -> str | None:
    cleaned = message.lower().strip()
    
    for keyword, reply in TRIGGERS.items():
        if keyword in cleaned:
            return reply
            
    return None

# Szybki test w sandboxie
test_messages = [
    "Siema wszystkim!",
    "Jaki jest teraz status?",
    "Zwykla wiadomosc bez triggera"
]

for msg in test_messages:
    response = check_auto_response(msg)
    print(f"User: {msg} -> Bot: {response}")
