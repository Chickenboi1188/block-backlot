-- Sitting on a seat 1.5 studs high (the height of the chair and bench props).
return {
	at = function(t)
		return {
			right_leg = { 90, 0, 0 }, left_leg = { 90, 0, 0 },
			right_arm = { 28, 0, 0 }, left_arm = { 28, 0, 0 },
			head = { math.sin(t * 1.4) * 3, 0, 0 },
		}
	end,
}
