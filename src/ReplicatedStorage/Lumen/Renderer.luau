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

local Surface = require(script.Parent.Surface)

local Renderer = {}

@native
function Renderer.renderTile(job, startRow: number, endRow: number, params: RaycastParams, pixels: buffer)
	local width = job.width
	local height = job.height
	
	local camera = job.camera
	local cameraPos = camera.Position
	
	local tanHalfFov = math.tan(math.rad(job.fov) * 0.5)
	
	local aspect = width / height
	
	local sunDir = job.sunDir
	local exposure = job.exposure
	
	local invWidth = 2 / width
	local invHeight = 2 / height
	
	local offset = 0
	
	for y = startRow, endRow - 1 do
		local ndcY = 1 - (y + 0.5) * invHeight
		local camY = ndcY * tanHalfFov
		
		for x = 0, width - 1 do
			local ndcX = (x + 0.5) * invWidth - 1
			local dir = camera:VectorToWorldSpace(Vector3.new(ndcX * aspect * tanHalfFov, camY, -1)).Unit
			
			local r, g, b = Surface.shade(cameraPos, dir, params, sunDir)
			
			local outR = math.clamp(math.floor((1 - math.exp(-r * exposure)) * 255 + 0.5), 0, 255)
			local outG = math.clamp(math.floor((1 - math.exp(-g * exposure)) * 255 + 0.5), 0, 255)
			local outB = math.clamp(math.floor((1 - math.exp(-b * exposure)) * 255 + 0.5), 0, 255)
			
			local packed = bit32.bor(outR, bit32.lshift(outG, 8), bit32.lshift(outB, 16), 0xFF000000)
			buffer.writeu32(pixels, offset, packed)
			offset += 4
		end
	end
end

return Renderer