-- Close to one person's face. Options: distance (default 6), side (-1 left, 1 right, 0 middle)
return {
	at = function(shot)
		local o = shot.options
		local right = shot.on.forward:Cross(Vector3.yAxis)
		local from = shot.on.head + shot.on.forward * (o.distance or 6) + right * (o.side or 0) * 2
		return CFrame.lookAt(from, shot.on.head), 40
	end,
}
