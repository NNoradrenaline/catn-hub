local LINK = "https://discord.gg/TEq57d5rGh"
local MSG = "Script is outdated. Join " .. LINK .. " for the updated script"
warn("[catn hub] " .. MSG)

local copied = type(setclipboard) == "function" and pcall(setclipboard, LINK)

local Players = game:GetService("Players")
local plr = Players.LocalPlayer
while not plr do task.wait() plr = Players.LocalPlayer end
local parent
pcall(function() parent = gethui and gethui() end)
if not parent then
    local ok = pcall(function() return game:GetService("CoreGui").Name end)
    parent = ok and game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
end

local function new(class, props)
    local o = Instance.new(class)
    for k, v in pairs(props) do if k ~= "Parent" then o[k] = v end end
    o.Parent = props.Parent
    return o
end
local gui = new("ScreenGui", {Name = "CatnOutdated", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999, Parent = parent})
local card = new("Frame", {BackgroundColor3 = Color3.fromRGB(7, 7, 8), BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(340, 150), Parent = gui})
new("UICorner", {CornerRadius = UDim.new(0, 8), Parent = card})
new("UIStroke", {Color = Color3.fromRGB(30, 30, 34), Parent = card})
local font = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium)
new("TextLabel", {BackgroundTransparency = 1, Text = "Script is outdated", FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
    TextSize = 16, TextColor3 = Color3.fromRGB(236, 236, 240), TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(18, 14), Size = UDim2.new(1, -36, 0, 20), Parent = card})
new("TextLabel", {BackgroundTransparency = 1, Text = "Join " .. LINK .. " for the updated script." .. (copied and "\nThe link is on your clipboard." or ""),
    FontFace = font, TextSize = 13, TextWrapped = true, TextColor3 = Color3.fromRGB(150, 150, 158), TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top, Position = UDim2.fromOffset(18, 40), Size = UDim2.new(1, -36, 0, 52), Parent = card})
local function button(text, x, primary, fn)
    local b = new("TextButton", {Text = text, FontFace = font, TextSize = 13, AutoButtonColor = true, BorderSizePixel = 0,
        BackgroundColor3 = primary and Color3.fromRGB(240, 240, 244) or Color3.fromRGB(22, 22, 25),
        TextColor3 = primary and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(236, 236, 240),
        AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, x, 1, -14), Size = UDim2.fromOffset(96, 28), Parent = card})
    new("UICorner", {CornerRadius = UDim.new(0, 5), Parent = b})
    b.MouseButton1Click:Connect(fn)
end
button("Close", -18, false, function() gui:Destroy() end)
button("Copy link", -122, true, function()
    if type(setclipboard) == "function" then pcall(setclipboard, LINK) end
end)
