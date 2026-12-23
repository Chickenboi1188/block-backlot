-- Shows the whole person and some of the place. Options: distance (default 16), height (default 4)
return {
	at = function(shot)
		local o = shot.options
		local look = shot.on.feet + Vector3.new(0, 2.6, 0)
		if shot.also then
			look = look:Lerp(shot.also.feet + Vector3.new(0, 2.6, 0), 0.5)
		end
		local from = look + shot.on.forward * (o.distance or 16) + Vector3.new(0, (o.height or 4) - 2.6, 0)
		return CFrame.lookAt(from, look), 45
	end,
}
