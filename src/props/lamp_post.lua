-- A street lamp. Options: on (true or false, default true)
return {
	build = function(kit, options)
		local iron = kit.color(50, 52, 60)
		kit:part(Vector3.new(1, 0.5, 1), Vector3.new(0, 0.25, 0), iron)
		kit:part(Vector3.new(0.35, 9, 0.35), Vector3.new(0, 4.9, 0), iron)
		local on = options.on ~= false
		local bulb = kit:part(Vector3.new(1, 1.1, 1), Vector3.new(0, 9.9, 0), kit.color(250, 195, 105), { glow = on })
		kit:part(Vector3.new(1.3, 0.25, 1.3), Vector3.new(0, 10.6, 0), iron)
		if on then
			local light = Instance.new("PointLight")
			light.Color = bulb.Color
			light.Range = 22
			light.Parent = bulb
		end
	end,
}
