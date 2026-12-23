-- A park bench. The seat is 1.5 studs high, so the "sit" pose fits. Options: length (default 7)
return {
	build = function(kit, options)
		local wood, iron = kit.color(165, 110, 65), kit.color(60, 62, 70)
		local n = options.length or 7
		for i = 0, 2 do
			kit:part(Vector3.new(n, 0.2, 0.6), Vector3.new(0, 1.4, -0.7 + i * 0.7), wood, { material = Enum.Material.Wood })
		end
		for i = 0, 1 do
			kit:part(Vector3.new(n, 0.6, 0.2), Vector3.new(0, 2.3 + i * 0.8, 1.1), wood, { material = Enum.Material.Wood })
		end
		for _, x in { -n / 2 + 0.6, n / 2 - 0.6 } do
			kit:part(Vector3.new(0.3, 1.3, 1.9), Vector3.new(x, 0.65, 0), iron)
			kit:part(Vector3.new(0.3, 3.4, 0.2), Vector3.new(x, 1.7, 1.3), iron)
		end
	end,
}
