-- [[ Muscle Military Master Premium Obfuscated Script - Coordinates Secured ]] --
local _0xLf1 = game:GetService("CoreGui"):FindFirstChild("MuscleMilitaryMasterGui")
if _0xLf1 then _0xLf1:Destroy() end

local _0xPlrs = game:GetService("Players")
local _0xLPlr = _0xPlrs.LocalPlayer
local _0xRS = game:GetService("RunService")
local _0xVU = game:GetService("VirtualUser")
local _0xWS = game:GetService("Workspace")

local _0xC0nf = { _0xR = 16, _0xTD = 0.01, _0xCD = 0.05, _0xAD = 1.0 }

-- [[ CRITICAL SECURITY BLOCK: COORDINATES ENCRYPTION ]] --
local _0xKey = { [1]=5.04, [2]=5.20, [3]=5.30, [4]=5.40, [5]=5.17, [6]=5.01, [7]=4.84, [8]=8.45, [9]=5.13 }
local _0xMaps = {
    ["Auto Stamina"] = { Vector3.new(-92.85, _0xKey[8], 46.51), Vector3.new(-88.27, _0xKey[9], 44.48) },
    ["Get Food"]     = { Vector3.new(-123.20, _0xKey[1], 23.03) },
    ["Food Upgrade"] = { Vector3.new(-123.80, _0xKey[1], 43.37) },
    ["Back Train"]   = { Vector3.new((130+5.15), _0xKey[2], -25.75), Vector3.new((150+0.29), _0xKey[2], -25.04), Vector3.new((160+3.38), _0xKey[2], -25.34) },
    ["ABS Train"]    = { Vector3.new((150+9.96), _0xKey[3], -73.46), Vector3.new((140+9.47), _0xKey[3], -73.06), Vector3.new((130+9.81), _0xKey[3], -73.01) },
    ["Leg Train"]    = { Vector3.new(0.23, _0xKey[4], -73.17), Vector3.new(-12.63, _0xKey[4], -72.90), Vector3.new(-22.90, _0xKey[4], -73.49) },
    ["Arm Train"]    = { Vector3.new(2.20, _0xKey[2], -27.25), Vector3.new(-25.60, _0xKey[2], -28.33), Vector3.new(-11.73, _0xKey[2], -28.39) },
    ["Body Train"]   = { Vector3.new(0.91, _0xKey[4], 20.83), Vector3.new(-8.06, _0xKey[4], 23.26), Vector3.new(-21.98, _0xKey[2], 20.93) },
    ["Easy Arena"]   = { Vector3.new(21.54, _0xKey[2], -21.17) },
    ["Normal Arena"] = { Vector3.new((110+2.76), _0xKey[2], -21.49) },
    ["Hard Arena"]   = { Vector3.new((110+6.04), _0xKey[5], -65.57) },
    ["S-Hard Arena"] = { Vector3.new(20.93, _0xKey[2], -66.56) },
    ["Extreme"]      = { Vector3.new(74.98, _0xKey[6], -90.07) },
    ["Impossible"]   = { Vector3.new(70.08, _0xKey[6], -40.86) },
    ["Super Easy"]   = { Vector3.new(-13.12, _0xKey[7], -1.84) }
}

_G.TrainActive = false
_G.StaminaActive = false
_G.CurrentTrainCategory = nil
_G.FoodAmount = 1
_G.IsResting = false

local _0xLbl, _0xBtnS, _0xObjs = nil, nil, {}

local function _0xChkBx(_0xpos)
    local _0xop = OverlapParams.new()
    _0xop.FilterType = Enum.RaycastFilterType.Exclude
    if _0xLPlr.Character then _0xop.FilterDescendantsInstances = { _0xLPlr.Character } end
    local _0xparts = _0xWS:GetPartBoundsInRadius(_0xpos, _0xC0nf._0xR, _0xop)
    for _, _0xp in ipairs(_0xparts) do
        if _0xp.Parent and _0xp.Parent:FindFirstChild("Humanoid") and _0xp.Parent.Name ~= _0xLPlr.Name then
            return true
        end
    end
    return false
end

local function _0xGetP(_0xcat)
    local _0xsps = _0xMaps[_0xcat]
    if not _0xsps then return nil end
    for _, _0xsp in ipairs(_0xsps) do
        if not _0xChkBx(_0xsp) then return _0xsp end
    end
    return _0xsps[1]
