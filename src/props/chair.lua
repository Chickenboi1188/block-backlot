-- A chair. The seat is 1.5 studs high, so the "sit" pose fits. Options: color
return {
	build = function(kit, options)
		local c = options.color or kit.color(225, 90, 80)
		kit:part(Vector3.new(2.2, 0.2, 2), Vector3.new(0, 1.4, 0), c)
		kit:part(Vector3.new(2.2, 2.3, 0.2), Vector3.new(0, 2.65, 1.1), c)
		for _, x in { -0.9, 0.9 } do
			for _, z in { -0.8, 0.8 } do
				kit:part(Vector3.new(0.2, 1.3, 0.2), Vector3.new(x, 0.65, z), kit.color(80, 80, 88))
			end
		end
	end,
}
