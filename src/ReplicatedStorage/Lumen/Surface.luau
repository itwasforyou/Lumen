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

local Workspace = game:GetService("Workspace")
local Config = require(script.Parent.Config)
local Sky = require(script.Parent.Sky)

local Surface = {}

@native
local function readSurface(inst: Instance, mat: Enum.Material)
	local color = Color3.fromRGB(110, 112, 105)
	local reflectance = 0
	
	if inst:IsA("BasePart") then
		color = inst.Color
		reflectance = inst.Reflectance
	end
	
	local matReflectance = Config.MaterialReflectance[mat]
	if matReflectance and matReflectance > reflectance then
		reflectance = matReflectance
	end
	
	return color, reflectance, mat == Enum.Material.Neon
end

@native -- This is ABSOLUIIETLY messy code nor do i care or recommend to do this ; 12/26/2026 -04:03-
local function trace(origin: Vector3, dir: Vector3, params: RaycastParams, sunDir: Vector3, depth: number): (number, number, number)
	local res = Workspace:Raycast(origin, dir * Config.MaxDistance, params)
	if not res then
		return Sky.sample(dir, sunDir)
	end
	
	local hitPos = res.Position
	local normal = res.Normal
	
	if normal:Dot(dir) > 0 then
		normal = -normal
	end
	
	local baseColor, reflectance, emissive = readSurface(res.Instance, res.Material)
	local br, bg, bb = baseColor.R, baseColor.G, baseColor.B
	local r, g, b
	
	if emissive then
		local e = Config.EmissiveStrength
		r, g, b = br * e, bg * e, bb * e
	else
		local nDotL = math.max(normal:Dot(sunDir), 0)
		local lit = 1
		
		if Config.Shadows and nDotL > 0 then
			local shadowOrigin = hitPos + normal * Config.RayOffset
			
			if Workspace:Raycast(shadowOrigin, sunDir * Config.ShadowDistance, params) then
				lit = 0
			end
		end
		
		local ambient = Config.AmbientStrength
		local sun = Config.SunStrength * nDotL * lit
		local ac = Config.AmbientColor
		local sc = Config.SunColor
		
		r = br * (ac.R * ambient + sc.R * sun)
		g = bg * (ac.G * ambient + sc.G * sun)
		b = bb * (ac.B * ambient + sc.B * sun)
	end
	
	if Config.FogEnabled then
		local dist = (hitPos - origin).Magnitude
		local fog = 1 - math.exp(-dist * Config.FogDensity)
		if fog > 0.001 then
			local sr, sg, sb = Sky.sample(dir, sunDir)
			r += (sr - r) * fog
			g += (sg - g) * fog
			b += (sb - b) * fog
		end
	end
	
	if reflectance > Config.ReflectionThreshold and depth < Config.MaxBounces then
		local reflOrigin = hitPos + normal * Config.RayOffset
		local reflDir = dir - normal * (2 * dir:Dot(normal))
		local rr, rg, rb = trace(reflOrigin, reflDir, params, sunDir, depth + 1)
		
		local cosTheta = math.max(-dir:Dot(normal), 0)
		local fresnel = reflectance + (1 - reflectance) * ((1 - cosTheta) ^ 5)
		local weight = math.min(math.max(fresnel, reflectance), 1)
		
		r = r * (1 - weight) + rr * weight
		g = g * (1 - weight) + rg * weight
		b = b * (1 - weight) + rb * weight
	end
	
	return r, g, b
end

@native
function Surface.shade(origin: Vector3, dir: Vector3, params: RaycastParams, sunDir: Vector3): (number, number, number)
	return trace(origin, dir, params, sunDir, 0)
end

--[[
	btw whoever writes their funcs like
	
	local function f(x: number,
					y: number,
					z: number
	):(number, number, number)
		return x + y, y + z, z + x
	end
		
	is lit tweaking like bro 	
]]

return Surface