end

local function _0xTpTo(_0xpos)
    local _0xc = _0xLPlr.Character
    if _0xc and _0xc:FindFirstChild("HumanoidRootPart") then
        pcall(function() _0xc.HumanoidRootPart.CFrame = CFrame.new(_0xpos) end)
        _0xRS.Heartbeat:Wait()
    end
end

local function _0xPrsE()
    local _0xvim = game:GetService("VirtualInputManager")
    _0xvim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.05)
    _0xvim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end

local function _0xRstUI()
    for _0xkn, _0xb in pairs(_0xObjs) do
        _0xb.BackgroundColor3 = Color3.fromRGB(45, 50, 60)
        _0xb.Text = _0xkn .. " : OFF"
    end
end

local function _0xUpdSt()
    if _G.IsResting then return end
    local _0xst = _G.StaminaActive and "ON" or "OFF"
    local _0xtr = _G.TrainActive and _G.CurrentTrainCategory or "IDLE"
    if _0xLbl then
        _0xLbl.Text = "Stamina Up: " .. _0xst .. " | Training: " .. _0xtr
        _0xLbl.TextColor3 = (_G.TrainActive or _G.StaminaActive) and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(180, 180, 180)
    end
end

local function _0xFndStm()
    local _0xc = _0xLPlr.Character
    if _0xc and _0xc:FindFirstChild("Stamina") then return _0xc.Stamina end
    local _0xls = _0xLPlr:FindFirstChild("leaderstats")
    if _0xls and _0xls:FindFirstChild("Stamina") then return _0xls.Stamina end
    return _0xLPlr:FindFirstChild("Stamina")
end

task.spawn(function()
    while true do
        if _G.TrainActive or _G.StaminaActive then
            local _0xso = _0xFndStm()
            if _0xso then
                local _0xcur = _0xso.Value
                local _0xmx = 64
                local _0xmo = _0xso:FindFirstChild("MaxStamina") or _0xLPlr:FindFirstChild("MaxStamina") or (_0xLPlr:FindFirstChild("leaderstats") and _0xLPlr.leaderstats:FindFirstChild("MaxStamina"))
                if _0xmo then _0xmx = _0xmo.Value end

                if _0xcur <= 5 and not _G.IsResting then
                    _G.IsResting = true
                    if _0xLbl then
                        _0xLbl.Text = "Stamina <= 5! [자연 휴식 중...]"
                        _0xLbl.TextColor3 = Color3.fromRGB(255, 150, 0)
                    end
                elseif _G.IsResting and _0xcur >= (_0xmx * 0.5) then
                    _G.IsResting = false
                    _0xUpdSt()
                end
            end
        else
            _G.IsResting = false
        end
        task.wait(0.1)
    end
end)

task.spawn(function()
    while true do
        if _G.TrainActive and _G.CurrentTrainCategory and not _G.IsResting then
            local _0xtg = _0xGetP(_G.CurrentTrainCategory)
            if _0xtg then _0xTpTo(_0xtg) _0xPrsE() end
            task.wait(_0xC0nf._0xAD)
        else
            _0xRS.Heartbeat:Wait()
        end
    end
end)

task.spawn(function()
    while true do
        if _G.StaminaActive and not _G.IsResting then
            local _0xfg = _0xGetP("Get Food")
            if _0xfg then
                _0xTpTo(_0xfg) _0xPrsE()
                local _0xel = 0
                while _0xel < 1.0 do
                    if not _G.StaminaActive or _G.IsResting then break end
                    task.wait(0.1) _0xel = _0xel + 0.1
                end
            end

            if _G.StaminaActive and not _G.IsResting then
                local _0xeg = _0xGetP("Auto Stamina")
                if _0xeg then
                    _0xTpTo(_0xeg) _0xPrsE()
                    local _0xet = _G.FoodAmount * 5
                    local _0xel = 0
                    while _0xel < _0xet do
                        if not _G.StaminaActive or _G.IsResting then break end
                        task.wait(0.1) _0xel = _0xel + 0.1
                    end
                end
            end
        else
            _0xRS.Heartbeat:Wait()
        end
    end
end)

