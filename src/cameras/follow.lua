-- Moves along beside somebody who is walking. Options: distance (default 13), side (1 = their right, -1 = their left)
return {
	at = function(shot)
		local o = shot.options
		local right = shot.on.forward:Cross(Vector3.yAxis)
		local look = shot.on.feet + Vector3.new(0, 2.8, 0) + shot.on.forward * 1.5
		local from = look + right * (o.side or 1) * (o.distance or 13) + shot.on.forward * 4 + Vector3.new(0, 1.2, 0)
		return CFrame.lookAt(from, look), 45
	end,
}
