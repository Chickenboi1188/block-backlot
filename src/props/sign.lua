-- A sign on a post. Options: text
return {
	build = function(kit, options)
		kit:part(Vector3.new(0.3, 3.4, 0.3), Vector3.new(0, 1.7, 0.2), kit.color(110, 78, 52), { material = Enum.Material.Wood })
		local board = kit:part(Vector3.new(5, 2, 0.25), Vector3.new(0, 4.2, 0), kit.color(250, 245, 230))
		kit:text(board, options.text or "HELLO", kit.color(50, 45, 60))
	end,
}
