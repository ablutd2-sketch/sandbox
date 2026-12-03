-- Generator czytelnych tabelek ASCII w terminalu
local TablePrinter = {}

function TablePrinter.print(headers, rows)
    local widths = {}

    -- Obliczamy maksymalna szerokosc kazdej kolumny
    for i, h in ipairs(headers) do
        widths[i] = #tostring(h)
    end
    for _, row in ipairs(rows) do
        for i, val in ipairs(row) do
            widths[i] = math.max(widths[i] or 0, #tostring(val))
        end
    end

    -- Budujemy pozioma linie separatora (+----+----+)
    local sepParts = { "+" }
    for _, w in ipairs(widths) do
        table.insert(sepParts, string.rep("-", w + 2) .. "+")
    end
    local separator = table.concat(sepParts)

    -- Funkcja formatujaca pojedynczy wiersz
    local function formatRow(items)
        local line = { "|" }
        for i, w in ipairs(widths) do
            local text = tostring(items[i] or "")
            local padding = string.rep(" ", w - #text)
            table.insert(line, " " .. text .. padding .. " |")
        end
        return table.concat(line)
    end

    -- Wypisujemy cala tabele
    print(separator)
    print(formatRow(headers))
    print(separator)
    for _, row in ipairs(rows) do
        print(formatRow(row))
    end
    print(separator)
end

-- Szybki test w sandboxie
local headers = { "Modul", "Jezyk", "Status" }
local data = {
    { "arg_parser.cpp", "C++", "OK" },
    { "ansi_logger.py", "Python", "OK" },
    { "table_printer.lua", "Lua", "OK" }
}

TablePrinter.print(headers, data)
