--[[
    Criminality Hub - v4 (Working Build)
    100% Self-Contained, zero external deps
    
    SEMUA TOGGLE DEFAULT OFF
    Game scanner untuk discover internal structure
    
    Controls: RightCtrl = toggle menu, V = fly
]]

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local Tween = game:GetService("TweenService")
local Light = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera
local Mouse = LP:GetMouse()

local Flags = { Toggle = {}, Slider = {} }
local Theme = {
    BG = Color3.fromRGB(25, 25, 35),
    Panel = Color3.fromRGB(35, 35, 50),
    Accent = Color3.fromRGB(90, 90, 220),
    Text = Color3.fromRGB(220, 220, 230),
    Sub = Color3.fromRGB(150, 150, 170),
    On = Color3.fromRGB(90, 130, 255),
    Off = Color3.fromRGB(60, 60, 75),
}

pcall(function() if syn then syn.protect_gui(nil) end end)
if CoreGui:FindFirstChild("CrimHub") then CoreGui.CrimHub:Destroy() end

local SG = Instance.new("ScreenGui")
SG.Name = "CrimHub"
SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SG.IgnoreGuiInset = true
pcall(function() SG.Parent = CoreGui end)
if not SG.Parent then SG.Parent = LP:WaitForChild("PlayerGui") end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 620, 0, 420)
Main.Position = UDim2.new(0.5, -310, 0.5, -210)
Main.BackgroundColor3 = Theme.BG
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = SG
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

local TBar = Instance.new("Frame")
TBar.Size = UDim2.new(1, 0, 0, 36)
TBar.BackgroundColor3 = Theme.Panel
TBar.BorderSizePixel = 0
TBar.Parent = Main
Instance.new("UICorner", TBar).CornerRadius = UDim.new(0, 8)
local TFix = Instance.new("Frame")
TFix.Size = UDim2.new(1, 0, 0, 10)
TFix.Position = UDim2.new(0, 0, 1, -10)
TFix.BackgroundColor3 = Theme.Panel
TFix.BorderSizePixel = 0
TFix.Parent = TBar

local TLabel = Instance.new("TextLabel")
TLabel.Size = UDim2.new(1, -50, 1, 0)
TLabel.Position = UDim2.new(0, 10, 0, 0)
TLabel.BackgroundTransparency = 1
TLabel.Text = "Criminality Hub v4"
TLabel.TextColor3 = Theme.Text
TLabel.TextSize = 15
TLabel.Font = Enum.Font.GothamBold
TLabel.TextXAlignment = Enum.TextXAlignment.Left
TLabel.Parent = TBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -33, 0, 3)
MinBtn.BackgroundTransparency = 1
MinBtn.Text = "-"
MinBtn.TextColor3 = Theme.Sub
MinBtn.TextSize = 20
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Parent = TBar

local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(0, 110, 1, -36)
TabFrame.Position = UDim2.new(0, 0, 0, 36)
TabFrame.BackgroundColor3 = Theme.Panel
TabFrame.BorderSizePixel = 0
TabFrame.Parent = Main
local TLayout = Instance.new("UIListLayout")
TLayout.Padding = UDim.new(0, 2)
TLayout.Parent = TabFrame

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -110, 1, -36)
Content.Position = UDim2.new(0, 110, 0, 36)
Content.BackgroundColor3 = Theme.BG
Content.BorderSizePixel = 0
Content.Parent = Main

local Pages, Tabs = {}, {}

local function MakePage(name)
    local s = Instance.new("ScrollingFrame")
    s.Size = UDim2.new(1, -8, 1, -8)
    s.Position = UDim2.new(0, 4, 0, 4)
    s.BackgroundTransparency = 1
    s.BorderSizePixel = 0
    s.ScrollBarThickness = 3
    s.ScrollBarImageColor3 = Theme.Accent
    s.CanvasSize = UDim2.new(0, 0, 0, 0)
    s.AutomaticCanvasSize = Enum.AutomaticSize.Y
    s.Visible = false
    s.Parent = Content
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 4)
    l.Parent = s
    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 4)
    p.PaddingRight = UDim.new(0, 4)
    p.PaddingTop = UDim.new(0, 4)
    p.Parent = s
    Pages[name] = s
    return s
end

local function SwitchTab(name)
    for n, p in pairs(Pages) do p.Visible = (n == name) end
    for n, b in pairs(Tabs) do
        b.BackgroundTransparency = (n == name) and 0 or 1
        b.BackgroundColor3 = Theme.Accent
        b.TextColor3 = (n == name) and Color3.new(1,1,1) or Theme.Sub
    end
