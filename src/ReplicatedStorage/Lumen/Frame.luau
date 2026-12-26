--[[
    Lumen
    Github: itwasforyou/Lumen
    Author: itwasforyou

    This file is an official component of Lumen.

    If this notice is missing or altered, this file may have
    been modified, redistributed, or detached from its
    original distribution.

    Check out the Repo for the latest, safe, and official Version.
]]

local Players = game:GetService("Players")
local AssetService = game:GetService("AssetService")
local Config = require(script.Parent.Config)

local Frame = {}
Frame.__index = Frame

@native
function Frame.new()
	local player = Players.LocalPlayer
	
	local image = AssetService:CreateEditableImage({Size = Vector2.new(Config.Width, Config.Height)})
	if not image then
		error("EditableImage is not available. Enable 'Allow Mesh / Image APIs' in Experience Settings, then try again.")
	end
	
	local gui = Instance.new("ScreenGui")
	gui.Name = "LumenView"
	gui.IgnoreGuiInset = true
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 100
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local backdrop = Instance.new("Frame")
	backdrop.Name = "Backdrop"
	backdrop.Size = UDim2.fromScale(1, 1)
	backdrop.BackgroundColor3 = Color3.new(0, 0, 0)
	backdrop.BorderSizePixel = 0
	backdrop.Parent = gui

	local view = Instance.new("ImageLabel")
	view.Name = "View"
	view.AnchorPoint = Vector2.new(0.5, 0.5)
	view.Position = UDim2.fromScale(0.5, 0.5)
	view.Size = UDim2.fromScale(1, 1)
	view.BackgroundTransparency = 1
	view.BorderSizePixel = 0
	view.ImageContent = Content.fromObject(image)
	view.ScaleType = Enum.ScaleType.Fit
	view.ResampleMode = Enum.ResamplerMode.Default
	view.Parent = backdrop

	local ratio = Instance.new("UIAspectRatioConstraint")
	ratio.AspectRatio = Config.Width / Config.Height
	ratio.AspectType = Enum.AspectType.FitWithinMaxSize
	ratio.DominantAxis = Enum.DominantAxis.Width
	ratio.Parent = view

	local hud = Instance.new("TextLabel")
	hud.Name = "Hud"
	hud.AnchorPoint = Vector2.new(1, 1)
	hud.Position = UDim2.new(1, -18, 1, -14)
	hud.Size = UDim2.fromOffset(660, 24)
	hud.BackgroundTransparency = 1
	hud.Font = Enum.Font.RobotoMono
	hud.TextSize = 14
	hud.TextColor3 = Color3.fromRGB(235, 240, 250)
	hud.TextStrokeColor3 = Color3.new(0, 0, 0)
	hud.TextStrokeTransparency = 0.45
	hud.TextXAlignment = Enum.TextXAlignment.Right
	hud.TextYAlignment = Enum.TextYAlignment.Bottom
	hud.Text = "Loading Lumen..."
	hud.Parent = backdrop

	gui.Parent = player:WaitForChild("PlayerGui")

	local self = setmetatable({}, Frame)
	self.gui = gui
	self.image = image
	self.hud = hud
	self.imageSize = Vector2.new(Config.Width, Config.Height)
	self.lastPresent = 0
	self.hudElapsed = 0
	self.hudFrames = 0
	return self
end

@native
function Frame:setVisible(visible: boolean)
	self.gui.Enabled = visible
	if visible then
		self.lastPresent = 0
		self.hudElapsed = 0
		self.hudFrames = 0
	end
end

@native
function Frame:present(pixels: buffer, renderMs: number)
	self.image:WritePixelsBuffer(Vector2.zero, self.imageSize, pixels)

	local now = os.clock()
	if self.lastPresent == 0 then
		self.lastPresent = now
		return
	end

	local interval = now - self.lastPresent
	self.lastPresent = now
	
	if interval > 0.5 then
		interval = 0.5
	end

	self.hudElapsed += interval
	self.hudFrames += 1

	if self.hudElapsed >= 0.4 then
		local fps = self.hudFrames / self.hudElapsed
		
		self.hud.Text = string.format("Lumen  %dx%d  -  %d FPS  -  %.1f ms  -  [%s] view", Config.Width, Config.Height, math.floor(fps + 0.5), renderMs, Config.Toggle.Name)
		self.hudElapsed = 0
		self.hudFrames = 0
	end
end

@native
function Frame:showError(message: string)
	self.hud.TextColor3 = Color3.fromRGB(255, 130, 130)
	self.hud.Text = message
end

return Frame