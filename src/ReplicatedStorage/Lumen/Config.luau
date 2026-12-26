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


--[[
	Hi! you wonder what the dev of this did at... 4:30-4:40 a.m?
	Well i accidentally found that keeping your settings at 

	w = 256
	h = 144
	WorkerCount = 16
	~ runs at rougly 13fps or so?
	
	i think those are all settings

	These create a pixelized style (that you get with an PostProcess shader in eg godot or Ue5)
]]

local Config = {}

Config.Width = 256
Config.Height = 144
Config.WorkerCount = 16

Config.FieldOfViewOverride = nil -- Here use a custom FOV or keep it at nil, nil uses the roblox camera fov
Config.LockFirstPerson = true

Config.MaxDistance = 1200
Config.MaxBounces = 3
Config.Shadows = true
Config.ShadowDistance = 400
Config.RayOffset = 0.05

Config.SunStrength = 1.15
Config.SunColor = Color3.fromRGB(255, 238, 214)
Config.AmbientStrength = 0.34
Config.AmbientColor = Color3.fromRGB(96, 122, 175)
Config.FallbackSunDirection = Vector3.new(0.45, 0.72, 0.35).Unit

Config.SkyZenith = Color3.fromRGB(20, 46, 100)
Config.SkyHorizon = Color3.fromRGB(165, 196, 236)
Config.SkyGround = Color3.fromRGB(26, 30, 40)

Config.FogEnabled = true
Config.FogDensity = 0.0012

Config.Exposure = 1.25
Config.EmissiveStrength = 1.7

Config.ReflectionThreshold = 0.08
Config.MaterialReflectance = {
	[Enum.Material.Glass] = 0.5,
	[Enum.Material.ForceField] = 0.35,
	[Enum.Material.Ice] = 0.25,
	[Enum.Material.Metal] = 0.16,
}

Config.BloomEnabled = true
Config.BloomThreshold = 0.68
Config.BloomStrength = 0.9
Config.BloomRadius = 4

Config.Toggle = Enum.KeyCode.F
Config.Ignore = "LumenIgnore"
Config.RegPref = "LumenWorkers_"

return Config