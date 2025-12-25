local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

_G.AutoAttack = false
local NPC_NAME = "Dummy"
local ATTACK_DISTANCE = 3

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 200, 0, 100)
Frame.Position = UDim2.new(0, 20, 0, 200)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true

local Toggle = Instance.new("TextButton")
Toggle.Parent = Frame
Toggle.Size = UDim2.new(1, -20, 1, -20)
Toggle.Position = UDim2.new(0, 10, 0, 10)
Toggle.Text = "OFF"
Toggle.TextColor3 = Color3.fromRGB(255,255,255)
Toggle.BackgroundColor3 = Color3.fromRGB(170,0,0)

Toggle.MouseButton1Click:Connect(function()
	_G.AutoAttack = not _G.AutoAttack
	if _G.AutoAttack then
		Toggle.Text = "ON"
		Toggle.BackgroundColor3 = Color3.fromRGB(0,170,0)
	else
		Toggle.Text = "OFF"
		Toggle.BackgroundColor3 = Color3.fromRGB(170,0,0)
	end
end)

local function attackNPC(npc)
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local nhrp = npc:FindFirstChild("HumanoidRootPart")
	if hrp and nhrp then
		hrp.CFrame = nhrp.CFrame * CFrame.new(0,0,-ATTACK_DISTANCE)
	end
end

RunService.RenderStepped:Connect(function()
	if not _G.AutoAttack then return end
	for _, npc in ipairs(workspace:GetChildren()) do
		if npc.Name == NPC_NAME then
			attackNPC(npc)
		end
	end
end)
