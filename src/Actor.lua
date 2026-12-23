-- Actor: a real Roblox avatar (the classic R6 kind) that can be posed and can change its face.
local Players = game:GetService("Players")

local Actor = {}
Actor.__index = Actor

local INK = Color3.fromRGB(35, 30, 35)

-- each limb: which part it is, where it turns, and where its middle sits below that point.
-- Heights count from the feet; the body's middle is 3 studs up.
local JOINTS = {
	head = { part = "Head", joint = "Neck", pivot = Vector3.new(0, 4, 0), middle = Vector3.new(0, 0.5, 0) },
	right_arm = { part = "Right Arm", joint = "Right Shoulder", pivot = Vector3.new(1.5, 3.6, 0), middle = Vector3.new(0, -0.6, 0) },
	left_arm = { part = "Left Arm", joint = "Left Shoulder", pivot = Vector3.new(-1.5, 3.6, 0), middle = Vector3.new(0, -0.6, 0) },
	right_leg = { part = "Right Leg", joint = "Right Hip", pivot = Vector3.new(0.5, 2, 0), middle = Vector3.new(0, -1, 0) },
	left_leg = { part = "Left Leg", joint = "Left Hip", pivot = Vector3.new(-0.5, 2, 0), middle = Vector3.new(0, -1, 0) },
}
local BODY = Vector3.new(0, 3, 0)

-- mouth: "open" (smile), "down" (frown), "round", "line".  brow: tilt in degrees, or nil for none
local FACES = {
	calm = { mouth = "line" },
	happy = { mouth = "open" },
	sad = { mouth = "down", brow = -18 },
	angry = { mouth = "line", brow = 20 },
	surprised = { mouth = "round", eye = 1.35 },
}

local function describe(look)
	local d
	if look.avatar then -- wear exactly what a Roblox user wears
		d = Players:GetHumanoidDescriptionFromUserIdAsync(look.avatar)
	else
		d = Instance.new("HumanoidDescription")
		local skin = look.skin or Color3.fromRGB(234, 184, 146)
		d.HeadColor, d.TorsoColor = skin, skin
		d.LeftArmColor, d.RightArmColor = skin, skin
		d.LeftLegColor, d.RightLegColor = skin, skin
	end
	-- hair, hat, shirt and pants are item numbers from the Roblox Marketplace
	if look.hair then
		d.HairAccessory = tostring(look.hair)
	end
	if look.hat then
		d.HatAccessory = tostring(look.hat)
	end
	d.Shirt = look.shirt or (look.avatar and d.Shirt) or 382538295 -- plain clothes when none are given
	d.Pants = look.pants or (look.avatar and d.Pants) or 398633812
	return d
end

local function buildModel(name, look)
	local ok, result = pcall(function()
		return Players:CreateHumanoidModelFromDescriptionAsync(describe(look), Enum.HumanoidRigType.R6)
	end)
	if ok then
		return result
	end
	warn(("[BlockBacklot] Could not load the clothes for %s, using a plain avatar instead. %s"):format(name, tostring(result)))
	return Players:CreateHumanoidModelFromDescriptionAsync(describe({ skin = look.skin }), Enum.HumanoidRigType.R6)
end

local function dot(parent, x, y, w, h)
	local f = Instance.new("Frame")
	f.AnchorPoint = Vector2.new(0.5, 0.5)
	f.Position = UDim2.fromScale(x, y)
	f.Size = UDim2.fromScale(w, h)
	f.BackgroundColor3 = INK
	f.BorderSizePixel = 0
	f.Parent = parent
	return f
end

local function round(frame)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0.5, 0)
	c.Parent = frame
	return frame
end

function Actor.new(name, look, parent)
	look = look or {}
	local model = buildModel(name, look)
	model.Name = name
	local self = setmetatable({ name = name, model = model, joints = {} }, Actor)

	for _, x in model:GetDescendants() do
		if x:IsA("LuaSourceContainer") then
			x:Destroy()
		elseif x:IsA("BasePart") then
			x.CanCollide = false
			x.Anchored = false
		elseif x:IsA("Decal") and x.Parent.Name == "Head" then
			x:Destroy() -- our own face goes here
		end
	end
	self.head = model.Head
	self.middle = model.HumanoidRootPart
	self.middle.Anchored = true
	local person = model:FindFirstChildOfClass("Humanoid")
	person.EvaluateStateMachine = false -- stand where the scene says, no walking or falling by itself
	person.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

	for key, j in JOINTS do
		local joint = model.Torso:FindFirstChild(j.joint)
		joint.C1 = CFrame.new(-j.middle)
		self.joints[key] = joint
	end

	-- a clear card right in front of the head, with the face drawn on it
	local card = Instance.new("Part")
	card.Name = "FaceCard"
	card.Size = Vector3.new(1.05, 1.05, 0.02)
	card.Transparency = 1
	card.CanCollide = false
	card.CanQuery = false
	card.Massless = true
	local weld = Instance.new("Weld")
	weld.Part0, weld.Part1 = self.head, card
	weld.C0 = CFrame.new(0, 0, -0.64)
	weld.Parent = card
	card.Parent = model
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = 150
	gui.Parent = card
	self.gui = gui

	self:face("calm")
	model.Parent = parent
	return self
end

function Actor:face(name)
	if self.faceName == name then
		return
	end
	local f = FACES[name]
	if not f then
		error(("There is no face called %q. Use calm, happy, sad, angry or surprised."):format(tostring(name)), 0)
	end
	self.faceName = name
	self.gui:ClearAllChildren()
	local e = f.eye or 1
	for _, side in { -1, 1 } do
		round(dot(self.gui, 0.5 + side * 0.17, 0.42, 0.1 * e, 0.17 * e))
		if f.brow then
			dot(self.gui, 0.5 + side * 0.18, 0.26, 0.2, 0.045).Rotation = -side * f.brow
		end
	end
	if f.mouth == "line" then
		dot(self.gui, 0.5, 0.7, 0.24, 0.04)
	elseif f.mouth == "round" then
		round(dot(self.gui, 0.5, 0.72, 0.14, 0.18))
	else -- half a circle: bottom half is a smile, top half is a frown
		local window = dot(self.gui, 0.5, 0.71, 0.32, 0.14)
		window.BackgroundTransparency = 1
		window.ClipsDescendants = true
		round(dot(window, 0.5, f.mouth == "open" and 0 or 1, 1, 2))
	end
end

-- place the actor: root = where the feet are and which way they face, pose = joint angles in degrees
function Actor:pose(root, pose)
	root = root * CFrame.new(0, pose.lift or 0, 0)
	if pose.lean then
		root = root * CFrame.Angles(math.rad(pose.lean), 0, 0)
	end
	self.middle.CFrame = root * CFrame.new(BODY)
	for key, joint in self.joints do
		local a = pose[key] or { 0, 0, 0 }
		joint.C0 = CFrame.new(JOINTS[key].pivot - BODY) * CFrame.Angles(math.rad(a[1]), math.rad(a[2]), math.rad(a[3]))
	end
	local neck = JOINTS.head
	self.headAt = (root * CFrame.new(BODY) * self.joints.head.C0 * CFrame.new(neck.middle)).Position
end

function Actor:headPosition()
	return self.headAt
end

return Actor
