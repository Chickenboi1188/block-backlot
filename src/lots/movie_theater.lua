-- An old movie theater. Outside: a lit sign over the street and a ticket booth.
-- Inside: rows of red seats that climb toward the back. The screen hangs on the front wall, so when
-- the camera looks in from the street side, you see the faces of the people watching.
local plum = Color3.fromRGB(110, 48, 72)
local brick = Color3.fromRGB(160, 82, 74)
local gold = Color3.fromRGB(235, 190, 95)
local red = Color3.fromRGB(190, 40, 50)
local cream = Color3.fromRGB(248, 234, 205)
local bulb = Color3.fromRGB(250, 190, 90)
local dark = Color3.fromRGB(48, 34, 46)

local ROWS = 4 -- each row is one step higher than the one in front

local function seat(kit, x, y, z)
	local k = kit:at(x, y, z)
	k:part(Vector3.new(2.5, 0.5, 2.1), Vector3.new(0, 1.25, 0), red)
	k:part(Vector3.new(2.5, 2.7, 0.5), Vector3.new(0, 2.6, 1.2), red)
	k:part(Vector3.new(0.4, 2.1, 2.2), Vector3.new(1.55, 1.05, 0), dark)
end

local function sideDecoration(kit, side)
	for i = 0, 3 do -- wall lamps between tall curtains
		local z = -9 + i * 8
		kit:part(Vector3.new(0.5, 14, 2.6), Vector3.new(side * 23, 8, z), red, { material = Enum.Material.Fabric })
		kit:part(Vector3.new(0.6, 0.6, 3), Vector3.new(side * 23, 15.2, z), gold)
		local lamp = kit:part(Vector3.new(0.7, 1.6, 0.9), Vector3.new(side * 22.9, 9, z + 4), bulb, { glow = true })
		if i % 2 == 0 then
			kit:light(lamp, 16, 0.7)
		end
	end
end

