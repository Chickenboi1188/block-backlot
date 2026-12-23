# Block Backlot

**Giant Roblox sets for story videos, built by everybody and free for everybody,** and a small player that lets Roblox avatars act in them.

![Lantern Deep, a town at the bottom of a hole](preview_world.jpg)

![The town and its valley](preview.jpg)

Pick a place, write a short list of shots, press Play in Roblox Studio and watch.

It is a scene previewer. It does not record video, make voices, add captions or music, or post anything.

**Build whatever you want, as big as you want.** It does not have to be in the town, and it does not have to fit on a lot. You can:

- **Make your own world.** Any size, any shape, above or below ground. The example is Lantern Deep, a whole town at the bottom of a hole 420 studs deep.
- **Build one part of a big world** that somebody else started.
- **Claim a lot in the town.** This is the easy way to start. There are 24 lots and 5 are built, so there is room for a school, an arcade or a police station.

Start with [CONTRIBUTING.md](CONTRIBUTING.md).

## Try it

You need [Roblox Studio](https://create.roblox.com/) and [Python 3](https://www.python.org/downloads/). Nothing else to install, no keys to set up.

1. Open a terminal in this folder and run `python build.py` (on Windows, `py build.py`).
2. Open `dist/BlockBacklot.rbxlx` in Roblox Studio.
3. Press **Play**. The example scene plays on repeat.

For another example, run `python build.py town_tour` (the whole town), `way_down` (the underground world), `after_dark`, `lost_kite` or `surprise_cake`, then open the file again.

## Make your own scene

Copy `src/scenes/last_pancake.lua`, give it a new name, change things, and build with that name.

A shot looks like this:

```lua
{ secs = 3, camera = { "wide", on = "leo" }, actors = { leo = { at = "door", to = { 5, 0 }, pose = "run", face = "happy" } } }
```

- `secs`: how long the shot lasts
- `camera`: which camera move, and who it looks at (`also` adds a second person for `wide`)
- `at`: where somebody starts. `to`: where they walk to. Use `{left/right, front/back}`, or the name of one of the set's spots, like `"booth_1"`
- `facing`: degrees, another actor's name, or a place. 0 looks toward the front
- `pose` and `face`: these stay until a later shot changes them

Faces: `calm`, `happy`, `sad`, `angry`, `surprised`.

## Use the town

The 24 lots sit in the middle of a whole valley: city blocks, a downtown with one tower you can see from every street, a river with a bridge, hills full of houses and mountains. Cars, boats, balloons and the big wheel move by themselves.

- `time = "night"` in a scene turns on every window under a sunset sky. Try `python build.py after_dark`.
- `small = true` leaves out the valley, which helps on a slow computer.
- `set = "diner"` uses one building by itself. Any file in `src/lots` works.
- `set = "town", home = "diner"` puts the whole town around it. Places are measured from the diner, and its spots keep their names.
- To send somebody to another building, use its name: `at = "movie_theater.third_row"`. Every building also has a `pavement` spot.
- Front walls disappear by themselves when you film somebody inside. Write `front = true` in the camera to keep them.

## Use a world

- `set = "lantern_deep"` uses the whole world. Its parts have spots too: `at = "mushroom_inn.front_desk"`.
- `set = "lantern_deep", home = "mushroom_inn"` measures places from the inn.
- `set = "lantern_deep", only = "mushroom_inn"` shows just that part, which loads fast.

## Dress your actors

Actors are real Roblox avatars. Give them items by number. The number is in the item's address on the Roblox Marketplace.

```lua
leo = { hair = 376548738, shirt = 382538295, pants = 398633812, skin = Color3.fromRGB(234, 184, 146) }
```

Or wear a whole Roblox account's look with its user number: `me = { avatar = 1 }`. Use your own.

The items are loaded from Roblox when the scene starts, so you need to be online. If one cannot be loaded, you get a plain avatar and a message in the Output window.

## When something is wrong

- If you misspell a name, the Output window in Studio tells you which names you can use.
- To hold one moment, press Play, pick `ReplicatedStorage > BlockBacklot` and add a number attribute called `FreezeAt` with a time in seconds.

## What is in the box

| Folder | What it holds |
|---|---|
| `src/worlds` | **whole worlds of any size, one folder each, split into parts that different people build** |
| `src/lots` | **the buildings in town, one file each** |
| `src/sets` | small places that stand alone, like a living room |
| `src/Valley.lua` | the valley around the town |
| `src/props` | single things to put in any place |
| `src/poses` | how people stand and move |
| `src/cameras` | how a shot is filmed |
| `src/scenes` | example scenes |

## Who made this

Started by Two Pair Studios. Claude, an AI made by Anthropic, helped write the code, the first sets and this guide. Everybody who builds something gets their name on it.

## License

[MIT](LICENSE). You can use, change and share everything here for free, also in videos that earn money. If you share the files themselves, keep the license text with them. You do not have to credit anybody in a video.

The license covers what is in this folder. Avatars, clothes and hair are not in it: they are loaded from Roblox, belong to Roblox or whoever made them, and follow Roblox's own terms.

This is a fan project. It is not made, approved or sponsored by Roblox.
