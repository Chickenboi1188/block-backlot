-- A sunny park with a path. The middle (0, 0) is the path. Trees stand at the back.
return {
	light = { time = 14.5, brightness = 1.6 },
	build = function(kit)
		kit:part(Vector3.new(240, 1, 240), Vector3.new(0, -0.55, 0), kit.color(110, 175, 90), { material = Enum.Material.Grass })
		kit:part(Vector3.new(240, 1, 9), Vector3.new(0, -0.5, 0), kit.color(215, 200, 170), { material = Enum.Material.Pavement })
		for i = -5, 5 do
			for row, z in { 24, 40 } do
				local x = i * 15 + row * 6
				local h = 6 + (i * 7 + row * 5) % 4
				kit:part(Vector3.new(1.6, h, 1.6), Vector3.new(x, h / 2, z), kit.color(110, 78, 52), { material = Enum.Material.Wood })
				kit:part(Vector3.new(9, 7, 9), Vector3.new(x, h + 3, z), kit.color(80 + row * 8, 150 + (i % 3) * 8, 75), { material = Enum.Material.Grass, tilt = { 0, i * 17, 0 } })
			end
		end
		for i = -20, 20 do -- a low fence behind the bench area
			kit:part(Vector3.new(0.4, 2.4, 0.2), Vector3.new(i * 3, 1.2, 15), kit.color(245, 243, 235), { material = Enum.Material.Wood })
		end
		kit:part(Vector3.new(122, 0.3, 0.15), Vector3.new(0, 1.8, 14.8), kit.color(245, 243, 235), { material = Enum.Material.Wood })
	end,
}
