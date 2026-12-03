-- Prosty walidator danych wejsciowych
local Validator = {}

-- Sprawdza, czy tekst przypomina adres e-mail
function Validator.isEmail(str)
    if type(str) ~= "string" then return false end
    return str:match("^[%w%.%-_]+@[%w%.%-_]+%.%a%a+$") ~= nil
end

-- Sprawdza, czy tekst miesci sie w podanym zakresie dlugosci
function Validator.hasLength(str, minLen, maxLen)
    if type(str) ~= "string" then return false end
    local len = #str
    return len >= minLen and len <= maxLen
end

-- Sprawdza, czy wartosc jest liczba w zadanym przedziale
function Validator.isInRange(num, minVal, maxVal)
    if type(num) ~= "number" then return false end
    return num >= minVal and num <= maxVal
end

-- Szybki test w sandboxie
print("Email OK:", Validator.isEmail("test@sandbox.pl"))
print("Email zly:", Validator.isEmail("zly-adres@"))
print("Dlugosc hasla:", Validator.hasLength("tajne123", 6, 20))
print("Zakres portu:", Validator.isInRange(8080, 1024, 65535))
