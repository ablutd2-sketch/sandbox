-- Generator prostych naglowkow pakietow sieciowych
local PacketBuilder = {}

function PacketBuilder.create(packetType, sequenceId, payload)
    local length = #payload
    local header = string.format("TYPE=%s|SEQ=%04d|LEN=%d", packetType, sequenceId, length)
    return header .. "\n" .. payload
end

function PacketBuilder.parseHeader(rawPacket)
    local headerLine = rawPacket:match("^([^\n]+)")
    if not headerLine then return nil end

    local pType, seq, len = headerLine:match("TYPE=([^|]+)|SEQ=(%d+)|LEN=(%d+)")
    return {
        type = pType,
        sequence = tonumber(seq),
        length = tonumber(len)
    }
end

-- Szybki test w sandboxie
local raw = PacketBuilder.create("PING", 42, '{"node":"sandbox-01"}')
print("=== SUROWY PAKIET ===")
print(raw)

local info = PacketBuilder.parseHeader(raw)
print(string.format("Sparsowano -> Typ: %s | Nr: %d | Rozmiar: %d B", info.type, info.sequence, info.length))
