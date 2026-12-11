-- Prosty tokenizer dzielacy wyrazenia na liczby, identyfikatory i operatory
local Tokenizer = {}

function Tokenizer.scan(input)
    local tokens = {}
    local pos = 1

    while pos <= #input do
        local ch = input:sub(pos, pos)

        if ch:match("%s") then
            pos = pos + 1
        elseif ch:match("%d") then
            local num = input:match("^%d+", pos)
            table.insert(tokens, { type = "NUMBER", value = num })
            pos = pos + #num
        elseif ch:match("[%a_]") then
            local ident = input:match("^[%w_]+", pos)
            table.insert(tokens, { type = "IDENT", value = ident })
            pos = pos + #ident
        else
            table.insert(tokens, { type = "SYMBOL", value = ch })
            pos = pos + 1
        end
    end

    return tokens
end

-- Szybki test w sandboxie
local expr = "total_score = 100 + bonus * 2"
for _, tok in ipairs(Tokenizer.scan(expr)) do
    print(string.format("%-8s -> %s", tok.type, tok.value))
end
