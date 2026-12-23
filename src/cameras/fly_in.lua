-- Starts high above the town and glides down to one person. Good for the first shot of a story.
-- Options: height (default 60), from (default 110), to (default 16), side (-1 left, 1 right, default 0.4)
return {
	at = function(shot)
		local o = shot.options
		local u = shot.u * shot.u * (3 - 2 * shot.u)
		local right = shot.on.forward:Cross(Vector3.yAxis)
		local look = shot.on.feet + Vector3.new(0, 3, 0)
		local far = (o.from or 110) + ((o.to or 16) - (o.from or 110)) * u
		local up = (o.height or 60) * (1 - u) + 2 * u
		local from = look + shot.on.forward * far + right * (o.side or 0.4) * far + Vector3.new(0, up, 0)
		return CFrame.lookAt(from, look), 50
	end,
}
