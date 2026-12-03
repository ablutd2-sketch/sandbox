-- Parser pliku CSV dopasowany do danych z data/stats.csv
local function parseCsvLine(line)
    local values = {}
    for value in string.gmatch(line, "([^,]+)") do
        -- Konwersja na liczbe, jesli to mozliwe
        table.insert(values, tonumber(value) or value)
    end
    return values
end

local function parseCsv(rawCsv)
    local rows = {}
    local headers = nil

    for line in string.gmatch(rawCsv, "[^\r\n]+") do
        local parsed = parseCsvLine(line)
        if not headers then
            headers = parsed
        else
            local row = {}
            for i, header in ipairs(headers) do
                row[header] = parsed[i]
            end
            table.insert(rows, row)
        end
    end

    return rows
end

-- Przykładowe dane z data/stats.csv
local sampleData = [[
date,endpoint,requests,avg_response_ms,errors
2026-12-01,/api/status,1420,18,0
2026-12-01,/api/users,890,45,3
2026-12-02,/api/webhooks,420,59,0
]]

local records = parseCsv(sampleData)

for _, item in ipairs(records) do
    print(string.format("[%s] %s -> Zapytania: %d | Czas: %dms",
        item.date, item.endpoint, item.requests, item.avg_response_ms))
end
