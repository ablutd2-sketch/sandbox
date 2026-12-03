-- Szyfr Cezara (szyfrowanie i deszyfrowanie tekstu)
local Cipher = {}

function Cipher.encrypt(text, shift)
    local result = {}
    shift = shift % 26

    for i = 1, #text do
        local byte = text:byte(i)

        if byte >= 65 and byte <= 90 then
            -- Wielkie litery A-Z
            local shifted = ((byte - 65 + shift) % 26) + 65
            table.insert(result, string.char(shifted))
        elseif byte >= 97 and byte <= 122 then
            -- Male litery a-z
            local shifted = ((byte - 97 + shift) % 26) + 97
            table.insert(result, string.char(shifted))
        else
            -- Spacje, cyfry i znaki specjalne bez zmian
            table.insert(result, string.char(byte))
        end
    end

    return table.concat(result)
end

function Cipher.decrypt(text, shift)
    return Cipher.encrypt(text, -shift)
end

-- Szybki test w sandboxie
local secret = "Tajna wiadomosc z Sandboxa 2026!"
local encrypted = Cipher.encrypt(secret, 5)
local decrypted = Cipher.decrypt(encrypted, 5)

print("Oryginal:     ", secret)
print("Zaszyfrowane: ", encrypted)
print("Odszyfrowane: ", decrypted)
