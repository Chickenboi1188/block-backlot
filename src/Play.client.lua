-- Plays the chosen scene on repeat when you press Play in Roblox Studio.
-- To hold one moment, set the "FreezeAt" attribute on ReplicatedStorage.BlockBacklot to a time in seconds.
local RunService = game:GetService("RunService")
local Root = game:GetService("ReplicatedStorage"):WaitForChild("BlockBacklot")
local Stage = require(Root:WaitForChild("Stage"))

local show = Stage.load(Root:GetAttribute("Scene"))
game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, false) -- hide chat and menus
local PAUSE = 1 -- seconds between repeats
local clock = 0
print(("[BlockBacklot] Playing %s: %d shots, %.1f seconds"):format(Root:GetAttribute("Scene"), show.shots, show.length))

RunService:BindToRenderStep("BlockBacklot", Enum.RenderPriority.Camera.Value + 1, function(dt)
	clock = (clock + dt) % (show.length + PAUSE)
	local camera = workspace.CurrentCamera
	camera.CameraType = Enum.CameraType.Scriptable
	local frame, fov = show.step(Root:GetAttribute("FreezeAt") or clock)
	camera.CFrame = frame
	camera.FieldOfView = fov or 50
end)
