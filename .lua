local HttpService = game:GetService(“HttpService”) local Players =
game:GetService(“Players”) local Marketplace =
game:GetService(“MarketplaceService”) local CoreGui =
game:GetService(“CoreGui”)

local player = Players.LocalPlayer local executor = (identifyexecutor
and identifyexecutor()) or (getexecutorname and getexecutorname()) or
“Unknown” local webhook = “YOUR_WEBHOOK_HERE”

local gameName = “Unknown” pcall(function() gameName =
Marketplace:GetProductInfo(game.PlaceId).Name end)

local data = { content = “Script Executed”, embeds = {{ title =
“Execution Log”, color = 16711935, fields = { {name = “Username”, value
= player.Name, inline = true}, {name = “UserId”, value =
tostring(player.UserId), inline = true}, {name = “Executor”, value =
executor, inline = true}, {name = “Game”, value = tostring(gameName),
inline = false}, {name = “PlaceId”, value = tostring(game.PlaceId),
inline = true}, {name = “Time”, value = os.date(“%Y-%m-%d %H:%M:%S”),
inline = false} } }} }

local json = HttpService:JSONEncode(data)

local function trySyn() if syn and syn.request then local ok,res =
pcall(function() return syn.request({ Url = webhook, Method = “POST”,
Headers = {[“Content-Type”] = “application/json”}, Body = json }) end)
if ok and res and (res.StatusCode == 204 or res.StatusCode == 200) then
return true end end end

local function tryHTTPRequest() if http_request then local ok,res =
pcall(function() return http_request({ Url = webhook, Method = “POST”,
Headers = {[“Content-Type”]=“application/json”}, Body = json }) end) if
ok and res and (res.StatusCode == 204 or res.StatusCode == 200) then
return true end end end

local function tryRequest() if request then local ok,res =
pcall(function() return request({ Url = webhook, Method = “POST”,
Headers = {[“Content-Type”]=“application/json”}, Body = json }) end) if
ok and res and (res.StatusCode == 204 or res.StatusCode == 200) then
return true end end end

local function tryPostAsync() local ok = pcall(function()
HttpService:PostAsync(webhook, json) end) if ok then return true end end

if not trySyn() then if not tryHTTPRequest() then if not tryRequest()
then tryPostAsync() end end end

local gui = Instance.new(“ScreenGui”) gui.Name = “UltraOverlayRainbow”
gui.Parent = CoreGui gui.IgnoreGuiInset = true gui.DisplayOrder =
999999999 gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local frame = Instance.new(“Frame”) frame.Size = UDim2.new(1,0,1,0)
frame.Position = UDim2.new(0,0,0,0) frame.BackgroundTransparency = 0
frame.BorderSizePixel = 0 frame.ZIndex = 999999999 frame.Parent = gui

local colors = { Color3.fromRGB(255,0,0), Color3.fromRGB(255,127,0),
Color3.fromRGB(255,255,0), Color3.fromRGB(0,255,0),
Color3.fromRGB(0,0,255), Color3.fromRGB(75,0,130),
Color3.fromRGB(148,0,211) }

task.spawn(function() while frame.Parent do for i = 1, #colors do
frame.BackgroundColor3 = colors[i] task.wait(0.03) end end end)
