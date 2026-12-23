-- One world that has nothing to do with the town: over the edge of the hole, down to the inn.
return {
	set = "lantern_deep",
	actors = {
		ivy = { hair = 1103003368, shirt = 398634295, pants = 382537806, skin = Color3.fromRGB(200, 150, 110) },
		dex = { hair = 62234425, shirt = 398635081, pants = 382537806, skin = Color3.fromRGB(160, 110, 80) },
	},
	shots = {
		{ secs = 3, camera = { "wide", on = "ivy", distance = 44, height = 62 }, actors = { ivy = { at = "edge_of_the_hole", face = "surprised" }, dex = { at = "mushroom_inn.front_desk" } } },
		{ secs = 5, camera = { "fly_in", on = "dex", height = 150, from = 260, to = 22, side = 0.3 }, actors = { dex = { at = "mushroom_inn.front_door", pose = "wave", face = "happy" } } },
		{ secs = 3, camera = { "wide", on = "dex", distance = 22, height = 7 }, actors = { dex = { at = "mushroom_inn.front_desk" }, ivy = { at = "mushroom_inn.guest" } } },
		{ secs = 3, camera = { "wide", on = "ivy", distance = 40, height = 14 }, actors = { ivy = { at = "glow_market.middle", pose = "cheer", face = "happy" } } },
	},
}
