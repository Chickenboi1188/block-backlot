-- A walk through the whole town. The scene is measured from the diner, because it is the home.
-- Use another building's spots by its name: "movie_theater.third_row".
return {
	set = "town",
	home = "diner",
	actors = {
		leo = { hair = 376548738, shirt = 382538295, pants = 398633812 },
		dex = { hair = 62234425, shirt = 398635081, pants = 382537806, skin = Color3.fromRGB(160, 110, 80) },
		ivy = { hair = 1103003368, shirt = 398634295, pants = 382537806, skin = Color3.fromRGB(200, 150, 110) },
	},
	shots = {
		{ secs = 5, camera = { "fly_in", on = "leo", height = 150, from = 400, side = 0.3 }, actors = {
			leo = { at = "front_door", pose = "wave", face = "happy" },
			dex = { at = "movie_theater.third_row", pose = "sit" },
			ivy = { at = "yellow_house.porch" },
		} },
		{ secs = 3, camera = { "wide", on = "leo", distance = 24, height = 7 }, actors = { leo = { at = "stool", pose = "sit" } } },
		{ secs = 3, camera = { "wide", on = "ivy", distance = 34, height = 8 }, actors = { ivy = { pose = "wave", face = "happy" } } },
		{ secs = 3, camera = { "wide", on = "dex", distance = 15, height = 10 }, actors = { dex = { face = "surprised" } } },
		{ secs = 3, camera = { "wide", on = "ivy", distance = 52, height = 16 }, actors = { ivy = { at = "town_hall.top_of_steps", pose = "point", face = "angry" } } },
		{ secs = 4, camera = { "wide", on = "leo", also = "dex", distance = 24, height = 6 }, actors = {
			leo = { at = "fountain_square.fountain", pose = "cheer", face = "happy" },
			dex = { at = "fountain_square.left_bench", pose = "sit", face = "happy" },
		} },
	},
}