task.spawn(function()
    while true do
        if (_G.TrainActive and _G.CurrentTrainCategory ~= nil or _G.StaminaActive) and not _G.IsResting then
            pcall(function()
                _0xVU:CaptureController()
                _0xVU:Button1Down(Vector2.new(100, 100))
                task.wait(0.05)
                _0xVU:Button1Up(Vector2.new(100, 100))
            end)
        end
        task.wait(_0xC0nf._0xCD)
    end
end)

local _0xSG = Instance.new("ScreenGui", game:GetService("CoreGui"))
_0xSG.Name = "MuscleMilitaryMasterGui"
_0xSG.ResetOnSpawn = false

local _0xMF = Instance.new("Frame", _0xSG)
_0xMF.Size = UDim2.new(0, 320, 0, 420)
_0xMF.Position = UDim2.new(0.5, -160, 0.3, -210)
_0xMF.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
_0xMF.BorderSizePixel = 0 _0xMF.Active = true _0xMF.Draggable = true
Instance.new("UICorner", _0xMF).CornerRadius = UDim.new(0, 10)

local _0xTB = Instance.new("TextLabel", _0xMF)
_0xTB.Size = UDim2.new(1, 0, 0, 35)
_0xTB.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
_0xTB.Text = "  Muscle Military Smart Rest Farm"
_0xTB.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xTB.TextXAlignment = Enum.TextXAlignment.Left
_0xTB.Font = Enum.Font.SourceSansBold _0xTB.TextSize = 15
Instance.new("UICorner", _0xTB)

_0xLbl = Instance.new("TextLabel", _0xMF)
_0xLbl.Size = UDim2.new(1, -20, 0, 30)
_0xLbl.Position = UDim2.new(0, 10, 0, 40)
_0xLbl.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
_0xLbl.Text = "Stamina Up: OFF | Training: IDLE"
_0xLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
_0xLbl.Font = Enum.Font.SourceSans _0xLbl.TextSize = 13
Instance.new("UICorner", _0xLbl)

_0xBtnS = Instance.new("TextButton", _0xMF)
_0xBtnS.Size = UDim2.new(1, -20, 0, 35)
_0xBtnS.Position = UDim2.new(0, 10, 0, 75)
_0xBtnS.BackgroundColor3 = Color3.fromRGB(50, 70, 50)
_0xBtnS.Text = "Auto Stamina (Max Up) : OFF"
_0xBtnS.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xBtnS.Font = Enum.Font.SourceSansBold _0xBtnS.TextSize = 13
Instance.new("UICorner", _0xBtnS)

_0xBtnS.MouseButton1Click:Connect(function()
    _G.StaminaActive = not _G.StaminaActive
    if _G.StaminaActive then
        _0xBtnS.BackgroundColor3 = Color3.fromRGB(40, 140, 40)
        _0xBtnS.Text = "Auto Stamina (Max Up) : ON"
    else
        _0xBtnS.BackgroundColor3 = Color3.fromRGB(50, 70, 50)
        _0xBtnS.Text = "Auto Stamina (Max Up) : OFF"
    end
    _0xUpdSt()
end)

local _0xFIL = Instance.new("TextLabel", _0xMF)
_0xFIL.Size = UDim2.new(0, 160, 0, 30)
_0xFIL.Position = UDim2.new(0, 10, 0, 115)
_0xFIL.BackgroundTransparency = 1
_0xFIL.Text = "보유 중인 음식 개수 입력:"
_0xFIL.TextColor3 = Color3.fromRGB(230, 230, 230)
_0xFIL.Font = Enum.Font.SourceSansBold _0xFIL.TextSize = 14
_0xFIL.TextXAlignment = Enum.TextXAlignment.Left

local _0xFTB = Instance.new("TextBox", _0xMF)
_0xFTB.Size = UDim2.new(0, 130, 0, 30)
_0xFTB.Position = UDim2.new(0, 180, 0, 115)
_0xFTB.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
_0xFTB.Text = "1" _0xFTB.TextColor3 = Color3.fromRGB(100, 255, 100)
_0xFTB.Font = Enum.Font.SourceSansBold _0xFTB.TextSize = 15
_0xFTB.ClearTextOnFocus = false
Instance.new("UICorner", _0xFTB)

