-- A corner diner in the evening. This is the example to copy from when you make your own building.
-- 44 studs wide and 26 deep. The front wall is in `front`, so it can move out of the camera's way.
-- Left: windows with booths. Back: the counter and kitchen. Right: the door and jukebox.

local function floorAndWalls(kit, c)
	kit:part(Vector3.new(44, 1, 26), Vector3.new(0, -0.5, 0), c.cream)
	for i = 0, 10 do
		for j = 0, 6 do
			if (i + j) % 2 == 0 then
				local deep = j == 6 and 2 or 4
				kit:part(Vector3.new(4, 0.06, deep), Vector3.new(-20 + i * 4, 0.01, -13 + j * 4 + deep / 2), c.teal, { material = Enum.Material.Marble })
			end
		end
	end
	-- back wall: tiles below, paint above, with a gap for the kitchen window (x 2 to 12, y 5 to 8.5)
	kit:part(Vector3.new(44, 5, 1), Vector3.new(0, 2.5, 13.5), c.tile, { material = Enum.Material.CeramicTiles })
	kit:part(Vector3.new(24, 9, 1), Vector3.new(-10, 9.5, 13.5), c.cream)
	kit:part(Vector3.new(10, 9, 1), Vector3.new(17, 9.5, 13.5), c.cream)
	kit:part(Vector3.new(10, 5.5, 1), Vector3.new(7, 11.25, 13.5), c.cream)
	-- right wall
	kit:part(Vector3.new(1, 14, 27), Vector3.new(22.5, 7, 0.5), c.cream)
	-- left wall is mostly glass
	kit:part(Vector3.new(1, 3, 27), Vector3.new(-22.5, 1.5, 0.5), c.red)
	kit:part(Vector3.new(1, 3.5, 27), Vector3.new(-22.5, 12.25, 0.5), c.cream)
	for _, z in { -12.5, -4, 4.5, 13 } do
		kit:part(Vector3.new(1.1, 7.6, 1), Vector3.new(-22.5, 6.75, z), c.chrome, { material = Enum.Material.Metal })
	end
	local glass = kit:part(Vector3.new(0.2, 7.5, 25), Vector3.new(-22.5, 6.75, 0.5), c.sky)
	glass.Transparency = 0.8
	-- stripes that run around the room
	for i, y in { 5.15, 5.65 } do
		local color = i == 1 and c.chrome or c.red
		kit:part(Vector3.new(24, 0.35, 0.2), Vector3.new(-10, y, 12.95), color)
		kit:part(Vector3.new(0.2, 0.35, 27), Vector3.new(21.95, y, 0.5), color)
	end
	kit:part(Vector3.new(46, 0.6, 27), Vector3.new(0, 14.3, 0.5), c.cream)
end

local function streetOutside(kit, c)
	kit:part(Vector3.new(60, 1, 120), Vector3.new(-53, -0.8, 0), kit.color(62, 64, 74), { material = Enum.Material.Asphalt })
	kit:part(Vector3.new(7, 1, 120), Vector3.new(-26.6, -0.6, 0), kit.color(150, 148, 150), { material = Enum.Material.Concrete })
	for i = -5, 5 do
		kit:part(Vector3.new(0.5, 0.1, 4), Vector3.new(-45, -0.27, i * 10), kit.color(235, 200, 90))
	end
	local shades = { kit.color(150, 90, 85), kit.color(95, 105, 140), kit.color(170, 135, 100), kit.color(110, 130, 120) }
	for i = 1, 6 do
		local tall = 16 + (i * 7) % 11
		local z = -58 + i * 17
		kit:part(Vector3.new(12, tall, 16), Vector3.new(-66, tall / 2, z), shades[i % 4 + 1], { material = Enum.Material.Brick })
		for floor = 0, math.floor(tall / 6) - 1 do
			for w = -1, 1 do
				local lit = (i + floor + w) % 3 ~= 0
				kit:part(Vector3.new(0.2, 2.8, 2.4), Vector3.new(-59.9, 4 + floor * 5.5, z + w * 5), lit and c.warm or kit.color(60, 70, 95), { glow = lit })
			end
		end
	end
end

