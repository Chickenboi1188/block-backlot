-- A traffic light on a pole. Options: go = true for green
return {
	build = function(kit, options)
		local dark = kit.color(48, 50, 58)
		kit:round(13, 0.5, Vector3.new(0, 6.5, 0), dark)
		kit:part(Vector3.new(1.6, 4.4, 1.2), Vector3.new(0, 11.6, -0.6), kit.color(60, 62, 70))
		local lamps = { { 13, 235, 70, 60, not options.go }, { 11.6, 245, 190, 60, false }, { 10.2, 90, 215, 120, options.go } }
		for _, l in lamps do
			local dim = l[5] and 1 or 0.35
			kit:round(0.3, 1, Vector3.new(0, l[1], -1.25), kit.color(l[2] * dim, l[3] * dim, l[4] * dim), { tilt = { 0, 90, 0 }, glow = l[5] or false })
		end
	end,
}
