-- A second example, indoors.
return {
	set = "living_room",
	props = {
		{ "table", at = { 3, 2 } },
		{ "cake", at = { 3, 2.6, 2 }, candles = 5 },
		{ "chair", at = { 3, 5 } },
	},
	actors = {
		max = { hair = 62234425, shirt = 382538059, pants = 398633812 },
		june = { hair = 1103003368, shirt = 398633584, pants = 144076760 },
	},
	shots = {
		{ secs = 3, camera = { "wide", on = "max", distance = 20, height = 7 }, actors = { max = { at = { 3, 4.9 }, facing = 0, pose = "sit" }, june = { at = { -12, -2 } } } },
		{ secs = 2.5, camera = { "follow", on = "june", side = -1, distance = 10 }, actors = { june = { to = { -3, -1 }, face = "happy" } } },
		{ secs = 2, camera = { "close", on = "max" }, actors = { max = { face = "surprised" }, june = { facing = "max", pose = "point" } } },
		{ secs = 2.5, camera = { "high", on = "max", height = 14 }, actors = { max = { face = "happy" }, june = { pose = "cheer" } } },
	},
}