local function booth(kit, c, z)
	for _, side in { -1, 1 } do
		kit:part(Vector3.new(6.9, 1.3, 2.2), Vector3.new(-17.8, 0.65, z + side * 3.2), c.chrome, { material = Enum.Material.Metal })
		kit:part(Vector3.new(7, 0.4, 2.3), Vector3.new(-17.8, 1.3, z + side * 3.2), c.red)
		kit:part(Vector3.new(6.95, 3.4, 0.6), Vector3.new(-17.8, 3.2, z + side * 4.4), c.red)
		for i = -1, 1 do -- seams in the seat back
			kit:part(Vector3.new(0.12, 2.8, 0.1), Vector3.new(-17.8 + i * 1.8, 3.2, z + side * 4.07), c.darkRed)
		end
		kit:part(Vector3.new(7.1, 0.25, 0.8), Vector3.new(-17.8, 5, z + side * 4.4), c.chrome, { material = Enum.Material.Metal })
	end
	kit:part(Vector3.new(6.6, 0.3, 3), Vector3.new(-17.9, 2.9, z), c.cream)
	kit:part(Vector3.new(6.7, 0.2, 3.1), Vector3.new(-17.9, 2.88, z), c.chrome, { material = Enum.Material.Metal })
	kit:round(2.8, 0.6, Vector3.new(-17.9, 1.4, z), c.chrome, { material = Enum.Material.Metal })
	-- on the table: ketchup, mustard, napkins
	kit:round(0.8, 0.34, Vector3.new(-20.2, 3.45, z - 0.4), c.red)
	kit:round(0.8, 0.34, Vector3.new(-20.2, 3.45, z + 0.1), kit.color(240, 195, 60))
	kit:part(Vector3.new(0.7, 0.8, 0.5), Vector3.new(-20.2, 3.45, z + 0.8), c.chrome, { material = Enum.Material.Metal })
	kit:part(Vector3.new(0.5, 0.3, 0.3), Vector3.new(-20.2, 3.95, z + 0.8), Color3.new(1, 1, 1))
end

local function hangingLamp(kit, c, x, z)
	kit:round(4, 0.12, Vector3.new(x, 12, z), kit.color(40, 40, 45))
	kit:round(0.5, 1, Vector3.new(x, 10.1, z), c.red)
	kit:round(0.7, 2.2, Vector3.new(x, 9.6, z), c.red)
	local bulb = kit:round(0.2, 1.8, Vector3.new(x, 9.2, z), c.warm, { glow = true })
	kit:light(bulb, 20, 0.4)
end

local function counter(kit, c)
	kit:part(Vector3.new(26, 3.3, 2.6), Vector3.new(3, 1.65, 6), c.teal)
	for i = 0, 12 do -- chrome ribs along the front
		kit:part(Vector3.new(0.25, 2.6, 0.12), Vector3.new(-9 + i * 2, 1.75, 4.65), c.chrome, { material = Enum.Material.Metal })
	end
	kit:part(Vector3.new(27, 0.4, 3.4), Vector3.new(3, 3.5, 5.9), c.cream)
	kit:part(Vector3.new(27.1, 0.2, 3.5), Vector3.new(3, 3.45, 5.9), c.chrome, { material = Enum.Material.Metal })
	for i = 0, 5 do
		local x = -7 + i * 4
		kit:round(0.15, 1.5, Vector3.new(x, 0.1, 2.6), c.chrome, { material = Enum.Material.Metal })
		kit:round(2.1, 0.35, Vector3.new(x, 1.1, 2.6), c.chrome, { material = Enum.Material.Metal })
		kit:round(0.2, 1.9, Vector3.new(x, 2.1, 2.6), c.chrome, { material = Enum.Material.Metal })
		kit:round(0.35, 1.8, Vector3.new(x, 2.35, 2.6), c.red)
	end
	-- cake stand with a glass lid
	kit:round(0.5, 0.4, Vector3.new(-6, 3.95, 6), c.chrome)
	kit:round(0.15, 2.2, Vector3.new(-6, 4.25, 6), c.chrome)
	kit:round(0.7, 1.6, Vector3.new(-6, 4.65, 6), kit.color(120, 72, 48))
	kit:round(0.2, 1.65, Vector3.new(-6, 5.05, 6), kit.color(250, 200, 215))
	local lid = kit:round(1.4, 2, Vector3.new(-6, 5, 6), c.sky)
	lid.Transparency = 0.75
	-- cash register
	kit:part(Vector3.new(2, 1, 1.6), Vector3.new(14, 4.2, 6), c.darkRed)
	kit:part(Vector3.new(1.8, 0.9, 0.4), Vector3.new(14, 5.1, 6.4), c.darkRed)
	local screen = kit:part(Vector3.new(1.4, 0.5, 0.1), Vector3.new(14, 5.2, 6.15), kit.color(30, 45, 35))
	kit:text(screen, "$4.50", kit.color(130, 255, 150))
	for _, x in { -2, 5 } do -- cups on saucers
		kit:round(0.08, 0.9, Vector3.new(x, 3.74, 5.2), Color3.new(1, 1, 1))
		kit:round(0.5, 0.55, Vector3.new(x, 4, 5.2), Color3.new(1, 1, 1))
		kit:round(0.05, 0.45, Vector3.new(x, 4.25, 5.2), kit.color(80, 48, 30))
	end
