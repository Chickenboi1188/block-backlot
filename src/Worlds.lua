-- Worlds: places of any size and shape that have nothing to do with the town. Every folder in
-- src/worlds is one world. world.lua builds the big shape and lists places where others can build.
-- Every other file in the folder is one part of the world, made by one person.
local Root = script.Parent
local Kit = require(Root.Kit)
local Town = require(Root.Town)

local Worlds = {}

local function names(list)
	local all = {}
	for n in list do
		table.insert(all, n)
	end
	table.sort(all)
	return table.concat(all, ", ")
end

local function frameOf(at, turn)
	return CFrame.new(at[1], at[2], at[3]) * CFrame.Angles(0, math.rad(turn or 0), 0)
end

-- `home` is the name of a part: the scene is then measured from it. `only` shows just that part.
function Worlds.whole(worldName, home, only)
	local folder = Root.worlds[worldName]
	local world = require(folder.world)
	local places, parts, taken = world.places or {}, {}, {}
	for _, m in folder:GetChildren() do
		if m.Name ~= "world" then
			local part = require(m)
			local place = part.place and places[part.place]
			if part.place and not place then
				error(("%s wants the place %q, but %s has: %s"):format(m.Name, tostring(part.place), worldName, names(places)), 0)
			elseif place and taken[part.place] then
				error(("%s and %s both want the place %s. One of them has to move."):format(m.Name, taken[part.place], part.place), 0)
			elseif not place and not part.at then
				error(("%s needs a `place`, or an `at` with three numbers."):format(m.Name), 0)
			end
			if place then
				taken[part.place] = m.Name
			end
			place = place or part
			parts[m.Name] = { part = part, frame = frameOf(place.at, place.turn), size = place.size or { 52, 40 } }
		end
	end

	home = only or home
	if home and not parts[home] then
		error(("%s has no part called %q. It has: %s"):format(worldName, tostring(home), names(parts)), 0)
	end
	local base = home and parts[home].frame:Inverse() or CFrame.new()
	local spots = {}
	for name, s in world.spots or {} do
		spots[name] = Town.placeSpot(s, base)
	end
	for name, p in parts do
		for spotName, s in p.part.spots or {} do
			local placed = Town.placeSpot(s, base * p.frame)
			spots[name .. "." .. spotName] = placed
			if name == home then
				spots[spotName] = placed
			end
		end
	end

	-- `under` is the light below ground. Its height is measured in the world, so it moves along with home.
	local under = world.under and table.clone(world.under)
	if under then
		under.below += base.Y
	end
	return {
		light = world.light,
		night = world.night,
		under = under,
		spots = spots,
		build = function(kit)
			local fronts, moving = {}, nil
			local whole = Kit.new(kit.parent, kit.base * base)
			if not only then
				moving = world.build(whole)
				for name, place in places do
					if not taken[name] then
						Town.empty(Kit.new(kit.parent, whole.base * frameOf(place.at, place.turn)), (name:gsub("_", " ")), place.size or { 52, 40 })
					end
				end
			end
			for name, p in parts do
				if not only or only == name then
					Town.construct(Kit.new(kit.parent, whole.base * p.frame), name, p.part, fronts, p.size)
				end
			end
			return fronts, moving
		end,
	}
end

return Worlds
