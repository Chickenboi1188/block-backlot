-- A birthday cake with candles. Put it on the table with at = {x, 2.6, z}. Options: candles (default 3)
return {
	build = function(kit, options)
		local lying = { tilt = { 0, 0, 90 }, shape = Enum.PartType.Cylinder }
		kit:part(Vector3.new(0.7, 1.9, 1.9), Vector3.new(0, 0.35, 0), kit.color(250, 225, 235), lying)
		kit:part(Vector3.new(0.5, 1.3, 1.3), Vector3.new(0, 0.95, 0), kit.color(245, 170, 195), lying)
		local n = options.candles or 3
		for i = 1, n do
			local a = i / n * math.pi * 2
			local x, z = math.cos(a) * 0.35, math.sin(a) * 0.35
			kit:part(Vector3.new(0.1, 0.45, 0.1), Vector3.new(x, 1.4, z), kit.color(110, 185, 255))
			kit:part(Vector3.new(0.14, 0.2, 0.14), Vector3.new(x, 1.72, z), kit.color(255, 180, 60), { glow = true })
		end
	end,
}
