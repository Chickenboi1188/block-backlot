-- The Mushroom Inn: where people sleep who missed the last lift up. One part of Lantern Deep, in a
-- file of its own. It works just like a building in town: a front that hides, a room and named spots.
local rgb = Color3.fromRGB
local plaster, beam, red, cream = rgb(232, 208, 176), rgb(110, 74, 54), rgb(206, 74, 78), rgb(250, 238, 220)
local planks = { material = Enum.Material.WoodPlanks }

return {
	place = "south_shore",
	light = { time = 15, brightness = 0.4, ambient = rgb(120, 104, 140), inside = rgb(104, 82, 92) },
	inside = { x = { -20, 20 }, z = { -11, 17 } },
	spots = {
		front_door = { at = { 0, -16 }, facing = 0 },
		front_desk = { at = { -10, 6 }, facing = 0 },
		guest = { at = { -5, -1 }, facing = 145 },
		by_the_fire = { at = { 11, 5 }, facing = 0 },
	},

	front = function(kit)
		kit:wall(42, 16, Vector3.new(0, 0, -12), plaster, { openings = { { -12, 4, 9, 7 }, { 0, 0, 6, 9 }, { 12, 4, 9, 7 } } })
		kit:window(9, 7, Vector3.new(-12, 4, -12), { lit = true })
		kit:window(9, 7, Vector3.new(12, 4, -12), { lit = true })
		for _, x in { -20.5, -4, 4, 20.5 } do
			kit:part(Vector3.new(1.4, 16, 1.6), Vector3.new(x, 8, -12.2), beam)
		end
		local board = kit:part(Vector3.new(24, 5, 0.8), Vector3.new(0, 13, -13.4), beam)
		kit:text(board, "MUSHROOM INN", rgb(255, 214, 130))
		for _, x in { -4.6, 4.6 } do
			kit:light(kit:part(Vector3.new(1.6, 2.2, 1.6), Vector3.new(x, 8.6, -13.8), rgb(255, 170, 70), { glow = true }), 26, 1.4)
		end
	end,

	build = function(kit)
		kit:part(Vector3.new(42, 1, 30), Vector3.new(0, -0.4, 3), rgb(150, 104, 76), planks)
		kit:wall(42, 16, Vector3.new(0, 0, 17.5), plaster)
		for _, side in { -1, 1 } do
			kit:wall(29, 16, Vector3.new(side * 20.5, 0, 3), plaster, { turn = 90 })
		end
		kit:part(Vector3.new(42, 1, 30), Vector3.new(0, 16.4, 3), beam, planks)
		-- the roof is a giant mushroom cap with white dots
		for i, r in { { 6, 62 }, { 6, 54 }, { 6, 42 }, { 5, 26 } } do
			kit:round(r[1], r[2], Vector3.new(0, 14 + i * 5.4, 3), red)
		end
		for i = 0, 9 do
			local a = math.rad(i * 36)
			local far, y = i % 2 == 0 and 27 or 20.6, i % 2 == 0 and 24.8 or 30.2
			kit:round(1, 6, Vector3.new(math.cos(a) * far, y + 3, 3 + math.sin(a) * far), cream)
		end
		-- the front desk, with keys behind it
		kit:part(Vector3.new(14, 2.6, 3), Vector3.new(-9, 1.3, 2.6), rgb(134, 88, 62), planks)
		kit:part(Vector3.new(15, 0.6, 4), Vector3.new(-9, 2.9, 2.6), beam)
		kit:round(0.8, 1.4, Vector3.new(-13, 3.6, 2.4), rgb(240, 196, 90))
		kit:part(Vector3.new(12, 6, 0.6), Vector3.new(-9, 8, 16.7), beam)
		for x = 0, 4 do
			for y = 0, 1 do
				kit:part(Vector3.new(0.5, 1.4, 0.3), Vector3.new(-13.4 + x * 2.2, 6.6 + y * 2.6, 16.3), rgb(240, 196, 90))
			end
		end
		-- a fireplace and two chairs
		kit:part(Vector3.new(12, 16, 3), Vector3.new(11, 8, 16), rgb(120, 112, 130), { material = Enum.Material.Cobblestone })
		kit:part(Vector3.new(6, 5, 0.6), Vector3.new(11, 2.7, 14.4), rgb(40, 32, 40))
		kit:light(kit:part(Vector3.new(4, 2.4, 0.8), Vector3.new(11, 1.8, 14.2), rgb(255, 130, 50), { glow = true }), 26, 1)
		kit:part(Vector3.new(16, 0.2, 12), Vector3.new(11, 0.2, 6), rgb(150, 60, 80), { material = Enum.Material.Fabric })
		kit:prop("chair", 6, 9, -50)
		kit:prop("chair", 16, 9, 50)
		for _, x in { -10, 10 } do
			kit:light(kit:part(Vector3.new(2, 2.4, 2), Vector3.new(x, 13, 3), rgb(255, 190, 100), { glow = true }), 28, 0.45)
		end
	end,
}
