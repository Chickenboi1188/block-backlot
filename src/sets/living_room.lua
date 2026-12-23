-- A cosy room, 30 wide and 22 deep. Open at the front (-Z), so the camera can look in.
return {
	light = { time = 17, brightness = 0.8, ambient = Color3.fromRGB(95, 95, 105) },
	build = function(kit)
		local wall = kit.color(235, 215, 185)
		kit:part(Vector3.new(30, 1, 22), Vector3.new(0, -0.5, 0), kit.color(160, 110, 70), { material = Enum.Material.WoodPlanks })
		kit:part(Vector3.new(30, 14, 1), Vector3.new(0, 7, 11.5), wall)
		kit:part(Vector3.new(1, 14, 23), Vector3.new(-15.5, 7, 0.5), wall)
		kit:part(Vector3.new(1, 14, 23), Vector3.new(15.5, 7, 0.5), wall)
		kit:part(Vector3.new(16, 0.1, 11), Vector3.new(0, 0.05, 1), kit.color(175, 70, 75), { material = Enum.Material.Fabric })
		-- window
		kit:part(Vector3.new(7, 5, 0.2), Vector3.new(6, 7.5, 10.95), kit.color(175, 215, 245), { glow = true })
		kit:part(Vector3.new(7.6, 0.4, 0.4), Vector3.new(6, 4.8, 10.8), kit.color(250, 250, 245))
		kit:part(Vector3.new(0.3, 5, 0.3), Vector3.new(6, 7.5, 10.8), kit.color(250, 250, 245))
		-- sofa
		local sofa = kit.color(75, 110, 150)
		kit:part(Vector3.new(9, 1.5, 3), Vector3.new(-5, 0.75, 8.5), sofa, { material = Enum.Material.Fabric })
		kit:part(Vector3.new(9, 2.4, 0.9), Vector3.new(-5, 2.7, 10.3), sofa, { material = Enum.Material.Fabric })
		local lamp = kit:part(Vector3.new(1.6, 1.4, 1.6), Vector3.new(12.5, 6, 8.5), kit.color(255, 230, 175), { glow = true })
		kit:part(Vector3.new(0.3, 5.3, 0.3), Vector3.new(12.5, 2.65, 8.5), kit.color(60, 60, 66))
		local light = Instance.new("PointLight")
		light.Color = lamp.Color
		light.Range = 30
		light.Brightness = 1.2
		light.Parent = lamp
	end,
}
