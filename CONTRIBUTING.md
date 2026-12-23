# Build something

**Build whatever you want.** There is no size limit, it does not have to be in the town, and it can go up into the sky or deep underground. Pick the way that fits you:

| | What you make | Good if |
|---|---|---|
| **1. A lot in town** | one building, one file | this is your first time |
| **2. A part of a big world** | one place in somebody's world, one file | you want to be part of something huge |
| **3. Your own world** | anything: a city in a hole, islands in the sky, a space station | you have a big idea |

Run `python build.py --free` to see every free lot and every free place. Say what you will build before you start, so nobody else picks the same one: open an [issue](../../issues/new/choose) and choose "I want to build something".

# 1. Claim a lot

The town has two streets and 24 lots. Five are built. **Pick a free lot and build one place on it.** Your building is one file, so nobody gets in anybody's way. Your name goes on a sign out front.

1. Pick a free lot and say what you will build.
2. Copy the starter below into `src/lots/your_place.lua` and put your lot in `address` and your name in `builder`.
3. Build it, watch it, send it.

Two buildings on one lot? The build stops and tells you who is already there.

**Look at `src/lots/diner.lua` first.** That is the level to aim for.

## Ideas nobody has built yet

school, arcade, police station, fire station, hospital, laundromat, pet shop, bowling alley, corner shop, bank, library, ice cream shop, gas station, haunted house, apartment block, swimming pool, playground, train station

## Starter

```lua
-- One line that says what this place is.
return {
	address = "Hill 3",
	builder = "Your name", -- goes on a sign in front of your building
	light = { time = 17, brightness = 1, ambient = Color3.fromRGB(120, 110, 125), inside = Color3.fromRGB(90, 85, 85) },

	-- the room, so the player knows when somebody is inside
	inside = { x = { -20, 20 }, z = { -12, 14 } },

	-- places people can stand or sit
	spots = {
		front_door = { at = { 0, -15 }, facing = 0 },
		middle = { at = { 0, 0 }, facing = 0 },
	},

	-- the wall that faces the street. It disappears while the camera films somebody inside.
	front = function(kit)
		kit:wall(42, 13, Vector3.new(0, 0, -12.5), kit.color(225, 120, 90), { openings = { { -12, 3, 9, 6 }, { 0, 0, 5, 8 }, { 12, 3, 9, 6 } } })
		kit:window(9, 6, Vector3.new(-12, 3, -12.5))
		kit:window(9, 6, Vector3.new(12, 3, -12.5))
	end,

	-- everything else: floor, other walls, roof, furniture
	build = function(kit)
		kit:part(Vector3.new(42, 1, 27), Vector3.new(0, -0.5, 1), kit.color(160, 110, 70), { material = Enum.Material.WoodPlanks })
		kit:wall(42, 13, Vector3.new(0, 0, 14.5), kit.color(240, 225, 200))
		kit:wall(27, 13, Vector3.new(-20.5, 0, 1), kit.color(240, 225, 200), { turn = 90 })
		kit:wall(27, 13, Vector3.new(20.5, 0, 1), kit.color(240, 225, 200), { turn = 90 })
		kit:part(Vector3.new(43, 1, 28), Vector3.new(0, 13.5, 1), kit.color(120, 70, 65))
	end,
}
```

An open place, like a playground, needs no `front` or `inside`. Add `ground = Color3.fromRGB(112, 168, 92)` for a lawn. See `src/lots/fountain_square.lua`.

## Measurements for a lot

- You build as if your lot is the only one. The town turns it to face the right street.
- `0, 0` is the middle of your lot. The street is at -Z.
- A lot is 52 wide and 40 deep: x from -26 to 26, z from -20 to 20. Stay inside it. Signs and awnings may hang over the pavement a little.
- The top of the floor is at height 0. A person is about 5 studs tall.
- Seats are 1.5 studs high for the `sit` pose. For a higher seat, give the spot a height, like the diner's `stool`.

# 2. Build a part of a big world

A part works just like a building in town, with `place` instead of `address`:

```lua
return {
	place = "north_shore",
	builder = "Your name",
	-- spots, inside, front and build, the same as in the starter above
}
```

Put the file in the world's folder, like `src/worlds/lantern_deep/your_place.lua`. The free places and their sizes are in that world's `world.lua`. `0, 0, 0` is the middle of your place, the front looks at -Z, and the world turns it the right way. Look at `mushroom_inn.lua` (a room) and `glow_market.lua` (an open place).

If you want a spot that is not on the list, use `at = { x, y, z }, turn = 0, size = { wide, deep }` instead of `place`.

# 3. Start your own world

Make a folder in `src/worlds` with a file called `world.lua`:

```lua
-- One line that says what this world is.
return {
	light = { time = 15, brightness = 2, ambient = Color3.fromRGB(140, 140, 160) },
	-- the light when the camera is below this height. Leave it out if nothing is below ground.
	under = { below = -20, time = 15, brightness = 0.5, ambient = Color3.fromRGB(120, 105, 160) },

	-- where other people can build. at = { left/right, height, front/back }
	places = {
		first_ledge = { at = { 0, -100, 60 }, turn = 0, size = { 60, 40 } },
		second_ledge = { at = { 0, -200, -60 }, turn = 180, size = { 60, 40 } },
	},
	spots = {
		edge = { at = { 0, 0, 90 }, facing = 0 },
	},

	-- the big shape: ground, walls, sky, the things everybody shares
	build = function(kit)
		kit:part(Vector3.new(80, 10, 200), Vector3.new(-80, -5, 0), Color3.fromRGB(120, 170, 100))
	end,
}
```

- **You decide the size.** Height 0 is the ground, and minus goes down. Lantern Deep is over 1,000 studs wide and 420 deep.
- **Leave places for other people.** You make the big shape, and they fill it in. Every free place gets a "build here" sign by itself. You can also build it all alone: leave `places` out.
- **Big does not mean slow.** Small, simple houses repeated many times look huge from far away. Keep the details for the places where people stand. Aim for under 20,000 parts in total and about 60 lights.
- **Things that move:** return `{ tick = function(t) ... end }` from `build`.

# Good to know

## What the kit can do

- `kit:part(size, position, color, options)`: a block. Options: `material`, `tilt = {x, y, z}` in degrees, `shape`, `glow = true`
- `kit:round(height, width, position, color, options)`: an upright round piece, like a pole, cup or stool
- `kit:wall(width, height, position, color, { openings = { { x, y, width, height } }, turn = 90 })`: a wall with holes for doors and windows
- `kit:window(width, height, position, { lit = true, turn = 90 })`: a window that fits a hole
- `kit:text(part, words, color)`: words on the front of a part
- `kit:light(part, range, brightness)`: makes a part give off light
- `kit:prop("bench", x, z, turn, options)`: puts in something from `src/props`
- `kit:at(x, y, z, turn)`: a new kit that measures from there, so you can build a thing once and repeat it

## Try it

Write a short scene in `src/scenes`:

- `set = "your_place"` shows only your building. It loads faster while you work.
- `set = "town", home = "your_place"` shows it in the town. Your spots and measurements stay the same.
- `set = "your_world", only = "your_place"` shows one part of a world, and `home` instead of `only` shows it with everything around it.

Then run `python build.py your_scene`, open `dist/BlockBacklot.rbxlx` and press Play.

## What makes a good place

1. **You know what it is in one second,** also from across the street. The diner has its roof sign and red stripes.
2. **It has layers.** Something near, something in the middle, something far away.
3. **It looks used.** Ketchup on the table, plates in the window, a clock on the wall.
4. **Few colors, used again and again.** The diner has red, teal, cream and chrome.
5. **People have places to be.** Give it at least three named spots.
6. **It stays light.** For a lot or one part of a world, up to about 600 parts and 10 lights, so the whole town keeps running smoothly. The valley around it already makes your building look big.

## How to send it

You need a free GitHub account. You can do all of this on the website:

1. Open the folder your file belongs in, like `src/lots`, and choose **Add file**, then **Upload files**.
2. Drop your file in. GitHub makes your own copy of the project by itself.
3. Click **Propose changes**, then **Create pull request**, and add your screenshots.

A robot checks that everything still builds. Then somebody looks at it, and may ask you to change a few things. When it is accepted, your place is in, with your name on it.

## Before you send it

1. Include three screenshots: from the street, inside, and with people in it.
2. Only send things you made yourself, from parts. No Creator Store models, no uploaded pictures or sounds, and no places or characters copied from games, shows or other creators.
3. For clothes in your scene, use free items made by Roblox.
4. By sending it, you agree that it is shared under the project's [MIT license](LICENSE), so anybody can use it for free.

## Other ways to help

- **A small place that stands alone,** like a living room or a school bus. Those go in `src/sets`. See `src/sets/park.lua`.
- **Props that belong together,** like camping things. See `src/props/chair.lua`.
- **A pose.** `at(t, u)` gets the seconds since the shot started and how far through it we are (0 to 1). It returns degrees for `head`, `right_arm`, `left_arm`, `right_leg` and `left_leg`. The first number swings a limb forward, or tips the head up. The third lifts an arm sideways: plus for right, minus for left. `lift` moves the body up and `lean` tips it.
- **A camera move.** `at(shot)` returns a CFrame and a field of view. `shot.on` is the person being filmed (`head`, `feet`, `forward`), and `shot.u` goes from 0 to 1.

Please send things people would really use, not a copy with one color changed.
