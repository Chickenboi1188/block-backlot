-- Starts wide and moves slowly toward one person. Options: from (default 14), to (default 7)
return {
	at = function(shot)
		local o = shot.options
		local u = shot.u * shot.u * (3 - 2 * shot.u)
		local d = (o.from or 14) + ((o.to or 7) - (o.from or 14)) * u
		local look = shot.on.head - Vector3.new(0, 0.6, 0)
		return CFrame.lookAt(look + shot.on.forward * d + Vector3.new(0, 1, 0), look), 42
	end,
}