end

local function MakeTab(name, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 32)
    b.BackgroundTransparency = 1
    b.BackgroundColor3 = Theme.Accent
    b.BorderSizePixel = 0
    b.Text = name
    b.TextColor3 = Theme.Sub
    b.TextSize = 12
    b.Font = Enum.Font.GothamSemibold
    b.LayoutOrder = order
    b.Parent = TabFrame
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
    Tabs[name] = b
    local page = MakePage(name)
    b.MouseButton1Click:Connect(function() SwitchTab(name) end)
    return page
end

local function MakeSection(parent, title)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 0)
    f.AutomaticSize = Enum.AutomaticSize.Y
    f.BackgroundColor3 = Theme.Panel
    f.BorderSizePixel = 0
    f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 6)
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.PaddingTop = UDim.new(0, 6)
    pad.PaddingBottom = UDim.new(0, 6)
    pad.Parent = f
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 2)
    l.Parent = f
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 22)
    lbl.BackgroundTransparency = 1
    lbl.Text = title
    lbl.TextColor3 = Theme.Text
    lbl.TextSize = 13
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = f
    return f
end

local function MakeToggle(parent, name, default)
    default = default or false
    Flags.Toggle[name] = default
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 28)
    f.BackgroundTransparency = 1
    f.Parent = parent
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -55, 1, 0)
    lbl.Position = UDim2.new(0, 2, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Theme.Sub
    lbl.TextSize = 12
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = f
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0, 38, 0, 18)
    bg.Position = UDim2.new(1, -42, 0.5, -9)
    bg.BackgroundColor3 = default and Theme.On or Theme.Off
    bg.BorderSizePixel = 0
    bg.Parent = f
    Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)
    local c = Instance.new("Frame")
    c.Size = UDim2.new(0, 14, 0, 14)
    c.Position = default and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
    c.BackgroundColor3 = Color3.new(1, 1, 1)
    c.BorderSizePixel = 0
    c.Parent = bg
    Instance.new("UICorner", c).CornerRadius = UDim.new(1, 0)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = f
    btn.MouseButton1Click:Connect(function()
        Flags.Toggle[name] = not Flags.Toggle[name]
        local on = Flags.Toggle[name]
        Tween:Create(bg, TweenInfo.new(0.15), {BackgroundColor3 = on and Theme.On or Theme.Off}):Play()
        Tween:Create(c, TweenInfo.new(0.15), {Position = on and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)}):Play()
    end)
end

local function MakeSlider(parent, name, mn, mx, def, step)
    mn = mn or 0; mx = mx or 100; def = def or mn; step = step or 1
    Flags.Slider[name] = def
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 40)
    f.BackgroundTransparency = 1
    f.Parent = parent
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -50, 0, 18)
    lbl.Position = UDim2.new(0, 2, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Theme.Sub
    lbl.TextSize = 11
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = f
    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(0, 45, 0, 18)
    val.Position = UDim2.new(1, -47, 0, 0)
    val.BackgroundTransparency = 1
    val.Text = tostring(def)
    val.TextColor3 = Theme.Text
    val.TextSize = 11
    val.Font = Enum.Font.GothamBold
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.Parent = f
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -8, 0, 6)
    bar.Position = UDim2.new(0, 4, 0, 24)
    bar.BackgroundColor3 = Theme.Off
    bar.BorderSizePixel = 0
    bar.Parent = f
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((def - mn) / (mx - mn), 0, 1, 0)
    fill.BackgroundColor3 = Theme.On
    fill.BorderSizePixel = 0
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    local sbtn = Instance.new("TextButton")
    sbtn.Size = UDim2.new(1, 0, 1, 8)
    sbtn.Position = UDim2.new(0, 0, 0, -4)
    sbtn.BackgroundTransparency = 1
    sbtn.Text = ""
    sbtn.Parent = bar
    local dragging = false
    local function upd(input)
        local r = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = mn + (mx - mn) * r
        v = math.floor(v / step + 0.5) * step
        v = math.clamp(v, mn, mx)
        Flags.Slider[name] = v
        fill.Size = UDim2.new((v - mn) / (mx - mn), 0, 1, 0)
        val.Text = tostring(math.floor(v * 100) / 100)
    end
    sbtn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true; upd(i)
        end
    end)
    sbtn.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then upd(i) end
    end)
end


