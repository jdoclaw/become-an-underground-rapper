# Become an Underground Rapper

A starter Roblox game. Right now it does one small thing: every player gets a **Fame** stat on the leaderboard that goes up every few seconds. It's a base to build the real game on.

The code lives in plain text files in this repo, and a free tool called [Rojo](https://rojo.space) syncs those files into Roblox Studio. That way you (and Claude Code) can edit the game like any other code project and keep its history in git.

## What's in here

```
default.project.json         Tells Rojo where each folder goes inside the game
src/
  server/Fame.server.luau    Script on the server: creates and grows the Fame stat
  client/Welcome.client.luau LocalScript on each player's device: prints a welcome
  shared/GameConfig.luau     ModuleScript both sides can read: game settings
```

Rojo uses the file name to pick the script type:

| File name ends in | Becomes in Studio | Runs on |
| --- | --- | --- |
| `.server.luau` | Script | the server |
| `.client.luau` | LocalScript | each player's device |
| `.luau` | ModuleScript | wherever it's `require`d |

And `default.project.json` puts each folder here in the game:

| Folder | Where it shows up in Studio |
| --- | --- |
| `src/server` | ServerScriptService → Server |
| `src/client` | StarterPlayer → StarterPlayerScripts → Client |
| `src/shared` | ReplicatedStorage → Shared |

## Open it in Roblox Studio

You need this once:

1. Install [Roblox Studio](https://create.roblox.com).
2. Install the Rojo command line tool. The easiest way is [Rokit](https://github.com/rojo-rbx/rokit): install Rokit, then run `rokit add rojo-rbx/rojo` in this folder. (If you use VS Code, the "Rojo" extension can install it for you instead.)
3. Install the Rojo plugin in Studio: run `rojo plugin install`, or get "Rojo" from the Creator Store inside Studio.

Then, each time you work on the game:

1. Open a terminal in this folder and run `rojo serve`.
2. Open Roblox Studio and start a new **Baseplate** place (or open your saved one).
3. In Studio, open the **Plugins** tab, click **Rojo**, then **Connect**.
4. Press **Play**. You should see your name with a Fame number on the leaderboard (top right), going up every 5 seconds, and the welcome message in the Output window.

While Rojo is connected, any change you save to a file in `src/` shows up in Studio right away. Edit the files here, not inside Studio, or your Studio changes will be overwritten.

Try it: change `FamePerTick` in `src/shared/GameConfig.luau` from `1` to `10`, save, and press Play again.

## Building the game with Claude Code

Claude Code can't open Roblox Studio, but it can read and write every file in `src/`, which is where the game's logic lives. A good loop:

1. **Ask for one small feature at a time**, in plain words. For example: "Add a part in the middle of the map that gives 5 Fame when a player touches it, once every 10 seconds."
2. **Claude edits the files** in `src/` (and adds new ones when needed), then opens a pull request on GitHub so you can see exactly what changed.
3. **Pull the change and test it**: `git pull`, keep `rojo serve` running, and press Play in Studio.
4. **Tell Claude what happened**: what worked, what didn't, and paste any red error lines from Studio's Output window. Claude fixes it from there.
5. **Merge the pull request** when you're happy with it.

Tips:

- Things you build by hand in Studio (maps, models, lighting) aren't in these files, so Claude can't see them. Describe them in your message, or save the place file somewhere safe. Scripts are best kept in `src/`.
- Name the folder or script you mean ("in `Fame.server.luau`...") to get faster, more precise changes.
- Small steps are easier to test and to undo than one huge request.