end

local function kitchen(kit, c)
	-- behind the window
	kit:part(Vector3.new(14, 9, 0.5), Vector3.new(7, 6, 19), kit.color(205, 215, 215), { material = Enum.Material.CeramicTiles })
	kit:part(Vector3.new(10.4, 0.4, 2), Vector3.new(7, 4.95, 13.3), c.chrome, { material = Enum.Material.Metal })
	kit:part(Vector3.new(8, 1.6, 2.6), Vector3.new(7, 9.2, 16.8), c.chrome, { material = Enum.Material.Metal })
	local lamp = kit:part(Vector3.new(5, 0.15, 0.6), Vector3.new(7, 8.3, 16.8), c.warm, { glow = true })
	kit:light(lamp, 14, 0.45)
	for i, x in { 4, 6.3 } do -- plates waiting to go out
		kit:round(0.12, 1.5, Vector3.new(x, 5.22, 13), Color3.new(1, 1, 1))
		kit:round(0.5, 0.95, Vector3.new(x, 5.5, 13), kit.color(205, 145, 75))
		kit:round(0.14, 1.05, Vector3.new(x, 5.5, 13), i == 1 and kit.color(110, 170, 75) or kit.color(200, 60, 45))
	end
	for i = 0, 3 do -- order slips
		kit:part(Vector3.new(0.6, 1, 0.04), Vector3.new(8.4 + i * 0.85, 7.9, 12.95), kit.color(255, 250, 215), { tilt = { 0, 0, i % 2 * 6 - 3 } })
	end
	-- back counter with a coffee machine and stacked cups
	kit:part(Vector3.new(26, 3, 2.4), Vector3.new(3, 1.5, 11.6), c.chrome, { material = Enum.Material.Metal })
	kit:part(Vector3.new(26, 0.3, 2.6), Vector3.new(3, 3.15, 11.6), c.cream)
	kit:part(Vector3.new(2.6, 2.4, 1.6), Vector3.new(-6, 4.5, 11.8), kit.color(45, 47, 54))
	kit:round(1.1, 1, Vector3.new(-6, 3.95, 10.9), kit.color(70, 42, 28))
	kit:part(Vector3.new(0.2, 0.2, 0.1), Vector3.new(-5.1, 5.2, 10.95), c.red, { glow = true })
	for i = 0, 2 do
		for level = 0, 2 do
			kit:round(0.4, 0.6, Vector3.new(-3 + i * 0.8, 3.5 + level * 0.42, 11.6), Color3.new(1, 1, 1))
		end
	end
end

