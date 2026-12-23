-- A parked car, 12 studs long. Options: color
return {
	build = function(kit, options)
		local paint = options.color or kit.color(225, 85, 75)
		local dark, glass = kit.color(45, 46, 54), kit.color(140, 175, 200)
		kit:part(Vector3.new(6, 1.8, 12), Vector3.new(0, 1.9, 0), paint)
		kit:part(Vector3.new(5.2, 1.7, 6), Vector3.new(0, 3.6, 0.8), glass)
		kit:part(Vector3.new(5.4, 0.3, 5.6), Vector3.new(0, 4.6, 0.8), paint)
		for _, x in { -2.5, 2.5 } do
			for _, z in { -1.9, 0.8, 3.5 } do
				kit:part(Vector3.new(0.35, 1.8, 0.4), Vector3.new(x, 3.6, z), paint)
			end
			for _, z in { -3.7, 3.7 } do
				kit:round(0.9, 2.4, Vector3.new(x * 1.08, 1.2, z), dark, { tilt = { 0, 0, 0 } })
				kit:round(1, 1.2, Vector3.new(x * 1.08, 1.2, z), kit.color(200, 204, 210), { tilt = { 0, 0, 0 } })
			end
			kit:part(Vector3.new(1.1, 0.7, 0.2), Vector3.new(x * 0.8, 2.1, -6.05), kit.color(255, 240, 200), { glow = true })
			kit:part(Vector3.new(1.1, 0.6, 0.2), Vector3.new(x * 0.8, 2.1, 6.05), kit.color(200, 45, 45))
		end
		for _, z in { -6.1, 6.1 } do
			kit:part(Vector3.new(6.2, 0.5, 0.5), Vector3.new(0, 1.2, z), kit.color(200, 204, 210), { material = Enum.Material.Metal })
		end
	end,
}
