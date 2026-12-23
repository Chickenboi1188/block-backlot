-- A family house with a porch. Inside: one big living room with a sofa, a kitchen corner and stairs.
local yellow = Color3.fromRGB(246, 205, 110)
local white = Color3.fromRGB(250, 246, 236)
local roof = Color3.fromRGB(150, 74, 70)
local wood = Color3.fromRGB(158, 108, 70)
local paper = Color3.fromRGB(214, 226, 208)
local sofa = Color3.fromRGB(88, 128, 150)
local planks = { material = Enum.Material.WoodPlanks }
local cloth = { material = Enum.Material.Fabric }

return {
	address = "Main 5",
	ground = Color3.fromRGB(112, 168, 92),
	light = { time = 17.5, brightness = 0.9, ambient = Color3.fromRGB(125, 112, 130), inside = Color3.fromRGB(92, 80, 74) },
	inside = { x = { -16, 16 }, z = { -5.5, 16 } },
	spots = {
		porch = { at = { 0, 0.5, -9 }, facing = 0 },
		garden_path = { at = { 0, -16 }, facing = 0 },
		inside_door = { at = { 0, 0, -3 }, facing = 180 },
		sofa = { at = { -6, 0, 5 }, facing = 0 },
		sofa_other_end = { at = { -10, 0, 5 }, facing = 0 },
		kitchen = { at = { 9, 0, 9.5 }, facing = 0 },
		stairs = { at = { 3.2, 0, 12 }, facing = 0 },
	},

	build = function(kit)
		kit:part(Vector3.new(34, 1, 23), Vector3.new(0, -0.5, 5), wood, planks)
		kit:wall(34, 22, Vector3.new(0, 0, 16.5), yellow, planks)
		kit:part(Vector3.new(32, 10, 0.2), Vector3.new(0, 5, 15.9), paper)
		for _, side in { -1, 1 } do
			kit:wall(22, 22, Vector3.new(side * 16.5, 0, 5), yellow, { turn = 90, material = Enum.Material.WoodPlanks, openings = { { 0, 3.5, 6, 5 } } })
			kit:window(6, 5, Vector3.new(side * 16.5, 3.5, 5), { turn = 90 })
			for _, z in { -2, 12 } do
				kit:part(Vector3.new(0.2, 10, 8), Vector3.new(side * 15.9, 5, z), paper)
			end
			kit:window(4, 4.5, Vector3.new(side * 17, 14, 5), { lit = side == 1, turn = 90 })
		end
		kit:part(Vector3.new(33, 0.6, 22), Vector3.new(0, 10.4, 5), white)
		-- roof: two slopes that meet in the middle
		for _, side in { -1, 1 } do
			kit:part(Vector3.new(37, 10, 13), Vector3.new(0, 27, 5 + side * 6.5), roof, { shape = Enum.PartType.Wedge, tilt = { 0, side == 1 and 180 or 0, 0 } })
		end
		kit:part(Vector3.new(3, 9, 3), Vector3.new(-10, 31, 10), Color3.fromRGB(165, 92, 82), { material = Enum.Material.Brick })
		-- living room
		kit:part(Vector3.new(14, 0.1, 9), Vector3.new(-8, 0.06, 2.5), Color3.fromRGB(196, 92, 84), cloth)
		kit:part(Vector3.new(12, 0.1, 7), Vector3.new(-8, 0.1, 2.5), Color3.fromRGB(240, 220, 185), cloth)
		kit:part(Vector3.new(9, 1.5, 3), Vector3.new(-8, 0.75, 5.2), sofa, cloth)
		kit:part(Vector3.new(9, 2.6, 0.9), Vector3.new(-8, 2.6, 7), sofa, cloth)
		for _, x in { -12.9, -3.1 } do
			kit:part(Vector3.new(0.9, 2.5, 3.4), Vector3.new(x, 1.25, 5.3), sofa, cloth)
		end
		kit:part(Vector3.new(1.5, 1.4, 0.5), Vector3.new(-11.6, 2.2, 6.2), yellow, { material = Enum.Material.Fabric, tilt = { -12, 0, 10 } })
		kit:part(Vector3.new(5, 0.3, 2), Vector3.new(-8, 1.4, 0.4), wood, planks)
		for _, x in { -10, -6 } do
			kit:part(Vector3.new(0.3, 1.3, 1.6), Vector3.new(x, 0.65, 0.4), wood)
		end
		kit:part(Vector3.new(1.4, 0.25, 1), Vector3.new(-9, 1.7, 0.4), Color3.fromRGB(75, 130, 150))
		kit:round(0.6, 0.5, Vector3.new(-6.8, 1.85, 0.3), white)
		-- floor lamp, bookshelf, pictures
		kit:round(5.4, 0.25, Vector3.new(-14.4, 2.7, 7.4), Color3.fromRGB(70, 62, 66))
		kit:light(kit:round(1.5, 2, Vector3.new(-14.4, 6, 7.4), Color3.fromRGB(250, 195, 110), { glow = true }), 22, 0.7)
		kit:part(Vector3.new(8, 8, 1.4), Vector3.new(-10, 4, 15), wood, planks)
		local books = { Color3.fromRGB(200, 80, 75), Color3.fromRGB(85, 135, 165), Color3.fromRGB(240, 195, 95), Color3.fromRGB(110, 160, 110) }
		for shelf = 0, 2 do
			kit:part(Vector3.new(7.4, 2.1, 0.2), Vector3.new(-10, 1.6 + shelf * 2.5, 14.25), Color3.fromRGB(105, 70, 48))
			for i = 0, 8 do
				local tall = 1.3 + (i * 3 + shelf) % 4 * 0.15
				kit:part(Vector3.new(0.6, tall, 0.8), Vector3.new(-13.1 + i * 0.75, 0.6 + shelf * 2.5 + tall / 2, 13.9), books[(i + shelf) % 4 + 1])
			end
		end
		for i, x in { -4, -1.4 } do
			kit:part(Vector3.new(2, 2.4, 0.2), Vector3.new(x, 6.5, 15.7), wood)
			kit:part(Vector3.new(1.6, 2, 0.2), Vector3.new(x, 6.5, 15.6), i == 1 and Color3.fromRGB(150, 195, 215) or Color3.fromRGB(240, 180, 150))
		end
		-- stairs up the back wall
		for i = 0, 9 do
			kit:part(Vector3.new(1.2, 1 + i, 3), Vector3.new(3.4 + i * 1.2, (1 + i) / 2, 14.3), i % 2 == 0 and white or wood)
		end
		-- kitchen corner
		kit:part(Vector3.new(3, 3.2, 9), Vector3.new(14.2, 1.6, 6), white)
		kit:part(Vector3.new(3.2, 0.3, 9.2), Vector3.new(14.1, 3.3, 6), wood, planks)
		kit:part(Vector3.new(3, 7, 3.2), Vector3.new(14.2, 3.5, -0.4), Color3.fromRGB(150, 205, 200))
		kit:part(Vector3.new(0.2, 2, 0.3), Vector3.new(12.6, 4.4, 0.6), Color3.fromRGB(200, 204, 210))
		for _, z in { 4.4, 7.6 } do
			kit:round(0.15, 1.3, Vector3.new(13.6, 3.5, z), Color3.fromRGB(60, 60, 66))
		end
		kit:round(1, 1.2, Vector3.new(13.6, 4.1, 4.4), Color3.fromRGB(205, 85, 75))
		kit:light(kit:part(Vector3.new(4, 0.3, 4), Vector3.new(7, 10, 3), Color3.fromRGB(250, 195, 110), { glow = true }), 24, 0.7)
	end,

	front = function(kit)
		kit:wall(34, 11, Vector3.new(0, 0, -6), yellow, { material = Enum.Material.WoodPlanks, openings = { { -10, 3, 8, 5 }, { 0, 0, 4.4, 8 }, { 10, 3, 8, 5 } } })
		kit:wall(34, 11, Vector3.new(0, 11, -6), yellow, planks)
		for _, x in { -10, 10 } do
			kit:window(8, 5, Vector3.new(x, 3, -6), { lit = true })
			kit:window(5, 5, Vector3.new(x, 13.5, -6.3), { lit = x == -10 })
			for _, side in { -1, 1 } do
				kit:part(Vector3.new(1.4, 5.4, 0.3), Vector3.new(x + side * 3.5, 16, -6.7), Color3.fromRGB(85, 130, 125))
			end
		end
		kit:window(4, 5, Vector3.new(0, 13.5, -6.3))
		kit:part(Vector3.new(4.2, 8, 0.4), Vector3.new(0, 4, -6), Color3.fromRGB(85, 130, 125))
		kit:part(Vector3.new(0.3, 0.3, 0.4), Vector3.new(1.5, 3.8, -6.4), Color3.fromRGB(235, 190, 95))
		-- porch
		kit:part(Vector3.new(34, 0.5, 6), Vector3.new(0, 0.25, -9.5), white, planks)
		kit:part(Vector3.new(36, 0.6, 7.4), Vector3.new(0, 10.8, -9.6), roof, { tilt = { -8, 0, 0 } })
		for _, x in { -16, -5, 5, 16 } do
			kit:part(Vector3.new(0.8, 10, 0.8), Vector3.new(x, 5.4, -12), white)
		end
		for _, side in { -1, 1 } do
			kit:part(Vector3.new(11, 0.3, 0.4), Vector3.new(side * 10.5, 3.2, -12), white)
			for i = 0, 7 do
				kit:part(Vector3.new(0.3, 2.7, 0.2), Vector3.new(side * (6 + i * 1.3), 1.8, -12), white)
			end
			-- white fence by the pavement, with a gap for the path
			for i = 0, 9 do
				kit:part(Vector3.new(0.7, 2.4, 0.2), Vector3.new(side * (4 + i * 2.2), 1.2, -19.4), white)
			end
			kit:part(Vector3.new(21, 0.35, 0.15), Vector3.new(side * 14, 1.6, -19.2), white)
		end
		kit:light(kit:part(Vector3.new(0.8, 1, 0.8), Vector3.new(3, 8.4, -6.8), Color3.fromRGB(250, 195, 110), { glow = true }), 14, 0.8)
		kit:part(Vector3.new(4.4, 0.2, 7), Vector3.new(0, 0, -16), Color3.fromRGB(205, 190, 170), { material = Enum.Material.Cobblestone })
		-- mailbox
		kit:part(Vector3.new(0.3, 3, 0.3), Vector3.new(-5, 1.5, -18.4), wood)
		kit:part(Vector3.new(1, 1, 1.6), Vector3.new(-5, 3.4, -18.4), Color3.fromRGB(80, 135, 195))
	end,
}
