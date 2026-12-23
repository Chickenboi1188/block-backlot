-- A blocky tree. Options: size (default 1), leaves (a color)
return {
	build = function(kit, options)
		local s = options.size or 1
		local green = options.leaves or kit.color(85, 160, 75)
		kit:part(Vector3.new(1.4, 7, 1.4) * s, Vector3.new(0, 3.5, 0) * s, kit.color(110, 78, 52), { material = Enum.Material.Wood })
		kit:part(Vector3.new(7, 4, 7) * s, Vector3.new(0, 8.4, 0) * s, green, { material = Enum.Material.Grass })
		kit:part(Vector3.new(4.6, 3, 4.6) * s, Vector3.new(0, 11.6, 0) * s, green, { material = Enum.Material.Grass, tilt = { 0, 20, 0 } })
	end,
}