local function wallThings(kit, c)
	-- menu board
	kit:part(Vector3.new(10.6, 4.6, 0.2), Vector3.new(-11, 8.7, 12.95), c.chrome, { material = Enum.Material.Metal })
	local menu = kit:part(Vector3.new(10, 4, 0.2), Vector3.new(-11, 8.7, 12.85), kit.color(38, 42, 50))
	kit:text(menu, "PANCAKES   3.50\nBURGER   4.50\nMILKSHAKE   2.75\nPIE OF THE DAY   2.00", c.cream)
	-- neon sign over the kitchen window
	local sign = kit:part(Vector3.new(9, 2.4, 0.3), Vector3.new(7, 10.9, 12.8), kit.color(38, 30, 48))
	kit:text(sign, "OPEN LATE", kit.color(255, 120, 150))
	for _, y in { -1.25, 1.25 } do
		kit:part(Vector3.new(9.2, 0.14, 0.14), Vector3.new(7, 10.9 + y, 12.6), kit.color(255, 95, 135), { glow = true })
	end
	for _, x in { -4.6, 4.6 } do
		local tube = kit:part(Vector3.new(0.14, 2.6, 0.14), Vector3.new(7 + x, 10.9, 12.6), kit.color(255, 95, 135), { glow = true })
		kit:light(tube, 9, 0.35)
	end
	-- clock
	kit:round(0.2, 2.4, Vector3.new(16.5, 10, 12.9), c.red, { tilt = { 0, 90, 0 } })
	kit:round(0.2, 2, Vector3.new(16.5, 10, 12.82), Color3.new(1, 1, 1), { tilt = { 0, 90, 0 } })
	kit:part(Vector3.new(0.12, 0.8, 0.05), Vector3.new(16.5, 10.35, 12.68), c.darkRed)
	kit:part(Vector3.new(0.55, 0.12, 0.05), Vector3.new(16.75, 10, 12.68), c.darkRed)
	-- jukebox by the right wall
	kit:part(Vector3.new(2, 5, 4), Vector3.new(20.8, 2.5, 5), kit.color(125, 70, 45), { material = Enum.Material.Wood })
	kit:round(2, 4, Vector3.new(20.8, 5, 5), kit.color(125, 70, 45), { tilt = { 0, 0, 0 }, material = Enum.Material.Wood })
	kit:round(0.2, 3.1, Vector3.new(19.75, 5, 5), kit.color(255, 200, 95), { tilt = { 0, 0, 0 }, glow = true })
	for i, color in { kit.color(255, 95, 135), kit.color(110, 215, 255), kit.color(160, 255, 150) } do
		local bar = kit:part(Vector3.new(0.2, 2.6, 0.35), Vector3.new(19.75, 1.9, 3.4 + i * 0.8), color, { glow = true })
		if i == 2 then
			kit:light(bar, 10, 0.5)
		end
	end
	-- the door
	kit:part(Vector3.new(0.3, 9, 5), Vector3.new(21.9, 4.5, -5), c.red)
	local pane = kit:part(Vector3.new(0.2, 4.6, 3.4), Vector3.new(21.75, 6, -5), c.sky)
	pane.Transparency = 0.2
	kit:part(Vector3.new(0.4, 0.3, 3.6), Vector3.new(21.55, 3.2, -5), c.chrome, { material = Enum.Material.Metal })
	kit:part(Vector3.new(4, 0.08, 6), Vector3.new(19.6, 0.06, -5), kit.color(70, 60, 60), { material = Enum.Material.Fabric })
	-- a plant in the corner
	kit:round(1.8, 1.8, Vector3.new(20.2, 0.9, 11), kit.color(200, 110, 75))
	for i = 1, 6 do
		kit:part(Vector3.new(0.5, 3.2, 0.2), Vector3.new(20.2 + math.cos(i) * 0.6, 3, 11 + math.sin(i) * 0.6), kit.color(80, 150, 85), { tilt = { math.sin(i) * 25, i * 60, math.cos(i) * -25 } })
	end
end

-- the wall that faces the street. It disappears while the camera films somebody inside.
local function frontWall(kit, c)
	local openings = { { -15, 3, 11, 7 }, { -2, 3, 11, 7 }, { 11, 0, 7, 9 }, { 18.5, 3, 4, 7 } }
	kit:wall(46, 14, Vector3.new(0, 0, -13.5), c.cream, { openings = openings })
	kit:part(Vector3.new(29.5, 2.7, 0.2), Vector3.new(-8, 1.4, -14.1), c.teal, { material = Enum.Material.CeramicTiles })
	kit:part(Vector3.new(8, 2.7, 0.2), Vector3.new(18.8, 1.4, -14.1), c.teal, { material = Enum.Material.CeramicTiles })
	for _, o in openings do
		if o[2] > 0 then
			kit:window(o[3], o[4], Vector3.new(o[1], o[2], -13.5), { frame = c.chrome, bars = false })
		end
	end
	for _, x in { 9.3, 12.7 } do -- double doors
		kit:part(Vector3.new(3.3, 9, 0.3), Vector3.new(x, 4.5, -13.5), c.red)
		local pane = kit:part(Vector3.new(2.2, 5, 0.4), Vector3.new(x, 5.8, -13.5), c.sky)
		pane.Transparency = 0.3
		kit:part(Vector3.new(0.2, 1.6, 0.5), Vector3.new(x + (x < 11 and 1.3 or -1.3), 3.6, -13.8), c.chrome, { material = Enum.Material.Metal })
	end
	for i = 0, 22 do -- striped awning
		kit:part(Vector3.new(2, 0.25, 4), Vector3.new(-22 + i * 2, 11, -15.7), i % 2 == 0 and c.red or c.cream, { tilt = { -22, 0, 0 } })
		kit:part(Vector3.new(2, 0.9, 0.2), Vector3.new(-22 + i * 2, 9.9, -17.5), i % 2 == 0 and c.red or c.cream)
	end
	kit:part(Vector3.new(6, 0.08, 3), Vector3.new(11, 0.06, -15.5), kit.color(70, 60, 60), { material = Enum.Material.Fabric })
	for _, x in { -21, -8.5, 5 } do -- flower boxes on the pavement
		kit:part(Vector3.new(3, 1.4, 1.4), Vector3.new(x, 0.7, -15.2), c.darkRed, { material = Enum.Material.Wood })
		for i = -1, 1 do
			kit:part(Vector3.new(0.9, 1, 0.9), Vector3.new(x + i * 0.9, 1.8, -15.2), i == 0 and kit.color(240, 130, 150) or kit.color(85, 155, 85), { tilt = { 0, i * 30, 0 } })
		end
	end
