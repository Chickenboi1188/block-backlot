return {
	at = function(t)
		local hop = math.abs(math.sin(t * 7))
		return { right_arm = { 0, 0, 145 + hop * 12 }, left_arm = { 0, 0, -145 - hop * 12 }, head = { 10, 0, 0 }, lift = hop * 0.5 }
	end,
}
