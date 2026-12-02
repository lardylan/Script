local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local AIMBOT_ACTIVE = false
local FOV_RADIUS = 140
local MAX_FOV = 500
local TARGET_MODES = {"CABEZA", "PANZA", "PIE"}
local TARGET_INDEX = 1
local SMOOTHNESS = 0.25

local function getParentGui()
    local ok, res = pcall(function()
        return gethui and gethui() or CoreGui
    end)
    if ok and res then
        return res
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local parentGui = getParentGui()
local oldGui = parentGui:FindFirstChild("LARDYLAN_RIVALS_HUB")
if oldGui then
    oldGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LARDYLAN_RIVALS_HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = parentGui

local FovCircle = Instance.new("Frame")
FovCircle.Name = "FOVCircle"
FovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FovCircle.Position = UDim2.fromScale(0.5, 0.5)
FovCircle.Size = UDim2.fromOffset(FOV_RADIUS * 2, FOV_RADIUS * 2)
FovCircle.BackgroundColor3 = Color3.fromRGB(160, 160, 160)
FovCircle.BackgroundTransparency = 0.85
FovCircle.BorderSizePixel = 0
FovCircle.Visible = false
FovCircle.Parent = ScreenGui

local FovCorner = Instance.new("UICorner")
FovCorner.CornerRadius = UDim.new(1, 0)
FovCorner.Parent = FovCircle

local FovStroke = Instance.new("UIStroke")
FovStroke.Color = Color3.fromRGB(190, 190, 190)
FovStroke.Thickness = 2
FovStroke.Transparency = 0.25
FovStroke.Parent = FovCircle

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.fromOffset(370, 126)
MainFrame.Position = UDim2.new(0.5, -185, 0.12, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(52, 52, 60)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
TopBar.BorderSizePixel = 0
TopBar.Active = true
TopBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 14)
TopCorner.Parent = TopBar

local TopFiller = Instance.new("Frame")
TopFiller.Size = UDim2.new(1, 0, 0, 12)
TopFiller.Position = UDim2.new(0, 0, 1, -12)
TopFiller.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
TopFiller.BorderSizePixel = 0
TopFiller.Parent = TopBar

local IconImage = Instance.new("ImageLabel")
IconImage.Name = "HubIcon"
IconImage.Size = UDim2.fromOffset(26, 26)
IconImage.Position = UDim2.new(0, 10, 0.5, -13)
IconImage.BackgroundTransparency = 1
IconImage.Image = "rbxthumb://type=Asset&id=106537499123131&w=420&h=420"
IconImage.Parent = TopBar

local IconCorner = Instance.new("UICorner")
IconCorner.CornerRadius = UDim.new(0, 6)
IconCorner.Parent = IconImage

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(1, -48, 1, 0)
TitleLabel.Position = UDim2.new(0, 42, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.RichText = true
TitleLabel.TextXAlignment = Enum.TextXAlignment.Right
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 15
TitleLabel.TextColor3 = Color3.fromRGB(240, 240, 245)
TitleLabel.Text = '👾 <font color="#3B82F6">𝐋</font>𝐀𝐑𝐃𝐘𝐋𝐀𝐍 • 𝐇 𝐔 𝐁'
TitleLabel.Parent = TopBar

local ButtonsRow = Instance.new("Frame")
ButtonsRow.Name = "ButtonsRow"
ButtonsRow.Size = UDim2.new(1, -20, 0, 36)
ButtonsRow.Position = UDim2.new(0, 10, 0, 44)
ButtonsRow.BackgroundTransparency = 1
ButtonsRow.Parent = MainFrame

local AimbotButton = Instance.new("TextButton")
AimbotButton.Name = "AimbotButton"
AimbotButton.Size = UDim2.new(0.485, 0, 1, 0)
AimbotButton.Position = UDim2.new(0, 0, 0, 0)
AimbotButton.BackgroundColor3 = Color3.fromRGB(70, 70, 78)
AimbotButton.BorderSizePixel = 0
AimbotButton.Font = Enum.Font.GothamBold
AimbotButton.TextSize = 13
AimbotButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AimbotButton.Text = "AIMBOT"
AimbotButton.Parent = ButtonsRow

local AimbotCorner = Instance.new("UICorner")
AimbotCorner.CornerRadius = UDim.new(0, 8)
AimbotCorner.Parent = AimbotButton

local CheckButton = Instance.new("TextButton")
CheckButton.Name = "CheckButton"
CheckButton.Size = UDim2.new(0.485, 0, 1, 0)
CheckButton.Position = UDim2.new(0.515, 0, 0, 0)
CheckButton.BackgroundColor3 = Color3.fromRGB(70, 70, 78)
CheckButton.BorderSizePixel = 0
CheckButton.Font = Enum.Font.GothamBold
CheckButton.TextSize = 12
CheckButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckButton.Text = "CHECK: CABEZA"
CheckButton.Parent = ButtonsRow

local CheckCorner = Instance.new("UICorner")
CheckCorner.CornerRadius = UDim.new(0, 8)
CheckCorner.Parent = CheckButton

local FovInput = Instance.new("TextBox")
FovInput.Name = "FovInput"
FovInput.Size = UDim2.new(1, -20, 0, 30)
FovInput.Position = UDim2.new(0, 10, 0, 88)
FovInput.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
FovInput.BorderSizePixel = 0
FovInput.ClearTextOnFocus = false
FovInput.Font = Enum.Font.GothamMedium
FovInput.TextSize = 13
FovInput.TextColor3 = Color3.fromRGB(240, 240, 245)
FovInput.PlaceholderColor3 = Color3.fromRGB(145, 145, 160)
FovInput.PlaceholderText = "Radio FOV (max 500)"
FovInput.Text = tostring(FOV_RADIUS)
FovInput.Parent = MainFrame

local FovInputCorner = Instance.new("UICorner")
FovInputCorner.CornerRadius = UDim.new(0, 8)
FovInputCorner.Parent = FovInput

local FovInputStroke = Instance.new("UIStroke")
FovInputStroke.Color = Color3.fromRGB(64, 64, 76)
FovInputStroke.Thickness = 1
FovInputStroke.Parent = FovInput

local dragging = false
local dragInput = nil
local dragStart = Vector2.zero
local startPos = MainFrame.Position

local function updateDrag(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        dragInput = input

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                dragInput = nil
            end
        end)
    end
end)

TopBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
        if dragging and input == dragInput then
            updateDrag(input)
        end
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        updateDrag(input)
    end
end)

local function setFovRadius(newRadius)
    FOV_RADIUS = math.clamp(newRadius, 10, MAX_FOV)
    FovCircle.Size = UDim2.fromOffset(FOV_RADIUS * 2, FOV_RADIUS * 2)
    FovInput.Text = tostring(FOV_RADIUS)
end

local aimbotInitialized = false

AimbotButton.MouseButton1Click:Connect(function()
    if not aimbotInitialized then
        aimbotInitialized = true
        AIMBOT_ACTIVE = true
        AimbotButton.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
        FovCircle.Visible = true
    else
        AIMBOT_ACTIVE = not AIMBOT_ACTIVE
        if AIMBOT_ACTIVE then
            AimbotButton.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
            FovCircle.Visible = true
        else
            AimbotButton.BackgroundColor3 = Color3.fromRGB(220, 38, 38)
            FovCircle.Visible = false
        end
    end
end)

CheckButton.MouseButton1Click:Connect(function()
    TARGET_INDEX = (TARGET_INDEX % #TARGET_MODES) + 1
    CheckButton.Text = "CHECK: " .. TARGET_MODES[TARGET_INDEX]
end)

FovInput.FocusLost:Connect(function()
    local cleaned = string.match(FovInput.Text, "%-?%d+")
    local num = cleaned and tonumber(cleaned) or nil
    if num ~= nil then
        if num > MAX_FOV then
            num = MAX_FOV
        elseif num < 10 then
            num = 10
        end
        setFovRadius(num)
    else
        FovInput.Text = tostring(FOV_RADIUS)
    end
end)

local function isEnemy(player)
    if player == LocalPlayer then
        return false
    end
    if LocalPlayer.Team ~= nil and player.Team ~= nil then
        if player.Team == LocalPlayer.Team then
            return false
        end
    end
    return true
end

local function getTargetPart(character)
    local mode = TARGET_MODES[TARGET_INDEX]
    if mode == "CABEZA" then
        return character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
    elseif mode == "PANZA" then
        return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
    elseif mode == "PIE" then
        return character:FindFirstChild("LeftFoot") or character:FindFirstChild("RightFoot") or character:FindFirstChild("LeftLowerLeg") or character:FindFirstChild("RightLowerLeg") or character:FindFirstChild("HumanoidRootPart")
    end
    return character:FindFirstChild("Head")
end

local function getClosestEnemyInFov()
    if not Camera then
        Camera = Workspace.CurrentCamera
    end
    if not Camera then
        return nil
    end

    local viewportSize = Camera.ViewportSize
    local screenCenter = Vector2.new(viewportSize.X * 0.5, viewportSize.Y * 0.5)
    FovCircle.Position = UDim2.fromOffset(screenCenter.X, screenCenter.Y)

    local bestPart = nil
    local shortestDistance = FOV_RADIUS

    for _, player in ipairs(Players:GetPlayers()) do
        if isEnemy(player) then
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.Health > 0 and humanoid:GetState() ~= Enum.HumanoidStateType.Dead then
                    local targetPart = getTargetPart(character)
                    if targetPart and targetPart:IsA("BasePart") then
                        local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                        if onScreen and screenPos.Z > 0 then
                            local pos2D = Vector2.new(screenPos.X, screenPos.Y)
                            local distFromCenter = (pos2D - screenCenter).Magnitude
                            if distFromCenter <= FOV_RADIUS and distFromCenter < shortestDistance then
                                shortestDistance = distFromCenter
                                bestPart = targetPart
                            end
                        end
                    end
                end
            end
        end
    end

    return bestPart
end

RunService.RenderStepped:Connect(function(dt)
    if not Camera then
        Camera = Workspace.CurrentCamera
    end
    if not Camera then
        return
    end

    local viewportSize = Camera.ViewportSize
    local screenCenter = Vector2.new(viewportSize.X * 0.5, viewportSize.Y * 0.5)
    FovCircle.Position = UDim2.fromOffset(screenCenter.X, screenCenter.Y)
    FovCircle.Size = UDim2.fromOffset(FOV_RADIUS * 2, FOV_RADIUS * 2)

    if not AIMBOT_ACTIVE then
        return
    end

    local targetPart = getClosestEnemyInFov()
    if targetPart then
        local currentPos = Camera.CFrame.Position
        local desiredCFrame = CFrame.lookAt(currentPos, targetPart.Position)
        local alpha = 1 - math.exp(-14 * SMOOTHNESS * math.clamp(dt, 0.001, 0.05))
        Camera.CFrame = Camera.CFrame:Lerp(desiredCFrame, alpha)
    end
end)
