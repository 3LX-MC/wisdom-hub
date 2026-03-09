-- Wisdom Hub
-- Professional Anti‑AFK + Tabs UI

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- SETTINGS
local antiAFK = false
local timer = 0
local moveDelay = 60
local moveDistance = 3

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "WisdomHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- OPEN BUTTON
local open = Instance.new("TextButton")
open.Size = UDim2.new(0,120,0,40)
open.Position = UDim2.new(0,20,0.5,0)
open.Text = "OPEN HUB"
open.BackgroundColor3 = Color3.fromRGB(30,30,30)
open.TextColor3 = Color3.new(1,1,1)
open.Parent = gui
Instance.new("UICorner",open)

-- MAIN FRAME
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,420,0,300)
frame.Position = UDim2.new(0.5,-210,0.5,-150)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Visible = false
frame.Parent = gui
frame.Active = true
frame.Draggable = true
Instance.new("UICorner",frame)

-- OPEN ANIMATION
local function openAnimation()
	frame.Visible = true
	frame.Size = UDim2.new(0,0,0,0)
	TweenService:Create(
		frame,
		TweenInfo.new(0.35,Enum.EasingStyle.Back),
		{Size = UDim2.new(0,420,0,300)}
	):Play()
end

-- CLOSE BUTTON
local close = Instance.new("TextButton")
close.Size = UDim2.new(0,35,0,35)
close.Position = UDim2.new(1,-40,0,5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(200,60,60)
close.TextColor3 = Color3.new(1,1,1)
close.Parent = frame
Instance.new("UICorner",close)

-- TAB BAR
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1,0,0,40)
tabBar.Position = UDim2.new(0,0,0,40)
tabBar.BackgroundTransparency = 1
tabBar.Parent = frame

local tabs = {"Main","Player","Teleports","Settings"}
local pages = {}

for i,name in ipairs(tabs) do
	local tab = Instance.new("TextButton")
	tab.Size = UDim2.new(0.25,0,1,0)
	tab.Position = UDim2.new((i-1)*0.25,0,0,0)
	tab.Text = name
	tab.BackgroundColor3 = Color3.fromRGB(40,40,40)
	tab.TextColor3 = Color3.new(1,1,1)
	tab.Parent = tabBar
	Instance.new("UICorner",tab)

	local glow = Instance.new("UIStroke")
	glow.Thickness = 2
	glow.Parent = tab

	local page = Instance.new("Frame")
	page.Size = UDim2.new(1,0,1,-80)
	page.Position = UDim2.new(0,0,0,80)
	page.BackgroundTransparency = 1
	page.Visible = (i == 1)
	page.Parent = frame

	pages[name] = page

	tab.MouseButton1Click:Connect(function()
		for _,p in pairs(pages) do
			p.Visible = false
		end
		page.Visible = true
	end)
end

-- MAIN PAGE CONTENT
local mainPage = pages["Main"]

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0.6,0,0,50)
toggle.Position = UDim2.new(0.2,0,0.2,0)
toggle.Text = "Anti‑AFK : OFF"
toggle.BackgroundColor3 = Color3.fromRGB(50,50,50)
toggle.TextColor3 = Color3.new(1,1,1)
toggle.TextScaled = true
toggle.Parent = mainPage
Instance.new("UICorner",toggle)

local glow = Instance.new("UIStroke")
glow.Thickness = 2
glow.Parent = toggle

local timerLabel = Instance.new("TextLabel")
timerLabel.Size = UDim2.new(1,0,0,40)
timerLabel.Position = UDim2.new(0,0,0.6,0)
timerLabel.Text = "Timer: 0s"
timerLabel.TextScaled = true
timerLabel.TextColor3 = Color3.new(1,1,1)
timerLabel.BackgroundTransparency = 1
timerLabel.Parent = mainPage

toggle.MouseButton1Click:Connect(function()
	antiAFK = not antiAFK
	if antiAFK then
		toggle.Text = "Anti‑AFK : ON"
	else
		toggle.Text = "Anti‑AFK : OFF"
		timer = 0
	end
end)

task.spawn(function()
	while true do
		task.wait(1)
		if antiAFK then
			timer += 1
			timerLabel.Text = "Timer: "..timer.."s"
		end
	end
end)

task.spawn(function()
	while true do
		task.wait(moveDelay)
		if antiAFK then
			local char = player.Character
			if char and char:FindFirstChild("HumanoidRootPart") then
				local root = char.HumanoidRootPart
				root.CFrame = root.CFrame + Vector3.new(
					math.random(-moveDistance,moveDistance),
					0,
					math.random(-moveDistance,moveDistance)
				)
			end
		end
	end
end)

open.MouseButton1Click:Connect(openAnimation)
close.MouseButton1Click:Connect(function()
	frame.Visible = false
end)

RunService.RenderStepped:Connect(function()
	local hue = tick()%5/5
	local color = Color3.fromHSV(hue,1,1)
	for _,obj in pairs(gui:GetDescendants()) do
		if obj:IsA("UIStroke") then
			obj.Color = color
		end
	end
end)
