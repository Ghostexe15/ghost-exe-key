-- Ghost.exe SIMPLE KEY SYSTEM (no HWID)
-- Buyers run this file only.
-- You: set SCRIPT_URL to your Ghost.exe.lua raw link.

local SCRIPT_URL = "https://raw.githubusercontent.com/Ghostexe15/ghost-exe-key/refs/heads/main/Ghost.exe%20(2).lua"

-- All valid keys (OWNER + 50)
local VALID_KEYS = {
    ["OWNER"] = true,
    ["GHOST-6WSC-6BFA-QRLD-XU44"] = true,
    ["GHOST-XRWB-4FNL-6DHG-W7UF"] = true,
    ["GHOST-Y7XY-BADU-68PQ-ZRQQ"] = true,
    ["GHOST-3UKF-WTQN-9X93-NQPZ"] = true,
    ["GHOST-LS3M-XUZZ-ZSWV-CMUE"] = true,
    ["GHOST-4ZC2-QGQR-MYAJ-F8J6"] = true,
    ["GHOST-L57C-HXHQ-8Z3R-AZY9"] = true,
    ["GHOST-5SWH-CAXY-F3Z2-HXS6"] = true,
    ["GHOST-VWY4-L7QE-MVEF-U3HU"] = true,
    ["GHOST-CLLJ-2S3A-QCMW-QNHH"] = true,
    ["GHOST-2BVS-9BWX-R6SF-H23F"] = true,
    ["GHOST-D3FM-8SUV-4HGE-PB8Q"] = true,
    ["GHOST-5PVW-6JK9-SDBW-7VXY"] = true,
    ["GHOST-QVTE-BZDN-4KBH-2A59"] = true,
    ["GHOST-65N6-JYS6-AJB4-784T"] = true,
    ["GHOST-37Q4-APGL-L4BK-GQDZ"] = true,
    ["GHOST-9ACK-5AST-VXMY-P4PV"] = true,
    ["GHOST-3Q2Q-QYFN-NXYR-EV8T"] = true,
    ["GHOST-YG2M-AVBM-TJTA-9S93"] = true,
    ["GHOST-X89W-SMZS-KXWR-U3EY"] = true,
    ["GHOST-V62Q-FEGT-FW4N-BSZ2"] = true,
    ["GHOST-SCNP-BRMA-NGUM-MW57"] = true,
    ["GHOST-E376-T269-8G9N-NETY"] = true,
    ["GHOST-LS7U-M4YB-HZFC-35YL"] = true,
    ["GHOST-GGPG-U3R5-KBE8-MFB4"] = true,
    ["GHOST-QZNK-6L5N-EHSM-7B7Z"] = true,
    ["GHOST-RBL3-PRHQ-VTXY-ZKFS"] = true,
    ["GHOST-AW5E-8JWS-NNXS-4XJ9"] = true,
    ["GHOST-X2WZ-QRBT-QYGB-D33Z"] = true,
    ["GHOST-USKW-XQH5-FGPM-XQRG"] = true,
    ["GHOST-7BNT-4ES4-KK8L-YB6Q"] = true,
    ["GHOST-XMFT-DNWX-8827-4J2D"] = true,
    ["GHOST-9E96-ZJN7-8XEW-WQVY"] = true,
    ["GHOST-QEFC-2X99-BXBZ-N4WC"] = true,
    ["GHOST-QGYD-XKAJ-7HWR-GXPD"] = true,
    ["GHOST-KMMM-GZLN-Y6CZ-GUCS"] = true,
    ["GHOST-K36X-VM6Y-TQ4C-5JCM"] = true,
    ["GHOST-BREM-2P97-TCKS-USVC"] = true,
    ["GHOST-ZJWD-FKKP-SKS6-352J"] = true,
    ["GHOST-HRS9-CFN8-APNG-MG8C"] = true,
    ["GHOST-KNYZ-QBJ5-U4J5-DSAT"] = true,
    ["GHOST-6D48-9ZQL-53DD-SGL5"] = true,
    ["GHOST-VNQ5-3HZZ-A7JG-XDFC"] = true,
    ["GHOST-TDWF-LGQY-NTLA-PWU9"] = true,
    ["GHOST-9FV6-ZPD5-3627-P7G4"] = true,
    ["GHOST-Z9XM-YR6M-UX9S-8T6R"] = true,
    ["GHOST-B8P5-LHSD-VC6N-QV8C"] = true,
    ["GHOST-AQW5-QM8P-HNUP-W8ZK"] = true,
    ["GHOST-ZY7V-CMTG-K7KT-MCL5"] = true,
    ["GHOST-DGXM-KF9W-KVBX-K2DZ"] = true,
}

