-- Town: two streets with 24 lots. Every file in src/lots says which lot it stands on (its address),
-- and the town puts it there. Lots nobody has taken yet get a "build here" sign.
--
-- On its own lot, every building thinks it is alone: 0, 0 is the middle of the lot and -Z is the street.
local Root = script.Parent
local Kit = require(Root.Kit)
local Valley = require(Root.Valley)

local Town = {}
Town.LOT = Vector3.new(52, 0, 40) -- how big one lot is: 52 wide, 40 deep

-- the four rows of lots. Each has six, counted from left to right on the map.
local COLUMNS = { -152, -100, -48, 48, 100, 152 }
local ROWS = {
	{ street = "Main", first = 1, z = 42, turn = 0 },
	{ street = "Main", first = 7, z = -42, turn = 180 },
	{ street = "Hill", first = 1, z = 166, turn = 0 },
	{ street = "Hill", first = 7, z = 82, turn = 180 },
}

local function lotFrames()
	local frames = {}
	for _, row in ROWS do
		for i, x in COLUMNS do
			frames[row.street .. " " .. (row.first + i - 1)] = CFrame.new(x, 0, row.z) * CFrame.Angles(0, math.rad(row.turn), 0)
		end
	end
	return frames
end

-- read every file in src/lots and check that nobody stands on somebody else's lot
local function readLots()
	local frames, taken = lotFrames(), {}
	for _, m in Root.lots:GetChildren() do
		local lot = require(m)
		if not frames[lot.address] then
			error(("src/lots/%s has the address %q. Use Main 1 to Main 12, or Hill 1 to Hill 12."):format(m.Name, tostring(lot.address)), 0)
		elseif taken[lot.address] then
			error(("%s and %s are both on lot %s. One of them has to move."):format(m.Name, taken[lot.address].name, lot.address), 0)
		end
		taken[lot.address] = { name = m.Name, lot = lot, frame = frames[lot.address] }
	end
	return frames, taken
end

