-- Valley: everything around the town that makes it feel huge. City blocks, a downtown with one
-- landmark tower, a river with a bridge, hills full of houses, and mountains far away.
--
-- How it stays fast: things far away are made of very few parts, and nothing here has a room inside.
-- How it feels big: tiny houses repeated many times, roofs of different heights, one tower you can
-- see from everywhere, and layers that fade into the haze.
local Valley = {}

local rgb = Color3.fromRGB
local GRASS, EARTH = rgb(152, 214, 112), rgb(176, 142, 108)
local ROAD, PAVING = rgb(92, 92, 106), rgb(176, 172, 170)
local WINDOW = rgb(255, 208, 130)
local GLASS = rgb(96, 128, 158)
local WALLS = { rgb(236, 208, 160), rgb(214, 128, 104), rgb(148, 182, 190), rgb(240, 232, 216), rgb(226, 170, 90), rgb(168, 190, 140), rgb(200, 140, 150) }
local ROOFS = { rgb(168, 74, 66), rgb(96, 84, 92), rgb(72, 104, 118), rgb(150, 96, 62) }
local TOWERS = { rgb(176, 150, 138), rgb(122, 134, 164), rgb(206, 186, 164), rgb(100, 116, 138), rgb(186, 122, 106), rgb(150, 164, 170) }

local STREETS = { -124, 248, 372 } -- streets next to Main (0) and Hill (124)
local AVENUES = { -600, -400, -196, 196, 400, 600 }
local RIVER = { -400, -182 }

-- middle x, middle z, how wide, how many steps
local HILLS = {
	{ -1050, 130, 640, 7 }, { 1080, 60, 680, 8 }, { -860, 900, 560, 6 }, { 900, 960, 600, 7 },
	{ -820, -900, 600, 6 }, { 760, -960, 640, 7 }, { -40, -1330, 620, 6 },
}
local STEP = 30

-- how high the ground is at a place
local function ground(x, z)
	local high = 0
	for _, h in HILLS do
		local d = math.sqrt((x - h[1]) ^ 2 + (z - h[2]) ^ 2) / (h[3] / 2 * 1.35)
		if d < 1 then
			high = math.max(high, math.ceil((1 - d) * h[4] - 1e-6) * STEP)
		end
	end
	return high
end

