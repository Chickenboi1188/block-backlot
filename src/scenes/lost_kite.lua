-- Example scene. Copy this file, give it a new name and change things.
-- Places are {left/right, front/back} in studs. Facing 0 looks toward the front (-Z).
return {
	set = "park",
	props = {
		{ "bench", at = { 5, 7 } },
		{ "lamp_post", at = { 11, 8 }, on = false },
		{ "sign", at = { -9, 8 }, text = "KITE DAY" },
	},
	actors = {
		sam = { hair = 376548738, shirt = 144076358, pants = 382537569 },
		ivy = { hair = 1103003368, shirt = 398634295, pants = 382537806, skin = Color3.fromRGB(200, 150, 110) },
	},
	shots = {
		{ secs = 3, camera = { "wide", on = "sam", distance = 26, height = 8 }, actors = { sam = { at = { 5, 6.8 }, facing = 0, pose = "sit", face = "sad" }, ivy = { at = { -22, 0 } } } },
		{ secs = 2, camera = { "close", on = "sam", side = 1 } },
		{ secs = 3, camera = { "follow", on = "ivy", side = -1 }, actors = { ivy = { at = { -22, 0 }, to = { -2, 2 }, face = "happy" } } },
		{ secs = 2.5, camera = { "push_in", on = "ivy" }, actors = { ivy = { facing = 0, pose = "wave" } } },
		{ secs = 2, camera = { "close", on = "sam" }, actors = { sam = { face = "surprised" } } },
		{ secs = 3, camera = { "wide", on = "sam", also = "ivy", distance = 18 }, actors = { sam = { at = { 4, 2 }, facing = 0, pose = "cheer", face = "happy" }, ivy = { pose = "cheer" } } },
	},
}