local AimPage = MakeTab("Aim", 1)
local VisPage = MakeTab("Visual", 2)
local GunPage = MakeTab("Gun", 3)
local PlayerPage = MakeTab("Player", 4)
local MiscPage = MakeTab("Misc", 5)
local DebugPage = MakeTab("Debug", 6)

local aimSec = MakeSection(AimPage, "Aim")
MakeToggle(aimSec, "Aim Enabled", false)
MakeToggle(aimSec, "Silent Aim", false)
MakeToggle(aimSec, "Visible Check", false)
MakeSlider(aimSec, "Hit Chance", 0, 100, 100, 1)
MakeSlider(aimSec, "Max Distance", 50, 2000, 500, 10)

local fovSec = MakeSection(AimPage, "FOV Circle")
MakeToggle(fovSec, "FOV Enabled", false)
MakeToggle(fovSec, "FOV Filled", false)
MakeSlider(fovSec, "FOV Size", 10, 500, 150, 1)
MakeSlider(fovSec, "FOV Transparency", 0, 100, 30, 1)

local espSec = MakeSection(VisPage, "Player ESP")
MakeToggle(espSec, "ESP Enabled", false)
MakeToggle(espSec, "ESP Names", false)
MakeToggle(espSec, "ESP Health", false)
MakeToggle(espSec, "ESP Distance", false)
MakeToggle(espSec, "ESP Boxes", false)
MakeSlider(espSec, "ESP Max Distance", 50, 2000, 500, 25)

local chamSec = MakeSection(VisPage, "Chams")
MakeToggle(chamSec, "Chams Enabled", false)

local gunSec = MakeSection(GunPage, "Gun Mods")
MakeToggle(gunSec, "No Recoil", false)
MakeToggle(gunSec, "No Spread", false)
MakeToggle(gunSec, "Rapid Fire", false)
MakeToggle(gunSec, "Instant Reload", false)
MakeToggle(gunSec, "Instant Equip", false)

local tracerSec = MakeSection(GunPage, "Tracers")
MakeToggle(tracerSec, "Bullet Tracers", false)
MakeSlider(tracerSec, "Tracer Lifetime", 0.1, 3, 1, 0.1)

local pSec = MakeSection(PlayerPage, "Player Mods")
MakeToggle(pSec, "Infinite Stamina", false)
MakeToggle(pSec, "No Fall Damage", false)
MakeToggle(pSec, "No Ragdoll", false)
MakeToggle(pSec, "Anti AFK", false)

local moveSec = MakeSection(PlayerPage, "Movement")
MakeToggle(moveSec, "Fly", false)
MakeSlider(moveSec, "Fly Speed", 10, 300, 60, 5)
MakeSlider(moveSec, "Fly Smoothing", 0, 1, 0.5, 0.01)

local remSec = MakeSection(PlayerPage, "Removals")
MakeToggle(remSec, "No Flashbang", false)
MakeToggle(remSec, "No Smoke", false)

local miscSec = MakeSection(MiscPage, "Visual Mods")
MakeToggle(miscSec, "Fullbright", false)
MakeToggle(miscSec, "Night Vision", false)
MakeToggle(miscSec, "No Fog", false)
MakeSlider(miscSec, "Time of Day", 0, 24, 14, 0.5)

local misc2 = MakeSection(MiscPage, "Auto")
MakeToggle(misc2, "Auto Parry", false)
MakeSlider(misc2, "Block Distance", 5, 50, 15, 1)

local debugSec = MakeSection(DebugPage, "Game Scanner")
local scanBtn = Instance.new("TextButton")
scanBtn.Size = UDim2.new(1, 0, 0, 30)
scanBtn.BackgroundColor3 = Theme.Accent
scanBtn.BorderSizePixel = 0
scanBtn.Text = "Scan Game Structure"
scanBtn.TextColor3 = Color3.new(1,1,1)
scanBtn.TextSize = 13
scanBtn.Font = Enum.Font.GothamBold
scanBtn.Parent = debugSec
Instance.new("UICorner", scanBtn).CornerRadius = UDim.new(0, 4)

local logScroll = Instance.new("ScrollingFrame")
logScroll.Name = "LogScroll"
logScroll.Size = UDim2.new(1, 0, 0, 300)
logScroll.Position = UDim2.new(0, 0, 0, 0)
logScroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
logScroll.BorderSizePixel = 0
logScroll.ScrollBarThickness = 6
logScroll.ScrollBarImageColor3 = Theme.Accent
logScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
logScroll.ScrollingDirection = Enum.ScrollingDirection.Y
logScroll.Parent = debugSec
Instance.new("UICorner", logScroll).CornerRadius = UDim.new(0, 4)

