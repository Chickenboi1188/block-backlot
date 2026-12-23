-- Kit: small helpers for building things out of blocks. Every set and prop gets one of these.
-- All positions are measured from the piece's own middle, on the floor. Front is -Z.
local Kit = {}
Kit.__index = Kit

function Kit.new(parent, base)
	return setmetatable({ parent = parent, base = base or CFrame.new() }, Kit)
end

function Kit.color(r, g, b)
	return Color3.fromRGB(r, g, b)
end

-- kit:part(size, position, color, { material =, shape =, tilt = {x, y, z} in degrees, glow = true })
function Kit:part(size, position, color, options)
	options = options or {}
	local tilt = options.tilt or { 0, 0, 0 }
	local p = Instance.new("Part")
	p.Anchored = true
	p.CanCollide = false
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	if options.shape then
		p.Shape = options.shape
	end
	p.Size = size
	p.Color = color
	p.Material = options.glow and Enum.Material.Neon or options.material or Enum.Material.SmoothPlastic
	p.CFrame = self.base * CFrame.new(position) * CFrame.Angles(math.rad(tilt[1]), math.rad(tilt[2]), math.rad(tilt[3]))
	p.CanTouch = false
	p.CanQuery = false
	p.CastShadow = math.max(size.X, size.Y, size.Z) >= 2 -- tiny shadows cost a lot in a big town
	p.Parent = self.parent
	return p
end

-- a second kit that measures from another place, so you can build something once and turn it
function Kit:at(x, y, z, turn)
	return Kit.new(self.parent, self.base * CFrame.new(x, y, z) * CFrame.Angles(0, math.rad(turn or 0), 0))
end

-- put a prop from src/props in your set: kit:prop("bench", 4, -10, 180, { length = 5 })
function Kit:prop(name, x, z, turn, options)
	require(script.Parent.props[name]).build(self:at(x, 0, z, turn), options or {})
end

-- a wall with openings for doors and windows. `position` is the middle of its bottom edge.
-- openings = { { x, y, width, height }, ... }: x is the middle of the opening, y is its bottom,
-- both measured from `position`. List them in order of x, not above each other.
-- Other options: thick (default 1), turn in degrees, material
function Kit:wall(width, height, position, color, options)
	options = options or {}
	local thick = options.thick or 1
	local k = self:at(position.X, position.Y, position.Z, options.turn)
	local function block(left, right, bottom, top)
		if right - left > 0.01 and top - bottom > 0.01 then
			k:part(Vector3.new(right - left, top - bottom, thick), Vector3.new((left + right) / 2, (bottom + top) / 2, 0), color, { material = options.material })
		end
	end
	local x = -width / 2
	for _, o in options.openings or {} do
		local left, right = o[1] - o[3] / 2, o[1] + o[3] / 2
		block(x, left, 0, height)
		block(left, right, 0, o[2])
		block(left, right, o[2] + o[4], height)
		x = right
	end
	block(x, width / 2, 0, height)
end

-- a window that fills an opening: glass, a frame and a cross. `position` is the middle of its bottom edge.
-- Options: lit = true for warm light behind it, turn, bars = false, frame (a color)
function Kit:window(width, height, position, options)
	options = options or {}
	local k = self:at(position.X, position.Y, position.Z, options.turn)
	local frame = options.frame or Color3.fromRGB(245, 242, 235)
	local glass = k:part(Vector3.new(width, height, 0.15), Vector3.new(0, height / 2, 0), options.lit and Color3.fromRGB(255, 212, 140) or Color3.fromRGB(165, 200, 225))
	if not options.lit then
		glass.Transparency = 0.65
	end
	for _, side in { -1, 1 } do
		k:part(Vector3.new(0.3, height + 0.3, 1.2), Vector3.new(side * width / 2, height / 2, 0), frame)
		k:part(Vector3.new(width + 0.3, 0.3, 1.2), Vector3.new(0, height / 2 + side * height / 2, 0), frame)
	end
	if options.bars ~= false then
		k:part(Vector3.new(0.2, height, 0.4), Vector3.new(0, height / 2, 0), frame)
		k:part(Vector3.new(width, 0.2, 0.4), Vector3.new(0, height / 2, 0), frame)
	end
end

-- an upright round piece: a pole, a cup, a stool
function Kit:round(height, width, position, color, options)
	options = table.clone(options or {})
	options.shape = Enum.PartType.Cylinder
	options.tilt = options.tilt or { 0, 0, 90 }
	return self:part(Vector3.new(height, width, width), position, color, options)
end

-- make a part give off light
function Kit:light(part, range, brightness, color)
	local l = Instance.new("PointLight")
	l.Range = range or 16
	l.Brightness = brightness or 1
	l.Color = color or part.Color
	l.Parent = part
	return l
end

-- write words on one side of a part
function Kit:text(part, words, color, side)
	local gui = Instance.new("SurfaceGui")
	gui.Face = side or Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = math.min(60, 115 / part.Size.Y) -- Roblox stops growing letters at 100 pixels, so big signs need fewer pixels
	gui.Parent = part
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(0.9, 0.85)
	label.Position = UDim2.fromScale(0.05, 0.075)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.FredokaOne
	label.TextScaled = true
	label.TextColor3 = color or Color3.new(0, 0, 0)
	label.Text = words
	label.Parent = gui
	return label
end

return Kit
