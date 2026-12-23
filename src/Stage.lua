-- Stage: turns a scene file into something you can watch. It builds the set, props and actors,
-- then works out where everybody is at any moment of the scene.
local Root = script.Parent
local Lighting = game:GetService("Lighting")
local Kit = require(Root.Kit)
local Actor = require(Root.Actor)
local Town = require(Root.Town)
local Worlds = require(Root.Worlds)

local Stage = {}

-- find a piece by name, or explain what names exist
local function piece(kind, name)
	local folder = Root[kind]
	local m = folder:FindFirstChild(tostring(name))
	if not m then
		local names = {}
		for _, c in folder:GetChildren() do
			table.insert(names, c.Name)
		end
		table.sort(names)
		error(("There is nothing called %q in %s. You can use: %s"):format(tostring(name), kind, table.concat(names, ", ")), 0)
	end
	return require(m)
end

-- A scene can happen in the whole town, in one building from src/lots, in a world from src/worlds,
-- or in a place from src/sets
local function findSet(scene)
	if scene.set == "town" then
		return Town.whole(scene.home, scene.small)
	elseif Root.lots:FindFirstChild(tostring(scene.set)) then
		return Town.alone(scene.set)
	end
	if Root.worlds:FindFirstChild(tostring(scene.set)) then
		return Worlds.whole(scene.set, scene.home, scene.only)
	end
	return piece("sets", scene.set)
end

local spots = {} -- the named spots of the set being used

local function spot(at) -- {x, z} on the floor, {x, y, z}, or the name of one of the set's spots
	if type(at) == "string" then
		if not spots[at] then
			local names = {}
			for n in spots do
				table.insert(names, n)
			end
			table.sort(names)
			error(("This set has no spot called %q. It has: %s"):format(at, table.concat(names, ", ")), 0)
		end
		at = spots[at].at
	end
	if #at == 3 then
		return Vector3.new(at[1], at[2], at[3])
	end
	return Vector3.new(at[1], 0, at[2])
end

local function flatYaw(from, to, fallback)
	local d = to - from
	if Vector3.new(d.X, 0, d.Z).Magnitude < 0.05 then
		return fallback
	end
	return math.deg(math.atan2(-d.X, -d.Z))
end

-- Work out the plan for every actor in every shot. An actor keeps their place, pose and face
-- until a later shot changes it.
local function planShots(scene)
	local plans, state = {}, {}
	for name in scene.actors do
		state[name] = { at = Vector3.zero, yaw = 0, pose = "stand", face = "calm" }
	end
	local start = 0
	for i, shot in scene.shots do
		local plan = { shot = shot, start = start, secs = shot.secs or 3, actors = {} }
		for name, move in shot.actors or {} do
			local s = state[name]
			if not s then
				error(("Shot %d uses %q, but the scene has no actor with that name."):format(i, name), 0)
			end
			if move.at then
				s.at = spot(move.at)
				if type(move.at) == "string" then
					s.yaw = spots[move.at].facing or s.yaw
				end
			end
		end
		for name, s in state do
			local move = (shot.actors or {})[name] or {}
			local from = s.at
			local to = move.to and spot(move.to) or from
			local yaw = s.yaw
			if move.to then
				yaw = flatYaw(from, to, yaw)
			end
			if type(move.facing) == "number" then
				yaw = move.facing
			elseif type(move.facing) == "table" then
				yaw = flatYaw(from, spot(move.facing), yaw)
			elseif type(move.facing) == "string" then
				if not state[move.facing] then
					error(("Shot %d: %q cannot face %q, there is no such actor."):format(i, name, move.facing), 0)
				end
				yaw = flatYaw(from, state[move.facing].at, yaw)
			end
			local poseName = move.pose or (move.to and "walk") or s.pose
			local faceName = move.face or s.face
			plan.actors[name] = { from = from, to = to, yaw = yaw, pose = piece("poses", poseName), face = faceName }
			-- somebody who walked stands still afterwards, unless the next shot says otherwise
			plan.actors[name].next = { at = to, yaw = yaw, pose = move.to and "stand" or poseName, face = faceName }
		end
		for name, a in plan.actors do
			state[name] = a.next
		end
		local cam = shot.camera or { "wide" }
		plan.camera = piece("cameras", cam[1])
		plan.options = cam
		for _, key in { "on", "also" } do
			if cam[key] and not state[cam[key]] then
				error(("Shot %d: the camera cannot find an actor called %q."):format(i, cam[key]), 0)
			end
		end
		start += plan.secs
		table.insert(plans, plan)
	end
	return plans, start
end

