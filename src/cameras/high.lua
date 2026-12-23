-- Looks down from above. Good for showing where everything is. Options: height (default 18)
return {
	at = function(shot)
		local h = shot.options.height or 18
		local look = shot.on.feet + Vector3.new(0, 1, 0)
		return CFrame.lookAt(look + shot.on.forward * h * 0.8 + Vector3.new(0, h, 0), look), 50
	end,
}
