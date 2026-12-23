-- A small square with a fountain, benches and strings of lights. Everybody in town passes through here.
local stone = Color3.fromRGB(222, 212, 196)
local water = Color3.fromRGB(95, 175, 205)
local bulb = Color3.fromRGB(250, 185, 85)
local PETALS = { Color3.fromRGB(240, 120, 140), Color3.fromRGB(250, 200, 90), Color3.fromRGB(245, 240, 235) }

return {
	address = "Main 10",
	ground = Color3.fromRGB(112, 168, 92),
	light = { time = 17.5, brightness = 1.2, ambient = Color3.fromRGB(135, 120, 145) },
	spots = {
		fountain = { at = { 0, -10.5 }, facing = 0 },
		left_bench = { at = { 17, 0, 3 }, facing = 90 },
		right_bench = { at = { -17, 0, 3 }, facing = -90 },
		behind_fountain = { at = { 0, 13 }, facing = 0 },
	},
	build = function(kit)
		-- paving: a round middle with four paths
		kit:round(0.2, 33, Vector3.new(0, -0.09, 0), Color3.fromRGB(205, 178, 150), { material = Enum.Material.Cobblestone })
		for _, side in { -1, 1 } do
			kit:part(Vector3.new(8, 0.2, 8), Vector3.new(0, -0.1, side * 16), Color3.fromRGB(205, 178, 150), { material = Enum.Material.Cobblestone })
			kit:part(Vector3.new(12, 0.2, 8), Vector3.new(side * 20, -0.1, 0), Color3.fromRGB(205, 178, 150), { material = Enum.Material.Cobblestone })
		end
		-- the fountain
		kit:round(1.6, 15, Vector3.new(0, 0.8, 0), stone)
		kit:round(0.3, 13.4, Vector3.new(0, 1.55, 0), water, { material = Enum.Material.Glass })
		kit:round(5, 2.4, Vector3.new(0, 3.5, 0), stone)
		kit:round(0.8, 7.5, Vector3.new(0, 5, 0), stone)
		kit:round(0.2, 6.7, Vector3.new(0, 5.4, 0), water, { material = Enum.Material.Glass })
		kit:round(3, 1.4, Vector3.new(0, 6.8, 0), stone)
		kit:round(0.6, 3.8, Vector3.new(0, 8.3, 0), stone)
		for i = 1, 8 do -- falling water
			local a = math.rad(i * 45)
			local fall = kit:part(Vector3.new(0.7, 3.6, 0.2), Vector3.new(math.cos(a) * 3.8, 3.4, math.sin(a) * 3.8), Color3.fromRGB(190, 228, 242), { tilt = { 0, 90 - i * 45, 0 } })
			fall.Transparency = 0.35
			local jet = kit:part(Vector3.new(0.4, 2.6, 0.4), Vector3.new(math.cos(a) * 1, 9.3, math.sin(a) * 1), Color3.fromRGB(210, 238, 248), { tilt = { math.sin(a) * 25, 0, math.cos(a) * -25 } })
			jet.Transparency = 0.35
		end
		kit:light(kit:part(Vector3.new(1, 0.3, 1), Vector3.new(0, 1.8, -5), Color3.fromRGB(170, 225, 245), { glow = true }), 16, 0.8)
		-- posts with strings of lights between them
		local posts = { { -20, -14 }, { 20, -14 }, { 20, 14 }, { -20, 14 } }
		for i, p in posts do
			kit:round(13, 0.5, Vector3.new(p[1], 6.5, p[2]), Color3.fromRGB(70, 62, 66))
			local q = posts[i % 4 + 1]
			for n = 1, 9 do
				local u = n / 10
				local sag = 12.6 - math.sin(u * math.pi) * 2.2
				kit:part(Vector3.new(0.5, 0.6, 0.5), Vector3.new(p[1] + (q[1] - p[1]) * u, sag, p[2] + (q[2] - p[2]) * u), bulb, { glow = true })
			end
			kit:light(kit:part(Vector3.new(0.9, 0.9, 0.9), Vector3.new(p[1], 13.2, p[2]), bulb, { glow = true }), 20, 0.8)
		end
		for _, side in { -1, 1 } do
			kit:prop("bench", side * 17, 3, side * 90)
			kit:prop("tree", side * 21, 9, 20, { size = 1.1 })
			kit:prop("tree", side * 14, 16.5, 50, { size = 0.9, leaves = Color3.fromRGB(225, 140, 150) })
			for _, z in { -10, 9 } do -- flower beds
				kit:part(Vector3.new(6, 0.8, 4), Vector3.new(side * 14, 0.3, z), Color3.fromRGB(110, 78, 60), { material = Enum.Material.Ground })
				for i = 0, 7 do
					kit:part(Vector3.new(0.7, 0.9, 0.7), Vector3.new(side * 14 - 2.2 + i % 4 * 1.5, 1.1, z - 0.9 + math.floor(i / 4) * 1.8), PETALS[i % 3 + 1], { tilt = { 0, i * 30, 0 } })
				end
			end
		end
	end,
}
