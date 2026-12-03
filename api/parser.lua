-- Prosty parser ciągu tekstowego w formacie "klucz=wartosc;klucz2=wartosc2"
local function parseConfig(rawString)
    local result = {}

    -- Szukamy par rozdzielonych średnikiem lub nową linią
    for key, value in string.gmatch(rawString, "([^=;\n]+)=([^;\n]+)") do
        -- Usuwamy zbędne spacje z początku i końca
        key = key:match("^%s*(.-)%s*$")
        value = value:match("^%s*(.-)%s*$")

        -- Automatyczna konwersja liczb i wartości logicznych
        if tonumber(value) then
            value = tonumber(value)
        elseif value == "true" then
            value = true
        elseif value == "false" then
            value = false
        end

        result[key] = value
    end

    return result
end

-- Przykładowe użycie w sandboxie
local sampleData = "host=127.0.0.1; port=8080; debug=true; app=Sandbox"
local parsed = parseConfig(sampleData)

for k, v in pairs(parsed) do
    print(k .. " -> " .. tostring(v) .. " (" .. type(v) .. ")")
end