-- move a spot from "measured on its lot" to "measured in the scene"
function Town.placeSpot(s, frame)
	local at = s.at
	local p = frame * (#at == 3 and Vector3.new(at[1], at[2], at[3]) or Vector3.new(at[1], 0, at[2]))
	local look = frame.LookVector
	return { at = { p.X, p.Y, p.Z }, facing = (s.facing or 0) + math.deg(math.atan2(-look.X, -look.Z)) }
end

-- build one building, with its front wall in a model of its own. Returns what the player needs to hide it.
-- `size` is how much room it has: { wide, deep }.
function Town.construct(kit, name, lot, fronts, size)
	size = size or { 52, 40 }
	local model = Instance.new("Model")
	model.Name = name
	lot.build(Kit.new(model, kit.base))
	if lot.front then
		local front = Instance.new("Model")
		front.Name = "Front"
		lot.front(Kit.new(front, kit.base))
		front.Parent = model
		table.insert(fronts, {
			model = front,
			parent = model,
			frame = kit.base,
			light = lot.light,
			inside = lot.inside or { x = { -size[1] / 2, size[1] / 2 }, z = { -size[2] / 2, size[2] / 2 } },
		})
	end
	if lot.builder then -- a little sign with the name of whoever made it
		local k = Kit.new(model, kit.base):at(size[1] / 2 - 4, 0, -size[2] / 2 + 1.4)
		k:part(Vector3.new(0.35, 2.6, 0.35), Vector3.new(0, 1.3, 0.2), Color3.fromRGB(150, 105, 65), { material = Enum.Material.Wood })
		local board = k:part(Vector3.new(5.4, 2.4, 0.25), Vector3.new(0, 3.4, 0), Color3.fromRGB(255, 248, 228))
		k:text(board, "BUILT BY\n" .. tostring(lot.builder), Color3.fromRGB(60, 90, 110))
	end
	model.Parent = kit.parent
end

local GRASS = Color3.fromRGB(152, 214, 112)
local PAVING = Color3.fromRGB(176, 172, 170)
local ROAD = Color3.fromRGB(92, 92, 106)
local PAINT = Color3.fromRGB(235, 228, 205)

-- a strip of ground from corner to corner, with its top at height `top`
local function strip(kit, x1, x2, z1, z2, top, color, material)
	kit:part(Vector3.new(x2 - x1, 1, z2 - z1), Vector3.new((x1 + x2) / 2, top - 0.5, (z1 + z2) / 2), color, { material = material })
end

-- a free place with a sign on it
function Town.empty(kit, name, size)
	local wood = Color3.fromRGB(150, 105, 65)
	local w, d = size[1] / 2 - 7, size[2] / 2 - 7
	strip(kit, -w, w, -d, d, -0.02, Color3.fromRGB(214, 176, 128), Enum.Material.Sand)
	for _, x in { -w, w } do
		for _, z in { -d, d } do
			kit:part(Vector3.new(0.5, 2.6, 0.5), Vector3.new(x, 1.3, z), wood, { material = Enum.Material.Wood })
			kit:part(Vector3.new(0.6, 0.6, 0.6), Vector3.new(x, 2.6, z), Color3.fromRGB(240, 110, 70))
		end
	end
	for _, x in { -4.6, 4.6 } do
		kit:part(Vector3.new(0.6, 9, 0.6), Vector3.new(x, 4.5, 1.4 - d), wood, { material = Enum.Material.Wood })
	end
	kit:part(Vector3.new(12, 6, 0.3), Vector3.new(0, 7, 1.1 - d), wood, { material = Enum.Material.Wood })
	local board = kit:part(Vector3.new(11.4, 5.4, 0.3), Vector3.new(0, 7, 0.95 - d), Color3.fromRGB(255, 248, 228))
	kit:text(board, name:upper() .. "\nBUILD HERE", Color3.fromRGB(205, 75, 55))
end

local function streets(kit)
	local concrete, asphalt = Enum.Material.Concrete, Enum.Material.Concrete
	for _, z in { 0, 124 } do
		strip(kit, -620, 620, z - 14, z + 14, -0.5, ROAD, asphalt)
		for i = 2, 50 do -- dashes down the middle
			for _, side in { -1, 1 } do
				strip(kit, side * i * 11 - 2.5, side * i * 11 + 2.5, z - 0.3, z + 0.3, -0.42, PAINT)
			end
		end
		for _, side in { -1, 1 } do -- pavements and crossings
			for _, edge in { -18, 18 } do
				local x1, x2 = math.min(side * 14, side * 178), math.max(side * 14, side * 178)
				strip(kit, x1, x2, z + edge - 4, z + edge + 4, 0, PAVING, concrete)
			end
			for i = -4, 4 do
				strip(kit, side * 18 - 2.6, side * 18 + 2.6, z + i * 3 - 0.8, z + i * 3 + 0.8, -0.42, PAINT)
			end
		end
	end
	for _, s in { { -136, -14 }, { 14, 110 }, { 138, 420 } } do -- the street that crosses both
		strip(kit, -14, 14, s[1], s[2], -0.5, ROAD, asphalt)
	end
	for _, s in { { -62, -22 }, { 22, 102 }, { 146, 186 } } do
		for _, x in { -18, 18 } do
			strip(kit, x - 4, x + 4, s[1], s[2], 0, PAVING, concrete)
		end
	end
	for _, z in { 0, 124 } do
		for _, side in { -1, 1 } do
			for _, x in { -178, -126, -74, -22, 22, 74, 126, 178 } do
				kit:prop("lamp_post", x, z + side * 15.6)
			end
			for _, x in { -132, -68, 68, 132 } do
				kit:prop("tree", x, z + side * 17.5, x, { size = 0.85 })
			end
		end
		kit:prop("traffic_light", 15.5, z - 15.5, 0)
		kit:prop("traffic_light", -15.5, z + 15.5, 180)
	end
	-- parked cars
	local paints = { Color3.fromRGB(225, 85, 75), Color3.fromRGB(245, 190, 70), Color3.fromRGB(80, 135, 195), Color3.fromRGB(240, 238, 230), Color3.fromRGB(95, 165, 130) }
	for i, c in { { 82, 10.2 }, { -30, 10.2 }, { -118, 10.2 }, { 40, -10.2 }, { -84, -10.2 }, { 118, -10.2 }, { 60, 134.2 }, { -90, 134.2 }, { 105, 113.8 }, { -40, 113.8 } } do
		kit:at(0, -0.5, 0):prop("car", c[1], c[2], c[2] > 0 and c[2] < 120 and 90 or -90, { color = paints[i % #paints + 1] })
	end
end

-- The whole town. `home` is the name of a building: the scene is then measured from its lot, and
-- its spots can be used without the building's name in front. `small` leaves out the world around it.
function Town.whole(home, small)
	local frames, taken = readLots()
	local base = CFrame.new()
	local spots = {}
	for _, t in taken do
		if t.name == home then
			base = t.frame:Inverse()
		end
	end
	if home and base == CFrame.new() then
		error(("The scene's home is %q, but there is no building with that name in src/lots."):format(tostring(home)), 0)
	end
	for _, t in taken do
		local list = table.clone(t.lot.spots or {})
		list.pavement = list.pavement or { at = { 0, -24 }, facing = 0 }
		for name, s in list do
			local placed = Town.placeSpot(s, base * t.frame)
			spots[t.name .. "." .. name] = placed
			if t.name == home then
				spots[name] = placed
			end
		end
	end
	spots.crossing = Town.placeSpot({ at = { 18, -0.45, 0 } }, base)
	return {
		-- what `time = "night"` in a scene looks like
		night = { time = 17.7, brightness = 1.4, ambient = Color3.fromRGB(128, 108, 168), inside = Color3.fromRGB(70, 64, 96), haze = 0.22, haze_color = Color3.fromRGB(214, 120, 150), far_color = Color3.fromRGB(120, 80, 140), glow = 0.35, windows = true },
		light = { time = 16.5, brightness = 2.7, ambient = Color3.fromRGB(168, 150, 164), inside = Color3.fromRGB(85, 75, 78), haze = 0.3, haze_color = Color3.fromRGB(255, 200, 175), far_color = Color3.fromRGB(170, 120, 140), mist = 1.8, glow = 0.35 },
		spots = spots,
		build = function(kit)
			local fronts = {}
			local town = Kit.new(kit.parent, kit.base * base)
			streets(town)
			local world
			if small then
				town:part(Vector3.new(1000, 1, 1000), Vector3.new(0, -1.3, 62), GRASS, { material = Enum.Material.Grass })
			else
				world = Valley.build(town)
			end
			for address, frame in frames do
				local k = Kit.new(kit.parent, town.base * frame)
				local t = taken[address]
				if t then
					strip(k, -26, 26, -20, 20, -0.1, t.lot.ground or PAVING, t.lot.ground and Enum.Material.Grass or Enum.Material.Concrete)
					Town.construct(k, t.name, t.lot, fronts)
				else
					strip(k, -26, 26, -20, 20, -0.1, GRASS, Enum.Material.Grass)
					Town.empty(k, address, { 52, 40 })
				end
			end
			return fronts, world
		end,
	}
end

-- One building without the town, which loads faster. Good while you are still building it.
function Town.alone(name)
	local lot = require(Root.lots[name])
	local spots = table.clone(lot.spots or {})
	spots.pavement = spots.pavement or { at = { 0, -24 }, facing = 0 }
	return {
		light = lot.light,
		spots = spots,
		build = function(kit)
			local fronts = {}
			kit:part(Vector3.new(400, 1, 400), Vector3.new(0, -1.3, 0), GRASS, { material = Enum.Material.Grass })
			strip(kit, -26, 26, -20, 20, -0.1, lot.ground or PAVING, lot.ground and Enum.Material.Grass or Enum.Material.Concrete)
			strip(kit, -26, 26, -28, -20, 0, PAVING, Enum.Material.Concrete)
			strip(kit, -120, 120, -56, -28, -0.5, ROAD, Enum.Material.Concrete)
			if lot.alone then
				lot.alone(kit)
			end
			Town.construct(kit, name, lot, fronts)
			return fronts
		end,
	}
end

return Town
