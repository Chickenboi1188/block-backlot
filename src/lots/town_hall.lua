-- The town hall: wide steps, white columns and a clock tower you can see from everywhere.
-- People meet, argue and give speeches on the steps. You cannot go inside.
local stone = Color3.fromRGB(238, 230, 214)
local wall = Color3.fromRGB(205, 122, 98)
local roof = Color3.fromRGB(72, 104, 118)
local gold = Color3.fromRGB(232, 188, 92)

return {
	address = "Main 2",
	light = { time = 16.5, brightness = 1.4, ambient = Color3.fromRGB(135, 125, 140) },
	spots = {
		top_of_steps = { at = { 0, 2, -8.5 }, facing = 0 },
		left_column = { at = { 12, 2, -8.5 }, facing = 0 },
		bottom_of_steps = { at = { 0, -17 }, facing = 180 },
		bench = { at = { 19, 0, -16.6 }, facing = 0 },
	},
	build = function(kit)
		kit:part(Vector3.new(44, 18, 24), Vector3.new(0, 9, 6), wall, { material = Enum.Material.Brick })
		kit:part(Vector3.new(46, 1.4, 26), Vector3.new(0, 18.6, 6), stone)
		kit:part(Vector3.new(45, 2, 25), Vector3.new(0, 1, 6), stone)
		for i = 0, 3 do -- steps
			kit:part(Vector3.new(30 - i, 0.5, 9 - i * 1.4), Vector3.new(0, 0.25 + i * 0.5, -10.3 + i * 0.7), stone, { material = Enum.Material.Concrete })
		end
		-- columns and the triangle on top of them
		for _, x in { -12, -4.5, 4.5, 12 } do
			kit:round(13, 1.9, Vector3.new(x, 8.7, -10.2), stone)
			kit:part(Vector3.new(2.6, 0.7, 2.6), Vector3.new(x, 2.4, -10.2), stone)
			kit:part(Vector3.new(2.6, 0.7, 2.6), Vector3.new(x, 15.2, -10.2), stone)
		end
		kit:part(Vector3.new(29, 2.4, 7), Vector3.new(0, 16.7, -8.8), stone)
		kit:text(kit:part(Vector3.new(18, 1.8, 0.2), Vector3.new(0, 16.7, -12.4), stone), "TOWN HALL", Color3.fromRGB(85, 70, 75))
		for _, side in { -1, 1 } do
			kit:part(Vector3.new(7, 5, 14.5), Vector3.new(side * 7.25, 20.4, -8.8), stone, { shape = Enum.PartType.Wedge, tilt = { 0, side * -90, 0 } })
		end
		-- door and windows
		kit:part(Vector3.new(7, 10, 0.4), Vector3.new(0, 7, -6.2), stone)
		kit:part(Vector3.new(5.6, 9, 0.5), Vector3.new(0, 6.5, -6.3), Color3.fromRGB(95, 58, 45), { material = Enum.Material.Wood })
		kit:part(Vector3.new(0.15, 9, 0.6), Vector3.new(0, 6.5, -6.35), Color3.fromRGB(60, 38, 32))
		for _, x in { -0.7, 0.7 } do
			kit:part(Vector3.new(0.25, 1.4, 0.4), Vector3.new(x, 6, -6.7), gold)
		end
		for _, x in { -18, -9, 9, 18 } do
			kit:window(3.6, 8, Vector3.new(x, 6, -6.1), { lit = true })
		end
		for _, side in { -1, 1 } do
			for _, z in { 0, 7, 14 } do
				kit:window(3.6, 8, Vector3.new(side * 22, 6, z), { lit = z ~= 7, turn = 90 })
			end
		end
		-- clock tower
		kit:part(Vector3.new(12, 20, 12), Vector3.new(0, 29, 4), wall, { material = Enum.Material.Brick })
		kit:part(Vector3.new(13.5, 1.2, 13.5), Vector3.new(0, 39.4, 4), stone)
		for side = 0, 3 do
			local k = kit:at(0, 33.5, 4, side * 90)
			k:round(0.4, 8, Vector3.new(0, 0, -6.1), gold, { tilt = { 0, 90, 0 } })
			k:round(0.4, 7, Vector3.new(0, 0, -6.25), Color3.fromRGB(255, 244, 214), { tilt = { 0, 90, 0 }, glow = true })
			k:part(Vector3.new(0.4, 2.9, 0.15), Vector3.new(0, 1.3, -6.55), Color3.fromRGB(50, 42, 50))
			k:part(Vector3.new(2, 0.45, 0.15), Vector3.new(0.9, 0, -6.55), Color3.fromRGB(50, 42, 50))
		end
		for _, x in { -5, 5 } do -- the open part with the bell
			for _, z in { -1, 9 } do
				kit:part(Vector3.new(1.4, 7, 1.4), Vector3.new(x, 43.4, z), stone)
			end
		end
		kit:round(3, 4, Vector3.new(0, 43.2, 4), gold)
		kit:part(Vector3.new(13.5, 1, 13.5), Vector3.new(0, 47.4, 4), stone)
		for i = 0, 4 do -- a stepped roof
			kit:part(Vector3.new(12 - i * 2.5, 2.2, 12 - i * 2.5), Vector3.new(0, 49 + i * 2.2, 4), roof)
		end
		kit:round(6, 0.4, Vector3.new(0, 62, 4), stone)
		kit:part(Vector3.new(4.4, 2.6, 0.2), Vector3.new(2.3, 63.4, 4), Color3.fromRGB(215, 70, 65))
		-- gardens beside the steps
		for _, side in { -1, 1 } do
			kit:part(Vector3.new(8, 1.4, 5), Vector3.new(side * 20, 0.7, -10), Color3.fromRGB(85, 145, 80), { material = Enum.Material.Grass })
			for i = -1, 1 do
				kit:part(Vector3.new(1, 0.8, 1), Vector3.new(side * 20 + i * 2.4, 1.7, -10.8), i == 0 and gold or Color3.fromRGB(235, 125, 145))
			end
			kit:prop("bench", side * 19, -16.5, 0)
		end
	end,
}
