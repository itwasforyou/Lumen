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
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local SharedTableRegistry = game:GetService("SharedTableRegistry")

local actor = script:GetActor()
if not actor then
	return
end

local shared = ReplicatedStorage:WaitForChild("Lumen")
local Config = require(shared:WaitForChild("Config"))
local Renderer = require(shared:WaitForChild("Renderer"))

local player = Players.LocalPlayer
local stateName = Config.RegPref .. tostring(player.UserId)

local state

repeat -- gives me .asm vibes lwk
	state = SharedTableRegistry:GetSharedTable(stateName)
	
	if not state then
		task.wait(0.05)
	end
	
until state

local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.IgnoreWater = true
params.RespectCanCollide = false

local function refreshFilter()
	local ignore = {}

	for _, inst in ipairs(CollectionService:GetTagged(Config.Ignore)) do
		table.insert(ignore, inst)
	end

	local char = player.Character
	if char then
		for _, inst in ipairs(char:GetDescendants()) do
			table.insert(ignore, inst)
		end
	end

	params.FilterDescendantsInstances = ignore
end

refreshFilter()

player.CharacterAdded:Connect(function(character)
	task.wait(0.25)
	if character.Parent then
		refreshFilter()
	end
end)

CollectionService:GetInstanceAddedSignal(Config.Ignore):Connect(refreshFilter)
CollectionService:GetInstanceRemovedSignal(Config.Ignore):Connect(refreshFilter)

local tileBuffer = nil

local function render(job, tileIndex, startRow, endRow)
	local ok, err = pcall(function()
		local rowCount = endRow - startRow
		
		if rowCount <= 0 then
			job.results[tileIndex] = ""
			return
		end

		local byteCount = rowCount * job.width * 4
		if not tileBuffer or buffer.len(tileBuffer) ~= byteCount then
			tileBuffer = buffer.create(byteCount)
		end

		Renderer.renderTile(job, startRow, endRow, params, tileBuffer)
		job.results[tileIndex] = buffer.tostring(tileBuffer)
	end)

	if not ok then
		job.error = tostring(err)
	end

	SharedTable.increment(job, "done", 1)
end

actor:BindToMessageParallel("Render", render)
SharedTable.increment(state, "ready", 1)