end

local function roof(kit, c)
	kit:part(Vector3.new(46.6, 1, 29), Vector3.new(0, 15, 0), c.red)
	kit:part(Vector3.new(46.8, 0.35, 29.2), Vector3.new(0, 14.9, 0), c.chrome, { material = Enum.Material.Metal })
	-- the big sign people see from across town
	for _, x in { -8, 8 } do
		kit:part(Vector3.new(0.6, 3, 0.6), Vector3.new(x, 16.8, -9), c.chrome, { material = Enum.Material.Metal })
	end
	local sign = kit:part(Vector3.new(24, 6.5, 1), Vector3.new(0, 21, -9), c.teal)
	kit:text(sign, "DINER", kit.color(255, 245, 215))
	for _, y in { -3.4, 3.4 } do
		kit:part(Vector3.new(24.6, 0.35, 0.5), Vector3.new(0, 21 + y, -9.5), kit.color(255, 95, 135), { glow = true })
	end
	for _, x in { -12.2, 12.2 } do
		kit:part(Vector3.new(0.35, 7, 0.5), Vector3.new(x, 21, -9.5), kit.color(255, 95, 135), { glow = true })
	end
	for i = 0, 1 do
		kit:part(Vector3.new(5, 2.6, 4), Vector3.new(-14 + i * 9, 16.8, 7), kit.color(150, 155, 162), { material = Enum.Material.Metal })
		kit:round(0.3, 2.6, Vector3.new(-14 + i * 9, 18.2, 7), kit.color(80, 84, 92))
	end
	-- outside of the kitchen
	kit:wall(20, 14, Vector3.new(7, 0, 19.5), c.cream)
	for _, x in { -3, 17 } do
		kit:part(Vector3.new(1, 14, 6), Vector3.new(x, 7, 17), c.cream)
	end
	kit:part(Vector3.new(21, 0.8, 7), Vector3.new(7, 14.4, 17), c.red)
end

local colors = {
	red = Color3.fromRGB(205, 55, 60),
	darkRed = Color3.fromRGB(140, 35, 45),
	teal = Color3.fromRGB(85, 165, 165),
	cream = Color3.fromRGB(245, 232, 208),
	tile = Color3.fromRGB(225, 240, 235),
	chrome = Color3.fromRGB(195, 200, 208),
	warm = Color3.fromRGB(255, 215, 150),
	sky = Color3.fromRGB(170, 200, 230),
}

return {
	address = "Main 4",
	light = { time = 18, brightness = 0.15, ambient = Color3.fromRGB(95, 85, 115), inside = Color3.fromRGB(85, 75, 78) },

	-- places people can stand or sit, so a scene can say at = "booth_1"
	spots = {
		door = { at = { 18.5, -5 }, facing = 90 },
		behind_counter = { at = { 1, 8.9 }, facing = 0 },
		at_counter = { at = { -1, 0.6 }, facing = 180 },
		stool = { at = { 5, 1, 2.7 }, facing = 0 },
		front_door = { at = { 11, -16 }, facing = 0 },
		booth_1 = { at = { -17, -6.4 }, facing = 180 },
		booth_1_across = { at = { -17, -0.4 }, facing = 0 },
		booth_2 = { at = { -17, 3.6 }, facing = 180 },
	},

	-- the room, so the player knows when somebody is inside
	inside = { x = { -22, 22 }, z = { -13, 14 } },

	-- only built when the diner is used without the town around it
	alone = function(kit)
		streetOutside(kit, colors)
	end,

	front = function(kit)
		frontWall(kit, colors)
	end,

	build = function(kit)
		floorAndWalls(kit, colors)
		roof(kit, colors)
		booth(kit, colors, -3.4)
		booth(kit, colors, 6.8)
		counter(kit, colors)
		kitchen(kit, colors)
		wallThings(kit, colors)
		for _, x in { -2.4, 11.6 } do
			hangingLamp(kit, colors, x, 5.9)
		end
		hangingLamp(kit, colors, -17.8, -3.4)
		hangingLamp(kit, colors, -17.8, 6.8)
	end,
}