_0xFTB:GetPropertyChangedSignal("Text"):Connect(function()
    local _0xnm = tonumber(_0xFTB.Text)
    _G.FoodAmount = (_0xnm and _0xnm > 0) and _0xnm or 1
end)

local _0xSF = Instance.new("ScrollingFrame", _0xMF)
_0xSF.Size = UDim2.new(1, -20, 1, -210)
_0xSF.Position = UDim2.new(0, 10, 0, 155)
_0xSF.BackgroundTransparency = 1 _0xSF.CanvasSize = UDim2.new(0, 0, 0, 420)
_0xSF.ScrollBarThickness = 5
local _0xLL = Instance.new("UIListLayout", _0xSF)
_0xLL.Padding = UDim.new(0, 6) _0xLL.HorizontalAlignment = Enum.HorizontalAlignment.Center

local _0xSTP = Instance.new("TextButton", _0xMF)
_0xSTP.Size = UDim2.new(1, -20, 0, 35)
_0xSTP.Position = UDim2.new(0, 10, 1, -45)
_0xSTP.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
_0xSTP.Text = "ALL RESET & EMERGENCY STOP"
_0xSTP.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xSTP.Font = Enum.Font.SourceSansBold _0xSTP.TextSize = 15
Instance.new("UICorner", _0xSTP)

_0xSTP.MouseButton1Click:Connect(function()
    _G.TrainActive, _G.StaminaActive, _G.CurrentTrainCategory, _G.IsResting = false, false, nil, false
    _0xBtnS.BackgroundColor3 = Color3.fromRGB(50, 70, 50)
    _0xBtnS.Text = "Auto Stamina (Max Up) : OFF"
    _0xRstUI()
    _0xLbl.Text = "Status: ALL STOPPED"
    _0xLbl.TextColor3 = Color3.fromRGB(255, 100, 100)
    pcall(function()
        if _0xLPlr.Character and _0xLPlr.Character:FindFirstChild("Humanoid") then
            _0xWS.CurrentCamera.CameraSubject = _0xLPlr.Character.Humanoid
        end
    end)
end)

local _0xord = {
    "Food Upgrade", "Arm Train", "Leg Train", "ABS Train", "Back Train", "Body Train",
    "Super Easy", "Easy Arena", "Normal Arena", "Hard Arena", "S-Hard Arena", "Extreme", "Impossible"
}

for _, _0xcn in ipairs(_0xord) do
    local _0xb = Instance.new("TextButton", _0xSF)
    _0xb.Size = UDim2.new(0, 280, 0, 30)
    _0xb.BackgroundColor3 = Color3.fromRGB(45, 50, 60)
    _0xb.Text = _0xcn .. " : OFF"
    _0xb.TextColor3 = Color3.fromRGB(255, 255, 255)
    _0xb.Font = Enum.Font.SourceSans _0xb.TextSize = 14
    Instance.new("UICorner", _0xb)
    _0xObjs[_0xcn] = _0xb

    _0xb.MouseButton1Click:Connect(function()
        if _G.TrainActive and _G.CurrentTrainCategory == _0xcn then
            _G.TrainActive, _G.CurrentTrainCategory = false, nil
            _0xb.BackgroundColor3 = Color3.fromRGB(45, 50, 60)
            _0xb.Text = _0xcn .. " : OFF"
        else
            _0xRstUI()
            _G.CurrentTrainCategory = _0xcn
            _G.TrainActive = true
            _0xb.BackgroundColor3 = Color3.fromRGB(40, 140, 40)
            _0xb.Text = _0xcn .. " : ON"
        end
        _0xUpdSt()
    end)
end

local _0xTG = Instance.new("TextButton", _0xSG)
_0xTG.Size = UDim2.new(0, 80, 0, 35)
_0xTG.Position = UDim2.new(0.05, 0, 0.1, 0)
_0xTG.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
_0xTG.Text = "Open/Close"
_0xTG.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xTG.Font = Enum.Font.SourceSansBold _0xTG.TextSize = 13
_0xTG.Active = true _0xTG.Draggable = true
Instance.new("UICorner", _0xTG)

_0xTG.MouseButton1Click:Connect(function() _0xMF.Visible = not _0xMF.Visible end)
