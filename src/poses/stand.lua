-- Standing, with a little breathing so nobody looks frozen.
return {
	at = function(t)
		local b = math.sin(t * 2) * 2
		return { right_arm = { b, 0, 3 }, left_arm = { -b, 0, -3 } }
	end,
}
