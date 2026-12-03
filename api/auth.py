# Prosta symulacja sprawdzania nagłówka autoryzacji API
VALID_KEYS = {"sbx_live_987654321", "sbx_test_123456789"}

def verify_api_key(headers: dict) -> dict:
    api_key = headers.get("X-API-Key")
    
    if not api_key:
        return {"status": 401, "error": "Brak naglowka X-API-Key"}
    
    if api_key not in VALID_KEYS:
        return {"status": 403, "error": "Nieprawidlowy klucz API"}
        
    return {"status": 200, "message": "Autoryzacja pomyslna"}

# Test w sandboxie
print(verify_api_key({"X-API-Key": "sbx_test_123456789"}))
