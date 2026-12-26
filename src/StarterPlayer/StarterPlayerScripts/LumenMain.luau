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
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local SharedTableRegistry = game:GetService("SharedTableRegistry")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shared = ReplicatedStorage:WaitForChild("Lumen")
local Config = require(shared:WaitForChild("Config"))
local PostFX = require(shared:WaitForChild("PostFX"))
local Frame = require(shared:WaitForChild("Frame"))

local player = Players.LocalPlayer
local template = script.Parent:WaitForChild("LumenWorkers"):WaitForChild("Worker")

local view = Frame.new()

local stateName = Config.RegPref .. tostring(player.UserId)
local state = SharedTable.new({ready = 0})
SharedTableRegistry:SetSharedTable(stateName, state)

local actors = {}
for i = 1, Config.WorkerCount do
	if i == 1 then
		actors[1] = template
	else
		local clone = template:Clone()
		clone.Parent = template.Parent
		actors[i] = clone
	end
end

local timeoutAt = os.clock() + 8

while state.ready < Config.WorkerCount and os.clock() < timeoutAt do
	task.wait(0.05)
end

if state.ready < Config.WorkerCount then
	local message = string.format("Lumen Err: workers did not start (%d/%d). Check Output.", state.ready, Config.WorkerCount)
	warn(message)
	view:showError(message)
	return
end

local strips = {}
for i = 1, Config.WorkerCount do
	strips[i] = {startRow = math.floor((i - 1) * Config.Height / Config.WorkerCount), endRow = math.floor(i * Config.Height / Config.WorkerCount)}
end

local frameBuffer = buffer.create(Config.Width * Config.Height * 4)
local pendingJob = nil
local pendingStart = 0
local frameId = 0
local failed = false

@native
local function getSunDir()
	local sun = Lighting:GetSunDirection()
	if sun.Magnitude > 0.001 then
		sun = sun.Unit
		if sun.Y > 0.06 then
			return sun
		end
	end
	
	return Config.FallbackSunDirection
end

@native
local function dispatch(camera)
	frameId += 1

	local job = SharedTable.new({ -- yo but this is diff coz this is a table and not args of a func so we can do that :thumbsup:
		id = frameId,
		width = Config.Width,
		height = Config.Height,
		camera = camera.CFrame,
		fov = Config.FieldOfViewOverride or camera.FieldOfView,
		sunDir = getSunDir(),
		exposure = Config.Exposure,
		done = 0,
		error = "",
		results = {},
	})

	pendingJob = job
	pendingStart = os.clock()

	for i, actor in ipairs(actors) do
		local strip = strips[i]
		actor:SendMessage("Render", job, i, strip.startRow, strip.endRow)
	end
end

@native
local function finish(job)
	if job.error ~= "" then
		failed = true
		
		local message = "Lumen Err: " .. tostring(job.error)
		warn(message)
		view:showError(message)
		
		return
	end

	for i = 1, Config.WorkerCount do
		local strip = strips[i]
		local data = job.results[i]
		
		if data and #data > 0 then
			buffer.writestring(frameBuffer, strip.startRow * Config.Width * 4, data)
		end
	end

	PostFX.apply(frameBuffer, Config.Width, Config.Height)
	view:present(frameBuffer, (os.clock() - pendingStart) * 1000)
end

local savedCameraMode = player.CameraMode
local active = false

@native
local function setActive(value: boolean)
	active = value
	view:setVisible(value)

	if value then
		UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
		UserInputService.MouseIconEnabled = false
		if Config.LockFirstPerson then
			player.CameraMode = Enum.CameraMode.LockFirstPerson
		end
	else
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		UserInputService.MouseIconEnabled = true
		if Config.LockFirstPerson then
			player.CameraMode = savedCameraMode
		end
	end
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	
	if input.KeyCode == Config.ToggleKey then
		setActive(not active)
	end
end)

setActive(true)

RunService:BindToRenderStep("Lumen", Enum.RenderPriority.Camera.Value + 1, function()
	local camera = Workspace.CurrentCamera
	if not camera then
		return
	end

	if pendingJob and pendingJob.done >= Config.WorkerCount then
		local job = pendingJob
		pendingJob = nil
		finish(job)
	end

	if active and not failed and pendingJob == nil then
		dispatch(camera)
	end
end)