print("[Ghost Key] booting...")

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function LoadMain()
    print("[Ghost Key] key ok — loading cheat...")
    local ok, body = pcall(function()
        return game:HttpGet(SCRIPT_URL)
    end)
    if not ok or type(body) ~= "string" or #body < 50 then
        warn("[Ghost Key] could not download cheat. Check SCRIPT_URL:")
        warn(SCRIPT_URL)
        return
    end
    local fn, err = loadstring(body)
    if not fn then
        warn("[Ghost Key] load error:", err)
        return
    end
    local ok2, err2 = pcall(fn)
    if not ok2 then
        warn("[Ghost Key] script error:", err2)
    end
end

local function CheckKey(input)
    input = tostring(input or ""):gsub("%s+", "")
    if input == "" then return false, "enter a key" end
    if VALID_KEYS[input] then return true end
    if VALID_KEYS[input:upper()] then return true end
    for k, _ in pairs(VALID_KEYS) do
        if tostring(k):upper() == input:upper() then return true end
    end
    return false, "invalid key"
end

local gui = Instance.new("ScreenGui")
gui.Name = "GhostKeyUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() gui.Parent = CoreGui end)
if not gui.Parent then
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 360, 0, 200)
frame.Position = UDim2.new(0.5, -180, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
frame.BorderSizePixel = 0
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(90, 50, 180)
stroke.Thickness = 1
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 30)
title.Position = UDim2.new(0, 12, 0, 12)
title.BackgroundTransparency = 1
title.Text = "Ghost.exe — Enter Key"
title.TextColor3 = Color3.fromRGB(200, 160, 255)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local box = Instance.new("TextBox")
box.Size = UDim2.new(1, -24, 0, 36)
box.Position = UDim2.new(0, 12, 0, 55)
box.BackgroundColor3 = Color3.fromRGB(28, 26, 36)
box.BorderSizePixel = 0
box.PlaceholderText = "paste key here..."
box.Text = ""
box.TextColor3 = Color3.fromRGB(230, 230, 240)
box.PlaceholderColor3 = Color3.fromRGB(100, 100, 120)
box.TextSize = 14
box.Font = Enum.Font.Gotham
box.ClearTextOnFocus = false
box.Parent = frame
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -24, 0, 20)
status.Position = UDim2.new(0, 12, 0, 100)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(220, 100, 100)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -24, 0, 36)
btn.Position = UDim2.new(0, 12, 0, 130)
btn.BackgroundColor3 = Color3.fromRGB(90, 50, 180)
btn.BorderSizePixel = 0
btn.Text = "Activate"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.TextSize = 14
btn.Font = Enum.Font.GothamBold
btn.Parent = frame
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

local busy = false
local function try()
    if busy then return end
    busy = true
    local ok, msg = CheckKey(box.Text)
    if ok then
        status.TextColor3 = Color3.fromRGB(80, 220, 120)
        status.Text = "ok"
        task.wait(0.25)
        pcall(function() gui:Destroy() end)
        LoadMain()
    else
        status.TextColor3 = Color3.fromRGB(220, 100, 100)
        status.Text = tostring(msg)
        busy = false
    end
end

btn.MouseButton1Click:Connect(try)
box.FocusLost:Connect(function(enter)
    if enter then try() end
end)

print("[Ghost Key] window open")