local function shine(light)
	Lighting.Brightness = light.brightness or 2
	Lighting.OutdoorAmbient = light.ambient or Color3.fromRGB(140, 140, 150)
	Lighting.Ambient = light.inside or Color3.fromRGB(70, 70, 75)
end

function Stage.load(sceneName, parent)
	local scene = piece("scenes", sceneName)
	local folder = Instance.new("Folder")
	folder.Name = "BlockBacklot_" .. sceneName
	folder.Parent = parent or workspace

	local set = findSet(scene)
	spots = set.spots or {}
	local setModel = Instance.new("Model")
	setModel.Name = "Set"
	setModel.Parent = folder
	local fronts, world = set.build(Kit.new(setModel))
	fronts = fronts or {}
	local light = scene.light or (scene.time == "night" and set.night) or set.light or {}
	local shining
	Lighting.GeographicLatitude = -35 -- keeps the sun in front, so faces are lit
	local air = Instance.new("Atmosphere") -- makes far things softer, so a big place looks big
	local bloom = Instance.new("BloomEffect") -- lit windows and signs shine a little
	bloom.Size, bloom.Threshold = 18, 1.6
	folder.Destroying:Once(function()
		air:Destroy()
		bloom:Destroy()
	end)
	local function setLight(new)
		light, shining = new, new
		Lighting.ClockTime = light.time or 14
		air.Density = light.haze or 0
		air.Color = light.haze_color or Color3.fromRGB(200, 170, 190)
		air.Decay = light.far_color or air.Color
		air.Haze = light.mist or 0
		air.Parent = light.haze and Lighting or nil
		bloom.Intensity = light.glow or 0
		bloom.Parent = light.glow and Lighting or nil
		if world and world.night then
			world.night(light.windows == true)
		end
		shine(light)
	end
	setLight(light)

	for _, p in scene.props or {} do
		local model = Instance.new("Model")
		model.Name = p[1]
		model.Parent = folder
		local base = CFrame.new(spot(p.at or { 0, 0 })) * CFrame.Angles(0, math.rad(p.turn or 0), 0)
		piece("props", p[1]).build(Kit.new(model, base), p)
	end

	local actors, order = {}, {}
	for name, look in scene.actors do
		actors[name] = Actor.new(name, look, folder)
		table.insert(order, name)
	end
	table.sort(order)
	local plans, length = planShots(scene)

	local show = { length = length, folder = folder, shots = #plans, day = set.light, night = set.night, under = set.under, setLight = setLight }

	-- put everything where it belongs at time t, and return the camera's CFrame and field of view
	function show.step(t)
		t = math.clamp(t, 0, length - 1e-3)
		local plan = plans[1]
		for _, p in plans do
			if t >= p.start then
				plan = p
			end
		end
		local shotTime = t - plan.start
		if world and world.tick then
			world.tick(t)
		end
		local u = shotTime / plan.secs
		for _, name in order do
			local a = plan.actors[name]
			actors[name]:face(a.face)
			actors[name]:pose(CFrame.new(a.from:Lerp(a.to, u)) * CFrame.Angles(0, math.rad(a.yaw), 0), a.pose.at(shotTime, u))
		end
		local function target(name)
			local a = plan.actors[name]
			return {
				head = actors[name]:headPosition(),
				feet = a.from:Lerp(a.to, u),
				forward = (CFrame.Angles(0, math.rad(a.yaw), 0)).LookVector,
			}
		end
		local on = plan.options.on or order[1]
		-- when we film somebody inside a building, its front wall steps out of the way
		local who = plan.actors[on]
		local feet = who.from:Lerp(who.to, u)
		local want_light = light
		for _, f in fronts do
			local p = f.frame:PointToObjectSpace(feet)
			local inside = p.X > f.inside.x[1] and p.X < f.inside.x[2] and p.Z > f.inside.z[1] and p.Z < f.inside.z[2] and p.Y > -3 and p.Y < (f.inside.height or 40)
			if inside and f.light and not scene.light then
				want_light = f.light -- a room has its own light
			end
			local want = if inside and not plan.options.front then nil else f.parent
			if f.model.Parent ~= want then
				f.model.Parent = want
			end
		end
		if want_light ~= shining then
			shining = want_light
			shine(shining)
		end
		local frame, fov = plan.camera.at({
			u = u,
			time = shotTime,
			on = target(on),
			also = plan.options.also and target(plan.options.also) or nil,
			options = plan.options,
		})
		if set.under and not scene.light then -- the light changes when the camera goes below ground
			local base = frame.Y < set.under.below and set.under or set.light
			if base ~= light then
				setLight(base)
			end
		end
		return frame, fov
	end

	function show.close()
		for _, f in fronts do
			f.model:Destroy()
		end
		folder:Destroy()
	end

	return show
end

return Stage
