-- The main example. Two friends, one diner, one pancake left.
return {
	set = "diner",
	actors = {
		-- hair, hat, shirt and pants are item numbers from the Roblox Marketplace
		leo = { hair = 376548738, shirt = 382538295, pants = 398633812 },
		dex = { hair = 62234425, shirt = 398635081, pants = 382537806, skin = Color3.fromRGB(160, 110, 80) },
		cook = { hat = 607702162, shirt = 382537085, pants = 382537569, skin = Color3.fromRGB(245, 205, 170) },
	},
	shots = {
		{ secs = 3.5, camera = { "wide", on = "cook", distance = 30, height = 8 }, actors = {
			cook = { at = "behind_counter", pose = "wave", face = "happy" },
			leo = { at = "stool", pose = "sit" },
			dex = { at = "door" },
		} },
		{ secs = 3, camera = { "follow", on = "dex", side = 1 }, actors = { dex = { at = "door", to = { 10, 0 }, pose = "run", face = "happy" } } },
		{ secs = 2, camera = { "close", on = "cook" }, actors = { cook = { pose = "sad", face = "sad" } } },
		{ secs = 2, camera = { "close", on = "dex" }, actors = { dex = { facing = 0, face = "surprised" } } },
		{ secs = 2.5, camera = { "push_in", on = "leo", from = 12, to = 6 }, actors = { leo = { face = "happy" } } },
		{ secs = 3, camera = { "wide", on = "leo", also = "dex", distance = 17, height = 5 }, actors = { leo = { pose = "sit" }, dex = { facing = 0, pose = "shrug", face = "sad" } } },
	},
}
