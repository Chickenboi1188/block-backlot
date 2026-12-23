return {
	at = function(t)
		local s = math.sin(t * 9)
		return {
			right_arm = { -s * 32, 0, 4 }, left_arm = { s * 32, 0, -4 },
			right_leg = { s * 34, 0, 0 }, left_leg = { -s * 34, 0, 0 },
			lift = -math.abs(s) * 0.12,
		}
	end,
}