local logBox = Instance.new("TextLabel")
logBox.Name = "LogText"
logBox.Size = UDim2.new(1, -16, 0, 300)
logBox.Position = UDim2.new(0, 6, 0, 4)
logBox.BackgroundTransparency = 1
logBox.Text = "Tekan Scan. Hasil muncul disini."
logBox.TextColor3 = Color3.fromRGB(0, 255, 100)
logBox.TextSize = 10
logBox.Font = Enum.Font.Code
logBox.TextXAlignment = Enum.TextXAlignment.Left
logBox.TextYAlignment = Enum.TextYAlignment.Top
logBox.TextWrapped = true
logBox.RichText = false
logBox.Parent = logScroll

SwitchTab("Aim")

local isMin = false
MinBtn.MouseButton1Click:Connect(function()
    isMin = not isMin
    Tween:Create(Main, TweenInfo.new(0.2), {Size = isMin and UDim2.new(0, 620, 0, 36) or UDim2.new(0, 620, 0, 420)}):Play()
    TabFrame.Visible = not isMin
    Content.Visible = not isMin
    MinBtn.Text = isMin and "+" or "-"
end)

UIS.InputBegan:Connect(function(i, g)
    if g then return end
    if i.KeyCode == Enum.KeyCode.RightControl then Main.Visible = not Main.Visible end
end)


scanBtn.MouseButton1Click:Connect(function()
    local log = ""
    local lineCount = 0
    local function L(txt)
        log = log .. txt .. "\n"
        lineCount = lineCount + 1
        logBox.Text = log
        local h = lineCount * 13
        if h > 300 then
            logBox.Size = UDim2.new(1, -16, 0, h)
            logScroll.CanvasSize = UDim2.new(0, 0, 0, h + 10)
        end
        pcall(function() warn("[SCAN] " .. txt) end)
        pcall(function() print("[SCAN] " .. txt) end)
    end

    local skipParent = {Attachment=1, JointInstance=1, Motor6D=1, Weld=1, WeldConstraint=1, SpecialMesh=1, Decal=1, Texture=1, SurfaceAppearance=1, Shirt=1, Pants=1, ShirtGraphic=1, Accessory=1, Hat=1, CharacterMesh=1}
    local skipParentName = {Animate=1, Animation1_1=1, Animation1_2=1, Animation2_1=1, Animation2_2=1, Animation2_3=1, Animation=1, DownIdle=1, DownMove=1}
    local skipValName = {ParentValue=1, Origin=1, AvatarPartScaleType=1, Weight=1}

    L("=== SCAN START ===")
    logBox.Text = "Scanning... check console!"

    local char = LP.Character
    if char then
        L("")
        L("[REMOTES in Character]")
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
                L("  " .. v.ClassName .. ": " .. v.Name .. " [" .. v.Parent.Name .. "]")
            end
        end

        L("")
        L("[GAMEPLAY Values]")
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("ValueBase") and not skipValName[v.Name] then
                local p = v.Parent
                if p and not skipParent[p.ClassName] and not skipParentName[p.Name] and not p:IsA("Attachment") and not p:IsA("JointInstance") and not p:IsA("Motor6D") and p.Name ~= "Animate" then
                    L("  " .. v.ClassName .. ": " .. v.Name .. " = " .. tostring(v.Value) .. " [" .. p.Name .. "]")
                end
            end
        end

        L("")
        L("[ATTRIBUTES on Character]")
        for name, val in pairs(char:GetAttributes()) do
            L("  " .. name .. " = " .. tostring(val))
        end
        local hum = char:FindFirstChildWhichIsA("Humanoid")
        if hum then
            L("[ATTRIBUTES on Humanoid]")
            for name, val in pairs(hum:GetAttributes()) do
                L("  " .. name .. " = " .. tostring(val))
            end
            L("  WalkSpeed = " .. hum.WalkSpeed)
            L("  JumpPower = " .. hum.JumpPower)
            L("  MaxHealth = " .. hum.MaxHealth)
            L("  Health = " .. hum.Health)
        end

        L("")
        L("[EQUIPPED TOOL]")
        local tool = char:FindFirstChildWhichIsA("Tool")
        if tool then
            L("  Name: " .. tool.Name)
            for _, v in pairs(tool:GetDescendants()) do
                if v:IsA("ModuleScript") then
                    L("  Module: " .. v.Name)
                    pcall(function()
                        local cfg = require(v)
                        if type(cfg) == "table" then
                            for k, val in pairs(cfg) do
                                if type(val) == "number" or type(val) == "boolean" or type(val) == "string" then
                                    L("    " .. tostring(k) .. " = " .. tostring(val))
                                end
                            end
                        end
                    end)
                end
            end
            for _, v in pairs(tool:GetDescendants()) do
                if v:IsA("ValueBase") then
                    L("  " .. v.ClassName .. ": " .. v.Name .. " = " .. tostring(v.Value))
                end
            end
        else
            L("  (no tool equipped - equip a gun then scan!)")
        end
    end

    L("")
    L("[RS.Events REMOTES]")
    pcall(function()
        local events = RS:FindFirstChild("Events")
        if events then
            for _, v in pairs(events:GetDescendants()) do
                if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
                    L("  " .. v.ClassName .. ": " .. v.Name)
                end
            end
        else
            L("  (no Events folder)")
        end
    end)

    L("")
    L("[RS TOP-LEVEL]")
    pcall(function()
        for _, v in pairs(RS:GetChildren()) do
            if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") or v:IsA("Folder") or v:IsA("ModuleScript") then
                L("  " .. v.ClassName .. ": " .. v.Name)
            end
        end
    end)

    L("")
    L("[PLAYERSCRIPTS]")
    pcall(function()
        local ps = LP:FindFirstChild("PlayerScripts")
        if ps then
            for _, v in pairs(ps:GetChildren()) do
                L("  " .. v.ClassName .. ": " .. v.Name)
            end
        end
    end)

    L("")
    L("[WORKSPACE.NPCs]")
    local npcCount = 0
    pcall(function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Model") and v:GetAttribute("NPC") then
                npcCount = npcCount + 1
                if npcCount <= 3 then L("  " .. v.Name) end
            end
        end
    end)
    L("  Total: " .. npcCount)

    L("")
    L("=== SCAN DONE ===")
    L("Scroll up untuk lihat semua hasil!")
    pcall(function()
        if setclipboard then
            setclipboard(log)
            L("(Hasil sudah di-copy ke clipboard!)")
        end
    end)
end)


