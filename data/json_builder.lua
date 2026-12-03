-- Prosty generator ciagu JSON z tablicy klucz-wartosc
local function toJson(tbl)
    local parts = {}

    for k, v in pairs(tbl) do
        local keyStr = string.format('"%s"', tostring(k))
        local valStr

        if type(v) == "string" then
            valStr = string.format('"%s"', v)
        elseif type(v) == "number" or type(v) == "boolean" then
            valStr = tostring(v)
        else
            valStr = '"null"'
        end

        table.insert(parts, "  " .. keyStr .. ": " .. valStr)
    end

    return "{\n" .. table.concat(parts, ",\n") .. "\n}"
end

-- Szybki test w sandboxie
local payload = {
    repo = "sandbox",
    version = "1.2.0",
    active = true,
    files_count = 26
}

print(toJson(payload))
