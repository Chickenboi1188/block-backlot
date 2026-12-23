return {
	at = function(t, u)
		local k = math.min(1, t * 4)
		return { right_arm = { 25 * k, 0, 50 * k }, left_arm = { 25 * k, 0, -50 * k }, head = { 0, 0, 10 * k } }
	end,
}