return {
	address = "Main 3",
	light = { time = 18, brightness = 0.3, ambient = Color3.fromRGB(110, 95, 120), inside = Color3.fromRGB(78, 62, 78) },
	inside = { x = { -23, 23 }, z = { -13.5, 19 } },
	spots = {
		ticket_booth = { at = { -4, -17 }, facing = 0 },
		doors = { at = { 12, -16 }, facing = 0 },
		under_the_screen = { at = { 0, -8 }, facing = 180 },
		aisle = { at = { 0, -4 }, facing = 0 },
		front_row = { at = { 5.2, 0, 0 }, facing = 0 },
		second_row = { at = { 8.4, 1, 5 }, facing = 0 },
		third_row = { at = { -5.2, 2, 10 }, facing = 0 },
		back_row = { at = { -11.6, 3, 15 }, facing = 0 },
	},

	build = function(kit)
		kit:part(Vector3.new(48, 1, 33.5), Vector3.new(0, -0.5, 2.8), plum, { material = Enum.Material.Fabric })
		kit:wall(48, 24, Vector3.new(0, 0, 19.5), brick, { material = Enum.Material.Brick })
		kit:part(Vector3.new(46, 20, 0.2), Vector3.new(0, 10, 18.9), plum)
		for _, side in { -1, 1 } do
			kit:part(Vector3.new(1, 24, 33), Vector3.new(side * 24, 12, 3), brick, { material = Enum.Material.Brick })
			kit:part(Vector3.new(0.2, 20, 32), Vector3.new(side * 23.4, 10, 3), plum)
			sideDecoration(kit, side)
		end
		kit:part(Vector3.new(48, 0.6, 34), Vector3.new(0, 20.5, 2.8), dark)
		kit:part(Vector3.new(49.5, 1.2, 35), Vector3.new(0, 24.2, 2.8), gold)
		for row = 0, ROWS - 1 do
			local z = row * 5
			if row > 0 then
				kit:part(Vector3.new(46, row, 5), Vector3.new(0, row / 2, z), dark, { material = Enum.Material.Fabric })
			end
			for i = 1, 6 do
				for _, side in { -1, 1 } do
					seat(kit, side * (2 + i * 3.2), row, z)
				end
			end
			for _, side in { -1, 1 } do -- little lights along the aisle
				kit:part(Vector3.new(0.3, 0.3, 0.3), Vector3.new(side * 2.8, row + 0.2, z - 2.2), bulb, { glow = true })
			end
		end
		-- the projector at the back, and the light it throws on people's faces
		kit:part(Vector3.new(5, 3, 0.4), Vector3.new(0, 14, 18.7), dark)
		kit:part(Vector3.new(1.4, 1.1, 0.5), Vector3.new(0, 14, 18.4), Color3.fromRGB(215, 235, 255), { glow = true })
		local glow = kit:part(Vector3.new(1, 1, 1), Vector3.new(0, 11, -10), Color3.fromRGB(190, 215, 255))
		glow.Transparency = 1
		kit:light(glow, 34, 1.1)
		-- popcorn cart
		local cart = kit:at(-18, 0, -8)
		cart:part(Vector3.new(4, 3, 2.6), Vector3.new(0, 1.9, 0), red)
		local box = cart:part(Vector3.new(3.8, 2.6, 2.4), Vector3.new(0, 4.7, 0), Color3.fromRGB(215, 235, 245))
		box.Transparency = 0.6
		cart:part(Vector3.new(3.5, 1.2, 2.1), Vector3.new(0, 4.1, 0), Color3.fromRGB(255, 232, 160), { material = Enum.Material.Pebble })
		cart:part(Vector3.new(4.4, 0.6, 3), Vector3.new(0, 6.3, 0), gold)
		for _, x in { -1.5, 1.5 } do
			cart:round(0.4, 1.8, Vector3.new(x, 0.9, -1.4), dark, { tilt = { 0, 90, 0 } })
		end
		-- the tall sign on the roof edge
		local tower = kit:part(Vector3.new(4.5, 24, 2), Vector3.new(-20, 24, -15.6), plum)
		kit:text(tower, "S\nT\nA\nR", bulb)
		for _, x in { -2.4, 2.4 } do
			kit:part(Vector3.new(0.3, 24, 0.4), Vector3.new(-20 + x, 24, -16.6), Color3.fromRGB(255, 105, 130), { glow = true })
		end
		for i = 0, 2 do
			kit:part(Vector3.new(6.5 - i * 1.8, 1, 2.4), Vector3.new(-20, 36.5 + i, -15.6), gold)
		end
	end,

	front = function(kit)
		kit:wall(48, 24, Vector3.new(0, 0, -14), brick, { material = Enum.Material.Brick, openings = { { 8, 0, 6, 9 }, { 16, 0, 6, 9 } } })
		-- the screen, on the inside
		kit:part(Vector3.new(32, 0.4, 0.4), Vector3.new(0, 18.4, -13.2), gold)
		kit:part(Vector3.new(30, 11, 0.2), Vector3.new(0, 12.7, -13.3), Color3.fromRGB(215, 230, 250), { glow = true })
		for _, d in { 8, 16 } do
			for _, side in { -1, 1 } do
				kit:part(Vector3.new(2.8, 8.8, 0.3), Vector3.new(d + side * 1.45, 4.4, -14), red)
				local pane = kit:part(Vector3.new(1.8, 5.5, 0.4), Vector3.new(d + side * 1.45, 5.2, -14), Color3.fromRGB(255, 214, 150), { glow = true })
				pane.Transparency = 0.2
				kit:part(Vector3.new(0.2, 2, 0.6), Vector3.new(d + side * 0.3, 4, -14.2), gold)
			end
		end
		-- posters
		for i, p in { { "THE LAST\nROBOT", Color3.fromRGB(60, 120, 160) }, { "MOON\nPIRATES", Color3.fromRGB(95, 70, 140) }, { "MY DOG\nCAN DRIVE", Color3.fromRGB(215, 120, 60) } } do
			local x = i == 3 and 21.7 or -22 + i * 5
			if i < 3 then
				x = -20.5 + (i - 1) * 6
			end
			local wide = i == 3 and 3.4 or 4.6
			kit:part(Vector3.new(wide + 0.5, 7, 0.2), Vector3.new(x, 5, -14.6), gold)
			kit:text(kit:part(Vector3.new(wide, 6.5, 0.2), Vector3.new(x, 5, -14.7), p[2]), p[1], cream)
		end
		-- ticket booth
		local booth = kit:at(-4, 0, -14.6)
		booth:part(Vector3.new(6, 3.4, 3), Vector3.new(0, 1.7, 0), plum)
		booth:part(Vector3.new(6.4, 0.3, 3.4), Vector3.new(0, 3.5, 0), gold)
		booth:part(Vector3.new(5.4, 4, 2.6), Vector3.new(0, 5.6, 0.1), Color3.fromRGB(235, 160, 70), { glow = true })
		booth:part(Vector3.new(6.4, 1.6, 3.2), Vector3.new(0, 8.3, 0), plum)
		kit:text(kit:part(Vector3.new(5, 1.2, 0.2), Vector3.new(-4, 8.3, -16.3), plum), "TICKETS", bulb)
		-- the big lit sign over the street
		kit:part(Vector3.new(42, 0.6, 7), Vector3.new(3, 10.2, -17.4), dark)
		kit:part(Vector3.new(42, 5, 6.6), Vector3.new(3, 13, -17.4), plum)
		local board = kit:part(Vector3.new(38, 3.8, 0.3), Vector3.new(3, 13, -20.8), cream)
		kit:text(board, "NOW SHOWING: MY DOG CAN DRIVE", Color3.fromRGB(60, 40, 55))
		for i = 0, 20 do
			for _, y in { 10.7, 15.3 } do
				kit:part(Vector3.new(0.55, 0.55, 0.55), Vector3.new(-17 + i * 2, y, -20.9), bulb, { glow = true })
			end
		end
		for _, x in { -10, 4, 18 } do
			kit:light(kit:part(Vector3.new(2, 0.2, 2), Vector3.new(x, 9.85, -17.4), bulb, { glow = true }), 18, 1)
		end
		for _, x in { -6, 6, 18 } do -- stripes up the wall
			kit:part(Vector3.new(1.4, 8, 0.6), Vector3.new(x, 20, -14.5), gold)
		end
	end,
}