function Valley.build(kit)
	local dice = Random.new(11)
	local windows, spinning, cars, boats, balloons = {}, nil, {}, {}, {}
	local function pick(list)
		return list[dice:NextInteger(1, #list)]
	end
	local function slab(x1, x2, z1, z2, top, thick, color, material)
		return kit:part(Vector3.new(x2 - x1, thick, z2 - z1), Vector3.new((x1 + x2) / 2, top - thick / 2, (z1 + z2) / 2), color, { material = material })
	end
	local function window(k, size, position)
		local p = k:part(size, position, WINDOW)
		p.CastShadow = false
		table.insert(windows, p)
	end

	-- land on both sides of the river
	for _, side in { { -1950, 0 }, { 0, 1950 } } do
		slab(side[1], side[2], RIVER[2], RIVER[2] + 2000, -0.8, 40, GRASS, Enum.Material.Grass)
		slab(side[1], side[2], RIVER[1] - 2000, RIVER[1], -0.8, 40, GRASS, Enum.Material.Grass)
		slab(side[1], side[2], RIVER[1], RIVER[2], -15, 4, rgb(70, 138, 168), Enum.Material.Glass)
	end
	for _, z in { RIVER[2] + 1, RIVER[1] - 1 } do -- stone banks
		slab(-1900, 1900, z - 3, z + 3, 0.6, 30, rgb(168, 158, 148), Enum.Material.Concrete)
	end

	local function tree(x, z, size)
		local y = ground(x, z) - 0.8
		local s = size or dice:NextNumber(1, 1.9)
		local green = rgb(70 + dice:NextInteger(0, 35), 138 + dice:NextInteger(0, 30), 72)
		kit:part(Vector3.new(1.6, 7, 1.6) * s, Vector3.new(x, y + 3.5 * s, z), rgb(110, 78, 52))
		kit:part(Vector3.new(8, 9, 8) * s, Vector3.new(x, y + 10 * s, z), green, { tilt = { 0, dice:NextNumber(0, 90), 0 } })
	end

	-- a small house: walls, a roof with two slopes, and lit windows
	local function house(x, z, turn, big)
		local w, h, d = dice:NextNumber(17, 23) * (big or 1), dice:NextNumber(10, 17) * (big or 1), 16 * (big or 1)
		local k = kit:at(x, ground(x, z) - 0.8, z, turn)
		k:part(Vector3.new(w, h, d), Vector3.new(0, h / 2, 0), pick(WALLS))
		local roof = pick(ROOFS)
		for _, side in { -1, 1 } do
			k:part(Vector3.new(w + 2, 7, d / 2 + 1), Vector3.new(0, h + 3.5, side * (d / 4 + 0.5)), roof, { shape = Enum.PartType.Wedge, tilt = { 0, side == 1 and 180 or 0, 0 } })
		end
		for _, side in { -1, 1 } do
			window(k, Vector3.new(3.4, 4, 0.4), Vector3.new(side * w * 0.27, h * 0.5, -d / 2 - 0.1))
		end
		k:part(Vector3.new(3, 6, 0.5), Vector3.new(0, 3, -d / 2 - 0.1), roof)
	end

	-- a flat building with rows of windows and things on its roof
	local function block(x, z, turn, tall)
		local w, d = dice:NextNumber(28, 35), 28
		local k = kit:at(x, -0.8, z, turn)
		local wall = pick(dice:NextNumber() < 0.5 and WALLS or TOWERS)
		k:part(Vector3.new(w, tall, d), Vector3.new(0, tall / 2, 0), wall)
		k:part(Vector3.new(w + 1.5, 1.6, d + 1.5), Vector3.new(0, tall, 0), pick(ROOFS))
		k:part(Vector3.new(w - 4, 7, 1), Vector3.new(0, 4.5, -d / 2), GLASS)
		k:part(Vector3.new(w - 2, 1, 4), Vector3.new(0, 9, -d / 2 - 1.5), pick(ROOFS), { tilt = { -14, 0, 0 } })
		for y = 15, tall - 6, 10 do
			for _, side in { -1, 1 } do -- windows on the front and on the back
				if dice:NextNumber() < 0.75 then
					window(k, Vector3.new(w * 0.32, 4.4, 0.4), Vector3.new(-w * 0.23, y, side * d / 2))
				end
				if dice:NextNumber() < 0.75 then
					window(k, Vector3.new(w * 0.32, 4.4, 0.4), Vector3.new(w * 0.23, y, side * d / 2))
				end
			end
		end
		if dice:NextNumber() < 0.45 then -- a water tank
			k:round(8, 7, Vector3.new(w * 0.2, tall + 8, 4), rgb(140, 98, 68), { material = Enum.Material.Wood })
			k:part(Vector3.new(4, 4, 4), Vector3.new(w * 0.2, tall + 2, 4), rgb(70, 66, 72))
		else
			k:part(Vector3.new(8, 4, 7), Vector3.new(-w * 0.2, tall + 2, 4), rgb(160, 162, 168))
		end
	end

	-- a tall tower in up to three steps, each one narrower
	local function tower(x, z, tall, wide)
		local k = kit:at(x, -0.8, z, 0)
		local wall = pick(TOWERS)
		local y, w = 0, wide
		local steps = tall > 200 and 3 or tall > 110 and 2 or 1
		for i = 1, steps do
			local h = tall * (steps == 1 and 1 or steps == 2 and (i == 1 and 0.62 or 0.38) or ({ 0.45, 0.33, 0.22 })[i])
			k:part(Vector3.new(w, h, w), Vector3.new(0, y + h / 2, 0), wall)
			for level = 9, h - 6, 13 do
				-- one band of glass all around, and some lit rooms in it
				k:part(Vector3.new(w + 0.5, 6, w + 0.5), Vector3.new(0, y + level, 0), GLASS).CastShadow = false
				if dice:NextNumber() < 0.7 then
					local side = dice:NextInteger(0, 1) == 0 and -1 or 1
					window(k, Vector3.new(w * dice:NextNumber(0.2, 0.55), 5, w + 0.9), Vector3.new(side * w * 0.2, y + level, 0))
				end
				if dice:NextNumber() < 0.35 then
					window(k, Vector3.new(w + 0.9, 5, w * dice:NextNumber(0.2, 0.5)), Vector3.new(0, y + level, w * 0.2))
				end
			end
			for _, sx in { -1, 1 } do -- corners
				for _, sz in { -1, 1 } do
					k:part(Vector3.new(2.4, h, 2.4), Vector3.new(sx * w / 2, y + h / 2, sz * w / 2), wall)
				end
			end
			y += h
			w *= 0.72
		end
		if tall > 150 then
			k:part(Vector3.new(1.6, tall * 0.14, 1.6), Vector3.new(0, y + tall * 0.07, 0), rgb(210, 210, 216))
		end
	end

	-- streets, with houses that get taller toward downtown
	for _, z in { -124, 0, 124, 248, 372 } do
		local inTown = z == 0 or z == 124
		if not inTown then
			slab(-620, 620, z - 12, z + 12, -0.5, 1, ROAD, Enum.Material.Concrete)
		end
		for i = -16, 16 do
			local x = i * 36 + (i > 0 and 8 or -8)
			local free = not (inTown and math.abs(x) < 226) and math.abs(x) > 30
			for _, a in AVENUES do
				free = free and math.abs(x - a) > 30
			end
			if free and math.abs(x) < 640 then
				for _, side in { -1, 1 } do
					local at = z + side * 33
					local turn = side == 1 and 0 or 180
					if ground(x, at) == 0 and not (z == -124 and side == -1 and x > 250 and x < 430) then
						local tall = 14 + math.max(0, z) / 372 * dice:NextNumber(20, 62) + dice:NextNumber(0, 16)
						if tall > 24 then
							block(x, at, turn, tall)
						else
							house(x, at, turn, 1.15)
						end
						if dice:NextNumber() < 0.4 then
							tree(x + 18, z + side * 15.5, 0.9)
						end
					end
				end
			end
		end
	end
	for _, x in AVENUES do
		slab(x - 12, x + 12, -136, 384, -0.46, 1, ROAD, Enum.Material.Concrete)
	end
	slab(-14, 14, 420, 640, -0.5, 1, ROAD, Enum.Material.Concrete) -- the avenue to the landmark

	-- downtown
	slab(-470, 470, 410, 1010, -0.62, 1, PAVING, Enum.Material.Concrete)
	for ix = -5, 5 do
		for iz = 0, 6 do
			local x, z = ix * 84, 450 + iz * 84
			local middle = math.abs(ix) <= 1 and iz >= 1 and iz <= 4
			if ix ~= 0 or iz >= 5 then
				local center = 1 - math.min(1, math.sqrt((x / 480) ^ 2 + ((z - 690) / 420) ^ 2))
				tower(x + dice:NextNumber(-8, 8), z + dice:NextNumber(-8, 8), 60 + center * dice:NextNumber(120, 330) * (middle and 0.8 or 1), dice:NextNumber(40, 56))
			end
		end
	end

	-- the landmark: a tower with a lantern on top that you can see from every street
	do
		local k = kit:at(0, -0.8, 700, 0)
		local stone, gold = rgb(206, 190, 168), rgb(232, 180, 84)
		local y = 0
		for i, s in { { 96, 60 }, { 74, 190 }, { 56, 150 }, { 40, 90 } } do
			local w, h = s[1], s[2]
			k:part(Vector3.new(w, h, w), Vector3.new(0, y + h / 2, 0), stone)
			local ribs = 4
			for r = 0, ribs do
				local o = (r / ribs - 0.5) * w
				for side = 0, 3 do
					kit:at(0, -0.8, 700, side * 90):part(Vector3.new(w * 0.06, h, 1.6), Vector3.new(o * 0.96, y + h / 2, -w / 2 - 0.4), rgb(226, 212, 190))
				end
			end
			for level = 14, h - 8, 15 do
				window(k, Vector3.new(w * 0.9, 6, w + 0.7), Vector3.new(0, y + level, 0))
				window(k, Vector3.new(w + 0.7, 6, w * 0.9), Vector3.new(0, y + level, 0))
			end
			k:part(Vector3.new(w + 5, 4, w + 5), Vector3.new(0, y + h, 0), gold)
			y += h
		end
		local lantern = k:round(34, 26, Vector3.new(0, y + 19, 0), rgb(255, 190, 90), { glow = true })
		k:light(lantern, 60, 2)
		for i = 0, 7 do
			local a = math.rad(i * 45)
			k:part(Vector3.new(2, 38, 2), Vector3.new(math.cos(a) * 15, y + 19, math.sin(a) * 15), gold)
		end
		k:round(5, 40, Vector3.new(0, y + 39, 0), gold)
		k:round(12, 26, Vector3.new(0, y + 47, 0), rgb(72, 104, 118))
		k:round(12, 14, Vector3.new(0, y + 57, 0), rgb(72, 104, 118))
		k:round(80, 3, Vector3.new(0, y + 100, 0), gold)
	end

	-- hills in steps, with houses on every step that look down at the town
	for _, h in HILLS do
		local full = h[3] / 2 * 1.35
		for level = 1, h[4] do
			local r = full * (1 - (level - 1) / h[4])
			local top = level * STEP - 0.8
			kit:round(STEP, r * 2 - 5, Vector3.new(h[1], top - STEP / 2 - 1, h[2]), EARTH, { material = Enum.Material.Slate })
			kit:round(5, r * 2, Vector3.new(h[1], top - 2.5, h[2]), rgb(152 - level * 3, 214 - level * 3, 112), { material = Enum.Material.Grass })
			local mid = r - full / h[4] * 0.42
			if mid > 20 then
				local count = math.floor(mid * 2 * math.pi / 42)
				for i = 1, count do
					local a = i / count * math.pi * 2 + level
					local x, z = h[1] + math.cos(a) * mid, h[2] + math.sin(a) * mid
					local toTown = (x * (x - h[1]) + (z - 62) * (z - h[2])) < 0 -- the side you can see from town
					if toTown and ground(x, z) == level * STEP and not (z < RIVER[2] + 20 and z > RIVER[1] - 20) then
						if dice:NextNumber() < 0.68 then
							house(x, z, math.deg(math.atan2(x, z - 62)), 1.05)
						else
							tree(x, z, 2)
						end
					end
				end
			end
		end
	end

	-- mountains: four corners make one peak, with snow on top
	local function peak(x, z, wide, tall, turn)
		local rock = rgb(146 + dice:NextInteger(-8, 8), 152, 186)
		local function pyramid(y, w, h, color, material)
			for side = 0, 3 do
				kit:at(x, y, z, turn + side * 90):part(Vector3.new(w / 2, h, w / 2), Vector3.new(-w / 4, h / 2, w / 4), color, { shape = Enum.PartType.CornerWedge, material = material })
			end
		end
		pyramid(-20, wide, tall, rock, Enum.Material.SmoothPlastic)
		pyramid(-20 + tall * 0.66, wide * 0.355, tall * 0.355, rgb(244, 246, 252), Enum.Material.SmoothPlastic)
	end
	for i = 0, 25 do -- every mountain is one big peak with smaller ones leaning on it
		local a = i / 26 * math.pi * 2
		local far, tall = dice:NextNumber(1980, 2350), dice:NextNumber(330, 640)
		local x, z = math.sin(a) * far, 60 + math.cos(a) * far
		peak(x, z, tall * 1.9, tall, dice:NextNumber(0, 90))
		for _ = 1, 3 do
			local turn, small = dice:NextNumber(0, 2 * math.pi), tall * dice:NextNumber(0.5, 0.8)
			peak(x + math.cos(turn) * tall * 0.6, z + math.sin(turn) * tall * 0.6, small * 1.9, small, dice:NextNumber(0, 90))
		end
	end

	-- the bridge: two tall gates and long cables
	do
		local paint = rgb(62, 142, 146)
		local z1, z2 = RIVER[1] + 45, RIVER[2] - 45
		slab(-18, 18, RIVER[1] - 14, RIVER[2] + 46, -0.45, 3, ROAD, Enum.Material.Concrete)
		slab(-10, 10, RIVER[1] - 900, RIVER[1] - 14, -0.45, 1, ROAD, Enum.Material.Concrete)
		for i = 0, 11 do
			slab(-0.4, 0.4, RIVER[1] + i * 20, RIVER[1] + i * 20 + 9, -0.38, 0.2, rgb(235, 228, 205))
		end
		for _, side in { -1, 1 } do
			local x = side * 19
			slab(x - 1, x + 1, RIVER[1] - 14, RIVER[2] + 40, 2.4, 5, paint)
			for _, z in { z1, z2 } do
				kit:part(Vector3.new(6, 170, 8), Vector3.new(x, 58, z), paint)
				kit:part(Vector3.new(8, 6, 10), Vector3.new(x, 146, z), rgb(240, 232, 216))
			end
			local function cable(za, ya, zb, yb, sag, n)
				local last
				for i = 0, n do
					local u = i / n
					local p = Vector3.new(x, ya + (yb - ya) * u - math.sin(u * math.pi) * sag, za + (zb - za) * u)
					if last then
						local d = p - last
						kit:part(Vector3.new(1.6, 1.6, d.Magnitude + 0.6), (p + last) / 2, paint, { tilt = { math.deg(math.asin(-d.Unit.Y)), 0, 0 } })
						if i < n and p.Y > 6 then
							kit:part(Vector3.new(0.6, p.Y, 0.6), Vector3.new(x, p.Y / 2, p.Z), rgb(150, 190, 192))
						end
					end
					last = p
				end
			end
			cable(z1, 142, z2, 142, 118, 14)
			cable(RIVER[1] - 70, 2, z1, 142, 22, 8)
			cable(z2, 142, RIVER[2] + 60, 2, 22, 8)
		end
		for _, z in { z1, z2 } do
			for _, y in { 44, 92, 138 } do
				kit:part(Vector3.new(38, 6, 5), Vector3.new(0, y, z), paint)
			end
		end
	end

	-- a giant wheel by the river, turning slowly
	do
		local cx, cy, cz, r = 340, 92, -158, 76
		for _, side in { -1, 1 } do
			for _, lean in { -1, 1 } do
				kit:part(Vector3.new(4, 104, 4), Vector3.new(cx + lean * 25, cy / 2, cz + side * 9), rgb(240, 236, 228), { tilt = { 0, 0, lean * 28 } })
			end
		end
		kit:round(24, 9, Vector3.new(cx, cy, cz), rgb(232, 92, 92), { tilt = { 0, 90, 0 } })
		local parts, places = {}, {}
		local paints = { rgb(232, 92, 92), rgb(245, 190, 80), rgb(90, 170, 200), rgb(130, 190, 120) }
		for i = 0, 15 do
			local a = i / 16 * math.pi * 2
			local spoke = kit:part(Vector3.new(r, 1.4, 1.4), Vector3.zero, rgb(240, 236, 228))
			local rim = kit:part(Vector3.new(r * 0.405, 2.6, 5), Vector3.zero, rgb(240, 120, 130), { glow = true })
			local cabin = kit:part(Vector3.new(9, 10, 9), Vector3.zero, paints[i % 4 + 1])
			table.insert(parts, { spoke, rim, cabin, a })
		end
		spinning = function(t)
			local turn = t * 0.12
			local list, frames = {}, {}
			for _, p in parts do
				local a = p[4] + turn
				local out = Vector3.new(math.cos(a), math.sin(a), 0)
				table.insert(list, p[1])
				table.insert(frames, kit.base * CFrame.new(Vector3.new(cx, cy, cz) + out * r / 2) * CFrame.Angles(0, 0, a))
				local b = a + math.pi / 16
				table.insert(list, p[2])
				table.insert(frames, kit.base * CFrame.new(cx + math.cos(b) * r * 0.985, cy + math.sin(b) * r * 0.985, cz) * CFrame.Angles(0, 0, b + math.pi / 2))
				table.insert(list, p[3])
				table.insert(frames, kit.base * CFrame.new(Vector3.new(cx, cy - 7, cz) + out * r))
			end
			workspace:BulkMoveTo(list, frames, Enum.BulkMoveMode.FireCFrameChanged)
		end
	end

	-- cars that drive, boats and balloons
	local function car(axis, line, from, to, speed, offset)
		local paint = pick({ rgb(245, 190, 70), rgb(245, 190, 70), rgb(225, 85, 75), rgb(240, 238, 230), rgb(80, 135, 195), rgb(60, 64, 76) })
		local body = {
			{ Vector3.new(5.4, 2, 11), CFrame.new(0, 1.7, 0), paint }, { Vector3.new(4.8, 1.8, 5.6), CFrame.new(0, 3.5, 0.6), rgb(70, 92, 112) },
			{ Vector3.new(5, 0.4, 5), CFrame.new(0, 4.5, 0.6), paint }, { Vector3.new(4.6, 0.7, 0.3), CFrame.new(0, 1.9, -5.5), rgb(255, 236, 190), true },
			{ Vector3.new(4.6, 0.6, 0.3), CFrame.new(0, 1.9, 5.5), rgb(230, 50, 45), true }, { Vector3.new(5.6, 1.2, 8.6), CFrame.new(0, 0.7, 0), rgb(40, 40, 46) },
		}
		local c = { axis = axis, line = line, from = from, long = to - from, speed = speed, offset = offset, parts = {}, frames = {} }
		for _, b in body do
			table.insert(c.parts, kit:part(b[1], Vector3.zero, b[3], { glow = b[4] }))
			table.insert(c.frames, b[2])
		end
		table.insert(cars, c)
	end
	for i = 0, 15 do
		car("z", 5, -1100, 630, 34, i * 108 + dice:NextNumber(0, 40))
		car("z", -5, -1100, 630, -34, i * 108 + dice:NextNumber(0, 40))
	end
	for _, z in { 248, 372 } do
		for i = 0, 6 do
			car("x", z + 5, -620, 620, 30, i * 177 + dice:NextNumber(0, 60))
			car("x", z - 5, -620, 620, -30, i * 177 + dice:NextNumber(0, 60))
		end
	end
	for i = 1, 7 do
		local k = kit
		local b = { parts = {}, frames = { CFrame.new(0, 1, 0), CFrame.new(0, 4, 4), CFrame.new(0, 9, -3) }, z = RIVER[1] + 30 + i * 24, speed = (i % 2 == 0 and 9 or -7), offset = i * 420 }
		table.insert(b.parts, k:part(Vector3.new(9, 4, 24), Vector3.zero, i % 2 == 0 and rgb(240, 236, 228) or rgb(190, 80, 70)))
		table.insert(b.parts, k:part(Vector3.new(6, 4, 8), Vector3.zero, rgb(250, 246, 236)))
		table.insert(b.parts, k:part(Vector3.new(1, 12, 1), Vector3.zero, rgb(110, 78, 52)))
		table.insert(boats, b)
	end
	for i, p in { { -260, 230, 330 }, { 210, 260, 250 }, { 420, 330, 560 }, { -480, 290, 60 }, { 120, 200, -420 }, { -150, 340, -330 } } do
		local paint = ({ rgb(232, 92, 92), rgb(245, 190, 80), rgb(90, 170, 200) })[i % 3 + 1]
		local b = { at = Vector3.new(p[1], p[2], p[3]), phase = i, frames = { CFrame.new(0, 0, 0), CFrame.new(0, 0, 0), CFrame.new(0, -30, 0), CFrame.new(-2.5, -23, 0), CFrame.new(2.5, -23, 0) }, parts = {
			kit:part(Vector3.new(40, 40, 40), Vector3.zero, paint, { shape = Enum.PartType.Ball }),
			kit:part(Vector3.new(9, 40.8, 40.8), Vector3.zero, rgb(250, 244, 230), { shape = Enum.PartType.Cylinder }),
			kit:part(Vector3.new(7, 6, 7), Vector3.zero, rgb(140, 98, 68)),
			kit:part(Vector3.new(0.4, 12, 0.4), Vector3.zero, rgb(80, 66, 58)), kit:part(Vector3.new(0.4, 12, 0.4), Vector3.zero, rgb(80, 66, 58)),
		} }
		table.insert(balloons, b)
	end

	-- loose trees between everything
	for _ = 1, 260 do
		local x, z = dice:NextNumber(-1500, 1500), dice:NextNumber(-1500, 1500)
		local open = z < RIVER[1] - 30 or math.abs(x) > 660 or z > 1040
		if open and math.abs(x) > 26 and (z < RIVER[1] - 30 or z > RIVER[2] + 20) then
			tree(x, z, dice:NextNumber(1.6, 3))
		end
	end

	-- where everything that moves is at time t
	local function tick(t)
		spinning(t)
		local list, frames = {}, {}
		local function put(thing, frame)
			for i, p in thing.parts do
				table.insert(list, p)
				table.insert(frames, kit.base * frame * thing.frames[i])
			end
		end
		for _, c in cars do
			local along = c.from + (c.offset + c.speed * t) % c.long
			local frame = c.axis == "z" and CFrame.new(c.line, -0.45, along) * CFrame.Angles(0, c.speed > 0 and math.pi or 0, 0)
				or CFrame.new(along, -0.45, c.line) * CFrame.Angles(0, c.speed > 0 and -math.pi / 2 or math.pi / 2, 0)
			put(c, frame)
		end
		for _, b in boats do
			put(b, CFrame.new(-1500 + (b.offset + b.speed * t) % 3000, -14.6 + math.sin(t + b.offset) * 0.3, b.z) * CFrame.Angles(0, b.speed > 0 and -math.pi / 2 or math.pi / 2, 0))
		end
		for _, b in balloons do
			put(b, CFrame.new(b.at + Vector3.new(math.sin(t * 0.1 + b.phase) * 12, math.sin(t * 0.3 + b.phase * 2) * 4, 0)))
		end
		workspace:BulkMoveTo(list, frames, Enum.BulkMoveMode.FireCFrameChanged)
	end

	-- at night the windows glow, and a painted sunset hangs all around the valley
	local sky = Instance.new("Model")
	sky.Name = "NightSky"
	do
		local k = require(script.Parent.Kit).new(sky, kit.base)
		local top = rgb(34, 26, 84)
		local function paint(p, face, colors)
			p.CastShadow = false
			local gui = Instance.new("SurfaceGui")
			gui.Face, gui.LightInfluence, gui.MaxDistance = face, 0, 0
			gui.SizingMode, gui.CanvasSize = Enum.SurfaceGuiSizingMode.FixedSize, Vector2.new(64, 512)
			gui.Parent = p
			local fill = Instance.new("Frame")
			fill.Size, fill.BorderSizePixel, fill.BackgroundColor3 = UDim2.fromScale(1, 1), 0, Color3.new(1, 1, 1)
			fill.Parent = gui
			local blend = Instance.new("UIGradient")
			blend.Color, blend.Rotation = ColorSequence.new(colors), 90
			blend.Parent = fill
		end
		local key = ColorSequenceKeypoint.new
		for i = 0, 11 do
			local wall = kit:at(0, 0, 62, i * 30)
			local p = k:part(Vector3.new(1790, 2040, 4), Vector3.zero, top)
			p.CFrame = wall.base * CFrame.new(0, 900, 3300)
			paint(p, Enum.NormalId.Front, { key(0, top), key(0.45, rgb(74, 44, 124)), key(0.72, rgb(190, 72, 138)), key(0.9, rgb(250, 134, 104)), key(1, rgb(255, 186, 120)) })
		end
		for x = -2, 1 do
			for z = -2, 1 do
				paint(k:part(Vector3.new(2000, 4, 2000), Vector3.new(x * 2000 + 1000, 1915, 62 + z * 2000 + 1000), top), Enum.NormalId.Bottom, { key(0, top), key(1, top) })
			end
		end
	end
	local function night(on)
		sky.Parent = on and kit.parent or nil
		for _, w in windows do
			w.Material = on and Enum.Material.Neon or Enum.Material.SmoothPlastic
			w.Color = on and rgb(226, 138, 58) or WINDOW
		end
	end
	return { tick = tick, night = night }
end

return Valley
