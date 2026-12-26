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

local PostFX = {}

@native
local function blurPass(src: buffer, dst: buffer, width: number, height: number, horizontal: boolean, radius: number)
	local invCount = 1 / (radius * 2 + 1)
	
	for y = 0, height - 1 do
		for x = 0, width - 1 do
			local r, g, b = 0, 0, 0

			for k = -radius, radius do
				local sx, sy
				if horizontal then
					sx = math.clamp(x + k, 0, width - 1)
					sy = y
				else
					sx = x
					sy = math.clamp(y + k, 0, height - 1)
				end

				local i = (sy * width + sx) * 4
				r += buffer.readu8(src, i)
				g += buffer.readu8(src, i + 1)
				b += buffer.readu8(src, i + 2)
			end

			local o = (y * width + x) * 4
			buffer.writeu8(dst, o, math.floor(r * invCount + 0.5))
			buffer.writeu8(dst, o + 1, math.floor(g * invCount + 0.5))
			buffer.writeu8(dst, o + 2, math.floor(b * invCount + 0.5))
			buffer.writeu8(dst, o + 3, 255)
		end
	end
end

@native
function PostFX.apply(frame: buffer, width: number, height: number)
	if not Config.BloomEnabled then
		return
	end
	
	local bw = math.floor(width / 2)
	local bh = math.floor(height / 2)
	local a = buffer.create(bw * bh * 4)
	local b = buffer.create(bw * bh * 4)
	local threshold = Config.BloomThreshold
	
	for y = 0, bh - 1 do
		local sy = math.min(y * 2, height - 1)

		for x = 0, bw - 1 do
			local sx = math.min(x * 2, width - 1)
			local i = (sy * width + sx) * 4
			local r = buffer.readu8(frame, i) / 255
			local g = buffer.readu8(frame, i + 1) / 255
			local bl = buffer.readu8(frame, i + 2) / 255

			local lum = 0.2126 * r + 0.7152 * g + 0.0722 * bl
			local k = 0
			if lum > threshold then
				k = math.min((lum - threshold) / math.max(lum, 0.0001), 1)
			end

			local o = (y * bw + x) * 4
			buffer.writeu8(a, o, math.floor(r * k * 255 + 0.5))
			buffer.writeu8(a, o + 1, math.floor(g * k * 255 + 0.5))
			buffer.writeu8(a, o + 2, math.floor(bl * k * 255 + 0.5))
			buffer.writeu8(a, o + 3, 255)
		end
	end
	
	local radius = Config.BloomRadius
	blurPass(a, b, bw, bh, true, radius)
	blurPass(b, a, bw, bh, false, radius)
	
	local strength = Config.BloomStrength
	
	for y = 0, height - 1 do
		local by = math.min(math.floor(y / 2), bh - 1)

		for x = 0, width - 1 do
			local bx = math.min(math.floor(x / 2), bw - 1)
			local bi = (by * bw + bx) * 4
			local fi = (y * width + x) * 4

			local r = buffer.readu8(frame, fi) + math.floor(buffer.readu8(a, bi) * strength + 0.5)
			local g = buffer.readu8(frame, fi + 1) + math.floor(buffer.readu8(a, bi + 1) * strength + 0.5)
			local bval = buffer.readu8(frame, fi + 2) + math.floor(buffer.readu8(a, bi + 2) * strength + 0.5)

			buffer.writeu8(frame, fi, math.min(r, 255))
			buffer.writeu8(frame, fi + 1, math.min(g, 255))
			buffer.writeu8(frame, fi + 2, math.min(bval, 255))
		end
	end
end

return PostFX