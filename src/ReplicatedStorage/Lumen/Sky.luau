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

local Config = require(script.Parent.Config)
local MathUtil = require(script.Parent.MathUtil)

local Sky = {}

local h_r, h_g, h_b = Config.SkyHorizon.R, Config.SkyHorizon.G, Config.SkyHorizon.B
local z_r, z_g, z_b = Config.SkyZenith.R, Config.SkyZenith.G, Config.SkyZenith.B
local g_r, g_g, g_b = Config.SkyGround.R, Config.SkyGround.G, Config.SkyGround.B
local s_r, s_g, s_b = Config.SunColor.R, Config.SunColor.G, Config.SunColor.B

@native
function Sky.sample(dir: Vector3, sunDir: Vector3): (number, number, number)
	local r, g, b
	local y = dir.Y
	
	if y >= 0 then
		local t = y ^ 0.55
		
		r = MathUtil.lerp(h_r, z_r, t)
		g = MathUtil.lerp(h_g, z_g, t)
		b = MathUtil.lerp(h_b, z_b, t)
	else
		local t = MathUtil.clamp01(-y * 5)
		
		r = MathUtil.lerp(h_r, g_r, t)
		g = MathUtil.lerp(h_g, g_g, t)
		b = MathUtil.lerp(h_b, g_b, t)
	end
	
	local d = math.max(dir:Dot(sunDir), 0)
	local halo = d ^ 24 * 0.22 + d ^ 180 * 0.55
	local disc = MathUtil.smoothstep(0.9980, 0.9994, d) * 3
	local glow = halo + disc
	
	return r + s_r * glow, g + s_g * glow, b + s_b * glow
end

return Sky