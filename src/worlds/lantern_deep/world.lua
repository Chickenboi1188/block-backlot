-- Lantern Deep: a whole town at the bottom of a hole. Up top there are only a few farms and a lift.
-- 420 studs down is a cave as wide as a small city, with a lake, a giant tree that grows toward the
-- light, houses on every ledge and bridges between the pillars.
--
-- This file makes the cave and lists the places where anybody can build. See mushroom_inn.lua.
local rgb = Color3.fromRGB
local FLOOR = -420 -- the bottom of the cave
local HOLE, WIDE = 125, 540 -- from the middle to the edge of the hole, and to the wall of the cave

local ROCK = { rgb(92, 84, 112), rgb(82, 76, 104), rgb(102, 92, 118) }
local GRASS, PATH = rgb(140, 200, 108), rgb(128, 112, 124)
local WALLS = { rgb(214, 160, 120), rgb(190, 120, 104), rgb(150, 160, 190), rgb(226, 206, 172), rgb(150, 124, 164), rgb(120, 158, 150) }
local CAPS = { rgb(206, 74, 78), rgb(232, 140, 70), rgb(120, 84, 160), rgb(70, 130, 150), rgb(196, 90, 130) }
local WINDOW, LANTERN = rgb(240, 160, 76), rgb(255, 170, 70)
local GLOWS = { rgb(70, 210, 220), rgb(170, 110, 240), rgb(90, 230, 170) }
local WOOD = rgb(130, 90, 62)

