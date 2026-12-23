-- A plain table, 2.6 studs high. Options: length (default 5)
return {
	build = function(kit, options)
		local n = options.length or 5
		local wood = kit.color(150, 100, 60)
		kit:part(Vector3.new(n, 0.3, 3), Vector3.new(0, 2.45, 0), wood, { material = Enum.Material.Wood })
		for _, x in { -n / 2 + 0.4, n / 2 - 0.4 } do
			for _, z in { -1.1, 1.1 } do
				kit:part(Vector3.new(0.3, 2.3, 0.3), Vector3.new(x, 1.15, z), wood, { material = Enum.Material.Wood })
			end
		end
	end,
}