local FOVCircle
pcall(function()
    FOVCircle = Drawing.new("Circle")
    FOVCircle.Visible = false
    FOVCircle.NumSides = 64
    FOVCircle.Thickness = 1.5
    FOVCircle.Color = Theme.Accent
    FOVCircle.Filled = false
    FOVCircle.Transparency = 0.7
end)

local ESPCache = {}

local function CreateESP(player)
    if ESPCache[player] then return end
    local esp = {}
    pcall(function()
        esp.Name = Drawing.new("Text")
        esp.Name.Visible = false
        esp.Name.Size = 13
        esp.Name.Center = true
        esp.Name.Outline = true
        esp.Name.Color = Color3.new(1, 1, 1)
        esp.Name.OutlineColor = Color3.new(0, 0, 0)
        esp.Name.Font = 2

        esp.Box = Drawing.new("Square")
        esp.Box.Visible = false
        esp.Box.Thickness = 1
        esp.Box.Color = Color3.new(1, 1, 1)
        esp.Box.Filled = false

        esp.HealthBar = Drawing.new("Line")
        esp.HealthBar.Visible = false
        esp.HealthBar.Thickness = 2
        esp.HealthBar.Color = Color3.fromRGB(0, 255, 0)

        esp.HealthBG = Drawing.new("Line")
        esp.HealthBG.Visible = false
        esp.HealthBG.Thickness = 2
        esp.HealthBG.Color = Color3.fromRGB(80, 80, 80)
    end)
    ESPCache[player] = esp
end

local function RemoveESP(player)
    local esp = ESPCache[player]
    if esp then
        pcall(function()
            if esp.Name then esp.Name:Remove() end
            if esp.Box then esp.Box:Remove() end
            if esp.HealthBar then esp.HealthBar:Remove() end
            if esp.HealthBG then esp.HealthBG:Remove() end
        end)
        ESPCache[player] = nil
    end
end

Players.PlayerRemoving:Connect(RemoveESP)

local Highlights = {}