return {
	light = { time = 15, brightness = 2.4, ambient = rgb(150, 150, 165), haze = 0.25, haze_color = rgb(200, 215, 235), far_color = rgb(150, 170, 200), mist = 1, glow = 0.35 },
	-- the light when the camera is lower than `below`
	under = { below = -45, time = 15, brightness = 0.5, ambient = rgb(120, 104, 158), inside = rgb(104, 90, 140), haze = 0.3, haze_color = rgb(110, 90, 170), far_color = rgb(60, 46, 100), glow = 0.6 },

	-- Free places. A part of this world claims one with `place = "north_shore"`. 0, 0, 0 is the middle
	-- of the hole at ground level, and `turn` decides which way the front looks.
	places = {
		north_shore = { at = { 0, -420, 215 }, turn = 0, size = { 70, 50 } },
		south_shore = { at = { 0, -420, -215 }, turn = 180, size = { 70, 50 } },
		east_shore = { at = { 215, -420, 0 }, turn = 90, size = { 70, 50 } },
		west_shore = { at = { -215, -420, 0 }, turn = -90, size = { 70, 50 } },
		north_ledge = { at = { 150, -386, 345 }, turn = 23, size = { 60, 40 } },
		east_ledge = { at = { 345, -386, -150 }, turn = 113, size = { 60, 40 } },
		south_ledge = { at = { -150, -386, -345 }, turn = 203, size = { 60, 40 } },
		west_ledge = { at = { -345, -386, 150 }, turn = -67, size = { 60, 40 } },
		hilltop = { at = { 230, 0, 150 }, turn = 57, size = { 90, 70 } },
		old_road = { at = { -240, 0, -120 }, turn = -117, size = { 90, 70 } },
	},

	spots = {
		edge_of_the_hole = { at = { 0, 0, 136 }, facing = 180 },
		under_the_tree = { at = { 0, -416, -46 }, facing = 0 },
		lake_side = { at = { 60, -420, -164 }, facing = 0 },
	},

	build = function(kit)
		local dice = Random.new(5)
		local lanterns, boats = {}, {}
		local function pick(list)
			return list[dice:NextInteger(1, #list)]
		end
		-- a kit at a place on a circle: its front looks at the middle
		local function ring(degrees, far, y)
			local a = math.rad(degrees)
			local x, z = math.cos(a) * far, math.sin(a) * far
			return kit:at(x, y, z, math.deg(math.atan2(x, z))), x, z
		end
		local keep = {} -- nothing of ours goes where somebody else can build
		for _, p in { { 0, 215 }, { 0, -215 }, { 215, 0 }, { -215, 0 }, { 150, 345 }, { 345, -150 }, { -150, -345 }, { -345, 150 }, { 230, 150 }, { -240, -120 } } do
			table.insert(keep, Vector3.new(p[1], 0, p[2]))
		end
		local function open(x, z, room)
			for _, p in keep do
				if (p - Vector3.new(x, 0, z)).Magnitude < room then
					return false
				end
			end
			return true
		end

		-- the ground up top, in rings around the hole
		for _, r in { { HOLE, 260 }, { 250, 520 }, { 500, 1100 }, { 1050, 2400 } } do
			for i = 1, 24 do
				local k = ring(i * 15, (r[1] + r[2]) / 2, 0)
				k:part(Vector3.new(r[2] * 0.27, 6, r[2] - r[1]), Vector3.new(0, -3.4 + i % 2 * 0.12, 0), GRASS, { material = Enum.Material.Grass })
			end
		end
		-- the roof of the cave under it, rough and at different heights
		for _, r in { { HOLE - 4, 270, 62 }, { 255, 420, 78 }, { 400, WIDE + 30, 110 } } do
			for i = 1, 24 do
				local deep = r[3] + dice:NextNumber(-12, 14)
				ring(i * 15 + 4, (r[1] + r[2]) / 2, 0):part(Vector3.new(r[2] * 0.28, deep, r[2] - r[1]), Vector3.new(0, -6 - deep / 2, 0), pick(ROCK), { material = Enum.Material.Slate })
			end
		end
		-- the walls, the floor and the ledges
		for i = 1, 36 do
			local k = ring(i * 10, WIDE + 20, 0)
			k:part(Vector3.new(104, 400, 60), Vector3.new(0, -225, dice:NextNumber(-10, 10)), pick(ROCK), { material = Enum.Material.Slate, tilt = { dice:NextNumber(-3, 3), 0, 0 } })
			for step = 1, 4 do
				local inner = 305 + step * 45
				local top = FLOOR + step * 34 - 0.6 + i % 2 * 0.15
				local ledge = ring(i * 10, (inner + WIDE) / 2, 0)
				ledge:part(Vector3.new(98, 34, WIDE - inner + dice:NextNumber(0, 8)), Vector3.new(0, top - 17, 0), pick(ROCK), { material = Enum.Material.Slate })
			end
		end
		kit:round(20, WIDE * 2.1, Vector3.new(0, FLOOR - 10.7, 0), rgb(96, 88, 112), { material = Enum.Material.Slate })
		kit:round(1, 640, Vector3.new(0, FLOOR - 0.8, 0), PATH, { material = Enum.Material.Cobblestone })
		kit:round(1.4, 330, Vector3.new(0, FLOOR - 0.7, 0), rgb(150, 132, 138), { material = Enum.Material.Concrete })
		local lake = kit:round(1, 310, Vector3.new(0, FLOOR + 0.2, 0), rgb(44, 120, 150), { material = Enum.Material.Glass })
		kit:light(lake, 60, 1, rgb(70, 180, 210))

		-- houses: some with a pointed roof, some that look like mushrooms
		local function house(k, size, lit)
			local w, h = dice:NextNumber(15, 21) * size, dice:NextNumber(11, 20) * size
			local wall, cap = pick(WALLS), pick(CAPS)
			if dice:NextNumber() < 0.45 then
				k:round(h, w, Vector3.new(0, h / 2, 0), wall)
				k:round(4 * size, w * 1.7, Vector3.new(0, h + 1, 0), cap)
				k:round(4 * size, w * 1.25, Vector3.new(0, h + 4.4 * size, 0), cap)
				k:round(3 * size, w * 0.7, Vector3.new(0, h + 7.6 * size, 0), cap)
			else
				k:part(Vector3.new(w, h, w * 0.85), Vector3.new(0, h / 2, 0), wall)
				for _, side in { -1, 1 } do
					k:part(Vector3.new(w + 2, 8 * size, w * 0.43 + 1), Vector3.new(0, h + 4 * size, side * (w * 0.215 + 0.5)), cap, { shape = Enum.PartType.Wedge, tilt = { 0, side == 1 and 180 or 0, 0 } })
				end
			end
			for y = 5 * size, h - 3, 8 * size do
				for _, side in { -1, 1 } do
					k:part(Vector3.new(3.2 * size, 4 * size, 1), Vector3.new(side * w * 0.24, y, -w * 0.43), lit and WINDOW or rgb(255, 220, 160), { glow = lit }).CastShadow = false
				end
			end
			k:part(Vector3.new(3 * size, 6 * size, 1), Vector3.new(0, 3 * size, -w * 0.46), WOOD)
		end
		local function lamp(k, x, z)
			k:part(Vector3.new(0.6, 10, 0.6), Vector3.new(x, 5, z), rgb(60, 50, 66))
			return k:part(Vector3.new(2, 2.4, 2), Vector3.new(x, 10.6, z), LANTERN, { glow = true })
		end

		-- the streets on the bottom, then one street on every ledge
		for _, r in { { 262, 22 }, { 306, 26 } } do
			for i = 1, r[2] do
				local a = i / r[2] * 360 + r[1]
				local k, x, z = ring(a, r[1], FLOOR)
				if open(x, z, 58) then
					house(k, dice:NextNumber(0.95, 1.4), true)
				end
			end
		end
		for step = 1, 4 do
			local far = 305 + step * 45 + 21
			local many = math.floor(far * 2 * math.pi / 32)
			for i = 1, many do
				local k, x, z = ring(i / many * 360, far, FLOOR + step * 34 - 0.5)
				if step > 1 or open(x, z, 50) then
					house(k, dice:NextNumber(0.85, 1.25), true)
				end
			end
		end
		for i = 1, 24 do
			local k = ring(i * 15 + 7, 170, FLOOR)
			local l = lamp(k, 0, 0)
			if i % 2 == 0 then
				k:light(l, 50, 1.6)
			end
		end

		-- eight pillars with rooms cut into them, and bridges from one to the next
		for i = 1, 8 do
			local a = i * 45 - 22.5
			local k = ring(a, 235, FLOOR)
			k:round(110, 56, Vector3.new(0, 55, 0), ROCK[1], { material = Enum.Material.Slate })
			k:round(170, 42, Vector3.new(0, 175, 0), ROCK[2], { material = Enum.Material.Slate })
			k:round(120, 66, Vector3.new(0, 310, 0), ROCK[3], { material = Enum.Material.Slate })
			for level = 1, 3 do
				local y = 70 + level * 45
				k:round(2, 60, Vector3.new(0, y, 0), WOOD, { material = Enum.Material.WoodPlanks })
				for w = 0, 7 do
					local side = k:at(0, y, 0, w * 45)
					side:part(Vector3.new(5, 8, 2), Vector3.new(0, 7, -20.6), WINDOW, { glow = true }).CastShadow = false
					side:part(Vector3.new(23.4, 0.7, 0.7), Vector3.new(0, 4.4, -28), WOOD)
				end
			end
			k:light(k:part(Vector3.new(3, 4, 3), Vector3.new(0, 125, -30), LANTERN, { glow = true }), 60, 1.4)
			-- the bridge
			local _, x1, z1 = ring(a, 235, 0)
			local _, x2, z2 = ring(a + 45, 235, 0)
			local from, to = Vector3.new(x1, FLOOR + 160, z1), Vector3.new(x2, FLOOR + 160, z2)
			local way = (to - from).Unit
			from, to = from + way * 29, to - way * 29
			local turn = math.deg(math.atan2(-way.X, -way.Z))
			for n = 0, 15 do
				local u = n / 15
				local p = from:Lerp(to, u) - Vector3.new(0, math.sin(u * math.pi) * 16, 0)
				local b = kit:at(p.X, p.Y, p.Z, turn)
				b:part(Vector3.new(9, 0.8, 8), Vector3.zero, WOOD, { material = Enum.Material.WoodPlanks })
				for _, side in { -1, 1 } do
					b:part(Vector3.new(0.4, 4, 0.4), Vector3.new(side * 4.3, 2, 0), WOOD)
					b:part(Vector3.new(0.4, 0.4, 9.6), Vector3.new(side * 4.3, 4, 0), rgb(200, 170, 130))
				end
				if n % 3 == 1 then
					b:part(Vector3.new(1.6, 2, 1.6), Vector3.new(0, -2.4, 0), LANTERN, { glow = true })
				end
			end
		end

		-- stone spikes on the roof, some with a house hanging under them
		for i = 1, 70 do
			local far = dice:NextNumber(170, 500)
			local k = ring(dice:NextNumber(0, 360), far, 0)
			local long, wide = dice:NextNumber(30, 95), dice:NextNumber(14, 34)
			local top = -80
			for n = 0, 2 do
				k:round(long / 3 + 2, wide * (1 - n * 0.3), Vector3.new(0, top - long * (n + 0.5) / 3, 0), pick(ROCK), { material = Enum.Material.Slate })
			end
			if i % 4 == 0 then
				local h = k:at(0, top - long - 16, 0)
				h:round(18, 17, Vector3.new(0, 8, 0), pick(WALLS))
				h:round(2, 24, Vector3.new(0, -1, 0), WOOD)
				for w = 0, 5 do
					h:at(0, 0, 0, w * 60):part(Vector3.new(4, 6, 1), Vector3.new(0, 8, -8.4), WINDOW, { glow = true }).CastShadow = false
				end
			end
		end

		-- glowing mushrooms and crystals
		for i = 1, 120 do
			local step = dice:NextInteger(0, 4)
			local far = step == 0 and dice:NextNumber(172, 330) or 305 + step * 45 + dice:NextNumber(2, 7)
			local k, x, z = ring(dice:NextNumber(0, 360), far, FLOOR + step * 34 - 0.5)
			if open(x, z, 50) then
				local color, size = pick(GLOWS), dice:NextNumber(0.6, 1.5)
				if i % 2 == 0 then
					k:round(9 * size, 1.8 * size, Vector3.new(0, 4.5 * size, 0), rgb(226, 214, 230))
					k:round(2 * size, 9 * size, Vector3.new(0, 9.6 * size, 0), color, { glow = true })
					k:round(1.6 * size, 5.5 * size, Vector3.new(0, 11.2 * size, 0), color, { glow = true })
				else
					for _, c in { { 0, 14, 0 }, { 2.6, 9, 22 }, { -2.4, 7, -26 } } do
						k:part(Vector3.new(2.4, c[2], 2.4) * size, Vector3.new(c[1], c[2] * 0.42, 0) * size, color, { glow = true, tilt = { 0, 45, c[3] } })
					end
				end
			end
		end

		-- the tree in the lake
		do
			kit:round(5, 96, Vector3.new(0, FLOOR + 1.5, 0), rgb(110, 150, 96), { material = Enum.Material.Grass })
			local bark = rgb(134, 98, 84)
			for n, t in { { 26, 60 }, { 20, 60 }, { 15, 60 } } do
				kit:round(t[2] + 4, t[1], Vector3.new((n - 2) * 2, FLOOR + 4 + (n - 0.5) * 60, 0), bark, { material = Enum.Material.Wood })
			end
			for i = 0, 7 do -- roots and branches
				local k = kit:at(0, FLOOR, 0, i * 45 + 10)
				k:part(Vector3.new(6, 6, 34), Vector3.new(0, 8, -20), bark, { material = Enum.Material.Wood, tilt = { -24, 0, 0 } })
				k:part(Vector3.new(5, 5, 60), Vector3.new(0, 150 + i % 3 * 10, -30), bark, { material = Enum.Material.Wood, tilt = { 26, 0, 0 } })
				local leaf = ({ rgb(250, 150, 90), rgb(244, 112, 110), rgb(255, 190, 96) })[i % 3 + 1]
				local y = 184 + i % 3 * 12
				k:part(Vector3.new(50, 24, 50), Vector3.new(0, y, -58), leaf, { material = Enum.Material.Grass, tilt = { 0, 20 * i, 0 } })
				k:part(Vector3.new(32, 18, 32), Vector3.new(6, y + 18, -52), leaf, { material = Enum.Material.Grass, tilt = { 0, 34 * i, 0 } })
				for n = 1, 4 do
					local long = dice:NextNumber(14, 46)
					local x, z = dice:NextNumber(-20, 20), dice:NextNumber(-78, -40)
					k:part(Vector3.new(0.3, long, 0.3), Vector3.new(x, y - 12 - long / 2, z), WOOD)
					local l = k:part(Vector3.new(3, 4, 3), Vector3.new(x, y - 13 - long, z), LANTERN, { glow = true })
					if n == 1 then
						k:light(l, 60, 1.6)
					end
				end
			end
			kit:part(Vector3.new(70, 34, 70), Vector3.new(0, FLOOR + 214, 0), rgb(255, 176, 100), { material = Enum.Material.Grass })
			kit:part(Vector3.new(46, 20, 46), Vector3.new(0, FLOOR + 238, 0), rgb(250, 150, 90), { material = Enum.Material.Grass, tilt = { 0, 40, 0 } })
		end

		-- daylight that falls in, and a waterfall from the edge
		for _, b in { { 210, 0.955 }, { 130, 0.94 } } do
			local beam = kit:round(400, b[1], Vector3.new(0, FLOOR + 210, 0), rgb(255, 236, 200), { glow = true })
			beam.Transparency, beam.CastShadow = b[2], false
		end
		local fall = ring(200, HOLE - 9, 0)
		for n = -2, 2 do
			local w = fall:part(Vector3.new(5, 424, 2 + n % 2), Vector3.new(n * 4.6, FLOOR / 2, n % 2), n % 2 == 0 and rgb(190, 232, 244) or rgb(130, 200, 226), { material = Enum.Material.Glass })
			w.Transparency, w.CastShadow = 0.15, false
		end
		ring(200, 240, 0):part(Vector3.new(24, 1, 240), Vector3.new(0, 0, 0), rgb(110, 190, 220), { material = Enum.Material.Glass })
		for n = 0, 7 do
			ring(200 + n * 2 - 7, HOLE - 9 - n % 3 * 6, FLOOR):part(Vector3.new(8, 5, 8), Vector3.new(0, 1.5, 0), rgb(236, 248, 252), { tilt = { 20, n * 30, 10 } })
		end

		-- up top: stones around the edge, farms, trees and the lift
		for i = 1, 48 do
			if math.abs(i * 7.5 - 200) > 8 then
				ring(i * 7.5, HOLE + 5, 0):part(Vector3.new(15, dice:NextNumber(3, 6), 6), Vector3.new(0, 1, 0), rgb(150, 146, 156), { material = Enum.Material.Slate })
			end
		end
		for i = 1, 150 do
			local k, x, z = ring(dice:NextNumber(0, 360), 165 + dice:NextNumber() ^ 1.6 * 900, 0)
			if open(x, z, 75) then
				if i % 4 == 0 then
					house(k, dice:NextNumber(1, 1.3), false)
				else
					local s = dice:NextNumber(1, 2.4)
					k:part(Vector3.new(1.8, 8, 1.8) * s, Vector3.new(0, 4, 0) * s, rgb(110, 78, 52))
					k:part(Vector3.new(9, 10, 9) * s, Vector3.new(0, 11, 0) * s, rgb(78 + i % 4 * 9, 150, 76), { tilt = { 0, i * 20, 0 } })
				end
			end
		end
		local lift = ring(140, HOLE - 20, 0)
		for _, side in { -1, 1 } do
			lift:part(Vector3.new(3, 34, 3), Vector3.new(side * 9, 16, 30), WOOD)
			lift:part(Vector3.new(3, 3, 44), Vector3.new(side * 9, 33, 12), WOOD)
		end
		lift:round(20, 9, Vector3.new(0, 34, 0), rgb(200, 90, 80), { tilt = { 0, 0, 0 } })
		local cabin = {}
		for _, b in { { Vector3.new(16, 1, 14), Vector3.new(0, 0, 0), WOOD }, { Vector3.new(16, 1, 14), Vector3.new(0, 11, 0), rgb(200, 90, 80) }, { Vector3.new(1, 11, 1), Vector3.new(7, 5.5, 6), WOOD }, { Vector3.new(1, 11, 1), Vector3.new(-7, 5.5, 6), WOOD }, { Vector3.new(2, 2.4, 2), Vector3.new(0, 9, 0), LANTERN, true } } do
			table.insert(cabin, { lift:part(b[1], b[2], b[3], { glow = b[4] }), CFrame.new(b[2]) })
		end
		local rope = lift:part(Vector3.new(0.6, 1, 0.6), Vector3.zero, rgb(60, 50, 56))

		-- lanterns that float up out of the lake, and boats
		for i = 1, 70 do
			local a, far = dice:NextNumber(0, 2 * math.pi), dice:NextNumber(86, 112)
			table.insert(lanterns, { part = kit:part(Vector3.new(2.6, 3.4, 2.6), Vector3.zero, LANTERN, { glow = true }), x = math.cos(a) * far, z = math.sin(a) * far, start = dice:NextNumber(0, 470), speed = dice:NextNumber(5, 10) })
		end
		for i = 1, 6 do
			table.insert(boats, { kit:part(Vector3.new(7, 2.4, 16), Vector3.zero, WOOD, { material = Enum.Material.Wood }), kit:part(Vector3.new(2, 2.6, 2), Vector3.zero, LANTERN, { glow = true }), i })
		end

		-- return a `tick` if things in your world move. t is the time in the scene, in seconds.
		return {
			tick = function(t)
				local parts, frames = {}, {}
				local function put(p, frame)
					table.insert(parts, p)
					table.insert(frames, frame)
				end
				for _, l in lanterns do
					put(l.part, kit.base * CFrame.new(l.x + math.sin(t * 0.5 + l.start) * 3, FLOOR + 4 + (l.start + l.speed * t) % 470, l.z))
				end
				for _, b in boats do
					local a = b[3] * 1.047 + t * 0.03
					local frame = kit.base * CFrame.Angles(0, -a, 0) * CFrame.new(128, FLOOR + 1.4, 0)
					put(b[1], frame)
					put(b[2], frame * CFrame.new(0, 3, -5))
				end
				local y = FLOOR / 2 + math.cos(t * 0.12) * 200
				for _, c in cabin do
					put(c[1], lift.base * CFrame.new(0, y, 0) * c[2])
				end
				rope.Size = Vector3.new(0.6, 22 - y, 0.6)
				put(rope, lift.base * CFrame.new(0, (34 + y + 11) / 2, 0))
				workspace:BulkMoveTo(parts, frames, Enum.BulkMoveMode.FireCFrameChanged)
			end,
		}
	end,
}
