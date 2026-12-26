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

local MathUtil = {}

@native
function MathUtil.clamp01(x: number): number
	if x < 0 then
		return 0
	elseif x > 1 then
		return 1
	end
	
	return x
end

@native
function MathUtil.smoothstep(edge0: number, edge1: number, x: number): number
	local t = MathUtil.clamp01((x - edge0) / (edge1 - edge0))
	return t * t * (3 - 2 * t)
end

@native
function MathUtil.lerp(a: number, b: number, t: number): number
	return a + (b - a) * t
end

return MathUtil