local function GetNearestTarget()
    local nearest, nearDist = nil, math.huge
    local maxDist = Flags.Slider["Max Distance"] or 500
    local myRoot = LP.Character and (LP.Character:FindFirstChild("HumanoidRootPart") or LP.Character:FindFirstChild("UpperTorso"))
    if not myRoot then return nil end

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local hum = p.Character:FindFirstChildWhichIsA("Humanoid")
            local head = p.Character:FindFirstChild("Head")
            if hum and head and hum.Health > 0 then
                local dist = (head.Position - myRoot.Position).Magnitude
                if dist <= maxDist then
                    if Flags.Toggle["Visible Check"] then
                        local ray = workspace:Raycast(Cam.CFrame.Position, (head.Position - Cam.CFrame.Position).Unit * dist, RaycastParams.new())
                        if ray and ray.Instance and not ray.Instance:IsDescendantOf(p.Character) then
                            continue
                        end
                    end
                    local screenPos = Cam:WorldToViewportPoint(head.Position)
                    if screenPos.Z > 0 then
                        local fovSize = Flags.Slider["FOV Size"] or 150
                        local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                        if screenDist < fovSize and screenDist < nearDist then
                            nearest = p
                            nearDist = screenDist
                        end
                    end
                end
            end
        end
    end
    return nearest
end


local gunModConnection
local function ApplyGunMods()
    local char = LP.Character
    if not char then return end
    local tool = char:FindFirstChildWhichIsA("Tool")
    if not tool then return end

    for _, desc in pairs(tool:GetDescendants()) do
        if desc:IsA("NumberValue") or desc:IsA("IntValue") then
            local n = desc.Name:lower()
            if Flags.Toggle["No Recoil"] and (n:find("recoil") or n:find("kick")) then
                desc.Value = 0
            end
            if Flags.Toggle["No Spread"] and (n:find("spread") or n:find("accuracy") or n:find("cone")) then
                desc.Value = 0
            end
            if Flags.Toggle["Rapid Fire"] and (n:find("firerate") or n:find("fire_rate") or n:find("rpm") or n:find("cooldown") or n:find("delay")) then
                if desc.Value > 0.01 then desc.Value = 0.01 end
            end
            if Flags.Toggle["Instant Reload"] and (n:find("reload") or n:find("reloadtime") or n:find("reload_time")) then
                desc.Value = 0.01
            end
        end
        if desc:IsA("BoolValue") then
            local n = desc.Name:lower()
            if Flags.Toggle["No Recoil"] and n:find("recoil") then desc.Value = false end
        end
    end

    if Flags.Toggle["No Recoil"] or Flags.Toggle["No Spread"] or Flags.Toggle["Rapid Fire"] then
        pcall(function()
            for _, module in pairs(tool:GetDescendants()) do
                if module:IsA("ModuleScript") then
                    local ok, config = pcall(require, module)
                    if ok and type(config) == "table" then
                        if Flags.Toggle["No Recoil"] then
                            if config.Recoil then config.Recoil = 0 end
                            if config.RecoilX then config.RecoilX = 0 end
                            if config.RecoilY then config.RecoilY = 0 end
                            if config.KickBack then config.KickBack = 0 end
                            if config.CameraRecoil then config.CameraRecoil = 0 end
                            if config.VerticalRecoil then config.VerticalRecoil = 0 end
                            if config.HorizontalRecoil then config.HorizontalRecoil = 0 end
                        end
                        if Flags.Toggle["No Spread"] then
                            if config.Spread then config.Spread = 0 end
                            if config.MinSpread then config.MinSpread = 0 end
                            if config.MaxSpread then config.MaxSpread = 0 end
                            if config.SpreadIncrease then config.SpreadIncrease = 0 end
                            if config.HipFireSpread then config.HipFireSpread = 0 end
                            if config.AimSpread then config.AimSpread = 0 end
                            if config.Cone then config.Cone = 0 end
                        end
                        if Flags.Toggle["Rapid Fire"] then
                            if config.FireRate then config.FireRate = 0.01 end
                            if config.RPM then config.RPM = 9999 end
                            if config.Cooldown then config.Cooldown = 0.01 end
                            if config.FireDelay then config.FireDelay = 0.01 end
                        end
                        if Flags.Toggle["Instant Reload"] then
                            if config.ReloadTime then config.ReloadTime = 0.01 end
                            if config.Reload then config.Reload = 0.01 end
                        end
                    end
                end
            end
        end)
    end
end


local origBrightness = Light.Brightness
local origClock = Light.ClockTime
local origAmbient = Light.Ambient
local origOutAmbient = Light.OutdoorAmbient
local origFogEnd = Light.FogEnd

