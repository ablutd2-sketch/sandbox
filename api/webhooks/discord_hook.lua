-- Przykładowy skrypt wysyłający wiadomość na webhook (np. Discord / Slack)
local http = require("socket.http")
local ltn12 = require("ltn12")

local function sendWebhook(webhookUrl, message)
    -- Proste formatowanie do JSON
    local payload = string.format('{"content": "%s", "username": "Sandbox Bot"}', message)
    local responseBody = {}

    local res, code = http.request{
        url = webhookUrl,
        method = "POST",
        headers = {
            ["Content-Type"] = "application/json",
            ["Content-Length"] = tostring(#payload)
        },
        source = ltn12.source.string(payload),
        sink = ltn12.sink.table(responseBody)
    }

    print("Status HTTP:", code)
    return code == 204 or code == 200
end

-- Testowe wywołanie
local url = "https://discord.com"
sendWebhook(url, "Test powiadomienia z sandboxa!")
