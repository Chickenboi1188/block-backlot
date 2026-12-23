-- The Glow Market: stalls that sell glowing mushrooms. An open place, so it has no front and no room.
local rgb = Color3.fromRGB
local wood = rgb(130, 90, 62)

return {
	place = "east_shore",
	spots = {
		first_stall = { at = { -20, 2 }, facing = 0 },
		middle = { at = { 0, -10 }, facing = 0 },
		last_stall = { at = { 20, 2 }, facing = 0 },
	},
	build = function(kit)
		kit:part(Vector3.new(66, 0.6, 46), Vector3.new(0, 0, 0), rgb(150, 132, 138), { material = Enum.Material.Cobblestone })
		for i, stall in { { -20, rgb(206, 74, 78), rgb(70, 210, 220) }, { 0, rgb(90, 110, 180), rgb(170, 110, 240) }, { 20, rgb(80, 150, 120), rgb(255, 170, 70) } } do
			local k = kit:at(stall[1], 0.3, 0)
			k:part(Vector3.new(14, 3.6, 4), Vector3.new(0, 1.8, -3), wood, { material = Enum.Material.WoodPlanks })
			for _, x in { -7, 7 } do
				for _, z in { -5, 6 } do
					k:part(Vector3.new(0.7, 11, 0.7), Vector3.new(x, 5.5, z), wood)
				end
			end
			for n = -3, 3 do -- striped roof
				k:part(Vector3.new(2.3, 0.5, 14), Vector3.new(n * 2.3, 11.4, 0.4), n % 2 == 0 and stall[2] or rgb(250, 238, 220), { tilt = { -12, 0, 0 } })
			end
			for n = -2, 2 do
				k:round(1.2, 0.5, Vector3.new(n * 2.6, 4.2, -3), rgb(240, 230, 236))
				k:round(0.6, 1.9, Vector3.new(n * 2.6, 5, -3), stall[3], { glow = true })
			end
			k:light(k:part(Vector3.new(1.6, 2, 1.6), Vector3.new(0, 9, 0), stall[3], { glow = true }), 26, 1.4)
			k:part(Vector3.new(5, 4, 4), Vector3.new(4, 2, 12 + i), wood, { material = Enum.Material.Wood })
		end
	end,
}
