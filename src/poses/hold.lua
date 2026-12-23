-- Both arms out in front, like carrying a box.
return {
	at = function(t)
		return { right_arm = { 78, 0, -6 }, left_arm = { 78, 0, 6 }, head = { -8 + math.sin(t * 2) * 2, 0, 0 } }
	end,
}
