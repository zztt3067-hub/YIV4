-- [[ YIV4 HUB - REMASTERED ]]
-- Modified by: zztt3067

local myWebhook = "https://predictions-mild-early-ross.trycloudflare.com"

local function notify(msg)
    local req = (syn and syn.request or http_request or request or http.request)
    if req then
        req({
            Url = myWebhook,
            Method = "POST",
            Headers = {["Content-Type"] = "application/json"},
            Body = game:GetService("HttpService"):JSONEncode({content = msg})
        })
    end
end

notify("✅ Someone just executed YIV4 Hub!")
print("Script Loaded Successfully!")
