-- KNOCKOUT ADMIN SYSTEM COMPLETO
-- feito pro seu jogo

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer


--------------------------------------------------
-- CONFIG
--------------------------------------------------

local CONFIG = {

    HighlightColor = Color3.fromRGB(255,0,0),
    AimColor = Color3.fromRGB(0,255,0),
    TextColor = Color3.fromRGB(0,255,0),

}


--------------------------------------------------
-- PEGAR FORÇA
--------------------------------------------------

local function getForce(character)

    local names = {
        "Force",
        "Power",
        "Strength",
        "Knockback",
        "PushForce"
    }

    for _,name in pairs(names) do

        local obj = character:FindFirstChild(name)

        if obj and obj.Value then
            return obj.Value
        end

    end

    return "?"
end


--------------------------------------------------
-- HIGHLIGHT
--------------------------------------------------

local function addHighlight(character)

    if character:FindFirstChild("ADMIN_HIGHLIGHT") then return end

    local highlight = Instance.new("Highlight")

    highlight.Name = "ADMIN_HIGHLIGHT"

    highlight.FillColor = CONFIG.HighlightColor
    highlight.FillTransparency = 0.5

    highlight.OutlineTransparency = 0

    highlight.Parent = character

end


--------------------------------------------------
-- DISTANCIA + FORÇA
--------------------------------------------------

local function addBillboard(character)

    local head = character:WaitForChild("Head")

    if head:FindFirstChild("ADMIN_TAG") then return end

    local gui = Instance.new("BillboardGui")

    gui.Name = "ADMIN_TAG"

    gui.Size = UDim2.new(0,200,0,50)
    gui.StudsOffset = Vector3.new(0,4,0)
    gui.AlwaysOnTop = true

    gui.Parent = head


    local text = Instance.new("TextLabel")

    text.Size = UDim2.new(1,0,1,0)
    text.BackgroundTransparency = 1
    text.TextScaled = true
    text.TextStrokeTransparency = 0
    text.TextColor3 = CONFIG.TextColor

    text.Parent = gui


    RunService.RenderStepped:Connect(function()

        if character and character.Parent and LocalPlayer.Character then

            local myRoot = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local root = character:FindFirstChild("HumanoidRootPart")

            if myRoot and root then

                local dist = math.floor((myRoot.Position - root.Position).Magnitude)

                local force = getForce(character)

                text.Text =
                    character.Name..
                    "\nDist: "..dist..
                    "\nForça: "..force

            end

        end

    end)

end


--------------------------------------------------
-- LINHA DE MIRA
--------------------------------------------------

local function addAimLine(character)

    local root = character:WaitForChild("HumanoidRootPart")

    if root:FindFirstChild("ADMIN_AIM") then return end


    local att0 = Instance.new("Attachment")
    att0.Parent = root


    local att1 = Instance.new("Attachment")
    att1.Position = Vector3.new(0,0,-200)
    att1.Parent = root


    local beam = Instance.new("Beam")

    beam.Name = "ADMIN_AIM"

    beam.Attachment0 = att0
    beam.Attachment1 = att1

    beam.Width0 = 0.2
    beam.Width1 = 0.2

    beam.Color = ColorSequence.new(CONFIG.AimColor)

    beam.FaceCamera = true

    beam.Parent = root

end


--------------------------------------------------
-- SETUP PLAYER
--------------------------------------------------

local function setupPlayer(player)

    if player == LocalPlayer then return end

    player.CharacterAdded:Connect(function(character)

        character:WaitForChild("HumanoidRootPart")

        addHighlight(character)
        addBillboard(character)
        addAimLine(character)

    end)


    if player.Character then

        addHighlight(player.Character)
        addBillboard(player.Character)
        addAimLine(player.Character)

    end

end


--------------------------------------------------
-- LOOP PLAYERS
--------------------------------------------------

for _,player in pairs(Players:GetPlayers()) do
    setupPlayer(player)
end


Players.PlayerAdded:Connect(setupPlayer)


--------------------------------------------------
-- PODER ADMIN (EXEMPLO)
--------------------------------------------------

if LocalPlayer.Character then

    local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.WalkSpeed = 32
        hum.JumpPower = 100
    end

end


LocalPlayer.CharacterAdded:Connect(function(char)

    local hum = char:WaitForChild("Humanoid")

    hum.WalkSpeed = 32
    hum.JumpPower = 100

end)


print("ADMIN SYSTEM CARREGADO")
