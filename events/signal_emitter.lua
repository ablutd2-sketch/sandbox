-- Lekki emiter sygnalow z obsluga zdarzen jednorazowych (once)
local Signal = {}
Signal.__index = Signal

function Signal.new()
    return setmetatable({ listeners = {} }, Signal)
end

function Signal:on(fn, once)
    table.insert(self.listeners, { callback = fn, once = once or false })
end

function Signal:emit(...)
    local remaining = {}
    for _, item in ipairs(self.listeners) do
        item.callback(...)
        if not item.once then
            table.insert(remaining, item)
        end
    end
    self.listeners = remaining
end

-- Szybki test w sandboxie
local onReady = Signal.new()
onReady:on(function(mod) print("[STALY] Uruchomiono:", mod) end)
onReady:on(function(mod) print("[JEDNORAZOWY] Pierwszy start:", mod) end, true)

onReady:emit("events/signal_emitter")
onReady:emit("events/scheduler")
