-- Mechanizm ponawiania (Retry) dla niestabilnych połączeń API
local function fetchWithRetry(requestFn, maxRetries)
    for attempt = 1, maxRetries do
        local success, response = requestFn(attempt)
        
        if success then
            print("Sukces przy probie nr " .. attempt)
            return response
        end
        
        print("Proba " .. attempt .. " nieudana. Ponawiam...")
    end
    
    return nil, "Przekroczono limit prob polaczenia"
end

-- Symulacja zapytania, które udaje się dopiero za 3. razem
local function mockApiCall(attempt)
    if attempt < 3 then
        return false, nil
    end
    return true, "{ status: 'OK', data: [1, 2, 3] }"
end

-- Uruchomienie testu
local result, err = fetchWithRetry(mockApiCall, 5)
print("Wynik koncowy:", result or err)
