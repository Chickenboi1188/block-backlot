return {
	at = function(t)
		local s = math.sin(t * 14)
		return {
			right_arm = { -s * 70, 0, 6 }, left_arm = { s * 70, 0, -6 },
			right_leg = { s * 55, 0, 0 }, left_leg = { -s * 55, 0, 0 },
			lean = -8, lift = (1 - math.abs(s)) * 0.3,
		}
	end,
}