Run.RenderStepped:Connect(function(dt)
    pcall(function()
        local char = LP.Character
        local hum = char and char:FindFirstChildWhichIsA("Humanoid")
        local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso"))

        if Flags.Toggle["Fly"] and root then
            local speed = Flags.Slider["Fly Speed"] or 60
            local vel = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then vel = vel + Cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then vel = vel - Cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then vel = vel - Cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then vel = vel + Cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then vel = vel + Vector3.new(0, 1, 0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then vel = vel - Vector3.new(0, 1, 0) end
            if vel.Magnitude > 0 then vel = vel.Unit end
            root.Velocity = Vector3.new(0, 0.1, 0)
            root.CFrame = root.CFrame + vel * speed * dt
        end

        if Flags.Toggle["Infinite Stamina"] and char then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("NumberValue") and (v.Name:lower():find("stamina") or v.Name:lower():find("sprint") or v.Name:lower():find("energy")) then
                    v.Value = v:GetAttribute("Max") or 100
                end
            end
            pcall(function()
                local staminaAttr = char:GetAttribute("Stamina")
                if staminaAttr then char:SetAttribute("Stamina", 100) end
            end)
            if hum then
                pcall(function()
                    local s = hum:GetAttribute("Stamina")
                    if s then hum:SetAttribute("Stamina", 100) end
                end)
            end
        end

        if Flags.Toggle["No Fall Damage"] and hum then
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        end

        if Flags.Toggle["No Ragdoll"] and hum then
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        end

        if Flags.Toggle["No Recoil"] or Flags.Toggle["No Spread"] or Flags.Toggle["Rapid Fire"] or Flags.Toggle["Instant Reload"] then
            ApplyGunMods()
        end

        if Flags.Toggle["Fullbright"] then
            Light.Brightness = 2
            Light.Ambient = Color3.new(1, 1, 1)
            Light.OutdoorAmbient = Color3.new(1, 1, 1)
            Light.FogEnd = 100000
            pcall(function()
                local a = Light:FindFirstChildWhichIsA("Atmosphere")
                if a then a.Density = 0 end
            end)
        end

        if Flags.Toggle["Night Vision"] then
            Light.Brightness = 3
            Light.ClockTime = 14
        end

        if Flags.Toggle["No Fog"] then
            Light.FogEnd = 100000
            pcall(function()
                local a = Light:FindFirstChildWhichIsA("Atmosphere")
                if a then a.Density = 0; a.Haze = 0 end
            end)
        end

        if Flags.Toggle["No Flashbang"] then
            pcall(function()
                local pg = LP.PlayerGui
                if pg then
                    for _, gui in pairs(pg:GetDescendants()) do
                        if gui:IsA("Frame") and (gui.Name:lower():find("flash") or gui.Name:lower():find("blind")) then
                            gui.Visible = false
                        end
                    end
                end
            end)
        end

        if Flags.Toggle["No Smoke"] then
            pcall(function()
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Smoke") or v:IsA("ParticleEmitter") and v.Name:lower():find("smoke") then
                        v.Enabled = false
                    end
                end
            end)
        end

        if Flags.Toggle["FOV Enabled"] and FOVCircle then
            FOVCircle.Visible = true
            FOVCircle.Radius = Flags.Slider["FOV Size"] or 150
            FOVCircle.Filled = Flags.Toggle["FOV Filled"] or false
            FOVCircle.Transparency = 1 - (Flags.Slider["FOV Transparency"] or 30) / 100
            FOVCircle.Position = Vector2.new(Mouse.X, Mouse.Y)
        elseif FOVCircle then
            FOVCircle.Visible = false
        end

        if Flags.Toggle["ESP Enabled"] then
            local maxDist = Flags.Slider["ESP Max Distance"] or 500
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LP and player.Character then
                    CreateESP(player)
                    local esp = ESPCache[player]
                    if not esp then continue end

                    local pChar = player.Character
                    local pHum = pChar:FindFirstChildWhichIsA("Humanoid")
                    local pRoot = pChar:FindFirstChild("HumanoidRootPart") or pChar:FindFirstChild("UpperTorso")
                    local pHead = pChar:FindFirstChild("Head")

                    if pHum and pRoot and pHead and pHum.Health > 0 and root then
                        local dist = (pRoot.Position - root.Position).Magnitude
                        if dist <= maxDist then
                            local pos, vis = Cam:WorldToViewportPoint(pRoot.Position)
                            local headPos = Cam:WorldToViewportPoint(pHead.Position + Vector3.new(0, 0.5, 0))
                            local legPos = Cam:WorldToViewportPoint(pRoot.Position - Vector3.new(0, 3, 0))

                            if vis then
                                local height = math.abs(headPos.Y - legPos.Y)
                                local width = height * 0.6

                                if esp.Name and Flags.Toggle["ESP Names"] then
                                    esp.Name.Visible = true
                                    local txt = player.DisplayName
                                    if Flags.Toggle["ESP Distance"] then
                                        txt = txt .. " [" .. math.floor(dist) .. "m]"
                                    end
                                    if Flags.Toggle["ESP Health"] then
                                        txt = txt .. " " .. math.floor(pHum.Health) .. "hp"
                                    end
                                    esp.Name.Text = txt
                                    esp.Name.Position = Vector2.new(pos.X, headPos.Y - 16)
                                elseif esp.Name then
                                    esp.Name.Visible = false
                                end

                                if esp.Box and Flags.Toggle["ESP Boxes"] then
                                    esp.Box.Visible = true
                                    esp.Box.Size = Vector2.new(width, height)
                                    esp.Box.Position = Vector2.new(pos.X - width/2, headPos.Y)
                                    local hp = pHum.Health / pHum.MaxHealth
                                    esp.Box.Color = Color3.fromRGB(255 * (1 - hp), 255 * hp, 0)
                                elseif esp.Box then
                                    esp.Box.Visible = false
                                end

                                if esp.HealthBG and esp.HealthBar and Flags.Toggle["ESP Health"] then
                                    local barX = pos.X - width/2 - 5
                                    esp.HealthBG.Visible = true
                                    esp.HealthBG.From = Vector2.new(barX, headPos.Y)
                                    esp.HealthBG.To = Vector2.new(barX, legPos.Y)
                                    local hp = math.clamp(pHum.Health / pHum.MaxHealth, 0, 1)
                                    esp.HealthBar.Visible = true
                                    esp.HealthBar.From = Vector2.new(barX, legPos.Y)
                                    esp.HealthBar.To = Vector2.new(barX, legPos.Y - height * hp)
                                    esp.HealthBar.Color = Color3.fromRGB(255*(1-hp), 255*hp, 0)
                                elseif esp.HealthBG then
                                    esp.HealthBG.Visible = false
                                    esp.HealthBar.Visible = false
                                end
                            else
                                if esp.Name then esp.Name.Visible = false end
                                if esp.Box then esp.Box.Visible = false end
                                if esp.HealthBG then esp.HealthBG.Visible = false end
                                if esp.HealthBar then esp.HealthBar.Visible = false end
                            end
                        else
                            if esp.Name then esp.Name.Visible = false end
                            if esp.Box then esp.Box.Visible = false end
                            if esp.HealthBG then esp.HealthBG.Visible = false end
                            if esp.HealthBar then esp.HealthBar.Visible = false end
                        end
                    else
                        if esp.Name then esp.Name.Visible = false end
                        if esp.Box then esp.Box.Visible = false end
                        if esp.HealthBG then esp.HealthBG.Visible = false end
                        if esp.HealthBar then esp.HealthBar.Visible = false end
                    end
                end
            end
        else
            for _, esp in pairs(ESPCache) do
                pcall(function()
                    if esp.Name then esp.Name.Visible = false end
                    if esp.Box then esp.Box.Visible = false end
                    if esp.HealthBG then esp.HealthBG.Visible = false end
                    if esp.HealthBar then esp.HealthBar.Visible = false end
                end)
            end
        end

        if Flags.Toggle["Chams Enabled"] then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LP and player.Character then
                    if not Highlights[player] then
                        local hl = Instance.new("Highlight")
                        hl.FillColor = Color3.fromRGB(255, 0, 0)
                        hl.OutlineColor = Color3.new(1, 1, 1)
                        hl.FillTransparency = 0.5
                        hl.OutlineTransparency = 0
                        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        hl.Adornee = player.Character
                        hl.Parent = player.Character
                        Highlights[player] = hl
                    end
                end
            end
        else
            for p, hl in pairs(Highlights) do
                pcall(function() hl:Destroy() end)
                Highlights[p] = nil
            end
        end
    end)
end)

LP.Idled:Connect(function()
    if Flags.Toggle["Anti AFK"] then
        pcall(function()
            local vu = game:GetService("VirtualUser")
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end)
    end
end)

LP.CharacterAdded:Connect(function(char)
    for p, hl in pairs(Highlights) do
        pcall(function() hl:Destroy() end)
        Highlights[p] = nil
    end
end)

warn("[CrimHub v4] Loaded!")
warn("[CrimHub v4] RightCtrl = toggle menu")
warn("[CrimHub v4] Semua toggle OFF — aktifkan manual")
warn("[CrimHub v4] Debug > Scan untuk lihat game structure")
