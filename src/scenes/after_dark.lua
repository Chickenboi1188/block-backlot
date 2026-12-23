-- The town after sunset. `time = "night"` turns on every window for you.
return {
	set = "town",
	home = "diner",
	time = "night",
	actors = {
		leo = { hair = 376548738, shirt = 382538295, pants = 398633812 },
	},
	shots = {
		{ secs = 4, camera = { "wide", on = "leo" }, actors = { leo = { at = "pavement", pose = "wave", face = "happy" } } },
	},
}
