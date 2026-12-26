<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:0f2027,50:203a43,100:2c5364&height=220&section=header&text=Lumen&fontSize=90&fontColor=ffffff&animation=fadeIn&desc=Real%20time%20CPU%20ray%20tracing%20for%20Roblox&descAlignY=72&descSize=18" alt="Lumen banner" />
</p>

<p align="center">
  <a href="https://git.io/typing-svg"><img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=24&pause=1000&color=7FC8FF&center=true&vCenter=true&width=700&lines=Real+time+CPU+ray+tracing+for+Roblox+Studio;Written+in+Luau.+No+plugins.+No+GPU.;Shadows,+mirrors,+sky,+fog,+Neon+glow+and+bloom." alt="Typing SVG" /></a>
</p>

<p align="center">
  <a href="https://github.com/itwasforyou/Lumen/stargazers"><img src="https://img.shields.io/github/stars/itwasforyou/Lumen?style=for-the-badge&logo=github&logoColor=ffffff&label=Stars&labelColor=203a43&color=7fc8ff" alt="Stars" /></a>
  <a href="https://github.com/itwasforyou/Lumen/network/members"><img src="https://img.shields.io/github/forks/itwasforyou/Lumen?style=for-the-badge&logo=github&logoColor=ffffff&label=Forks&labelColor=203a43&color=7fc8ff" alt="Forks" /></a>
  <a href="https://github.com/itwasforyou/Lumen/graphs/contributors"><img src="https://img.shields.io/github/contributors/itwasforyou/Lumen?style=for-the-badge&logo=github&logoColor=ffffff&label=Contributors&labelColor=203a43&color=7fc8ff" alt="Contributors" /></a>
  <a href="https://github.com/itwasforyou/Lumen/issues"><img src="https://img.shields.io/github/issues/itwasforyou/Lumen?style=for-the-badge&logo=github&logoColor=ffffff&label=Issues&labelColor=203a43&color=7fc8ff" alt="Issues" /></a>
  <a href="https://github.com/itwasforyou/Lumen/commits/main"><img src="https://img.shields.io/github/last-commit/itwasforyou/Lumen?style=for-the-badge&logo=github&logoColor=ffffff&label=Last%20commit&labelColor=203a43&color=7fc8ff" alt="Last commit" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Made%20with-Luau-2c5364?style=for-the-badge&logo=lua&logoColor=7fc8ff" alt="Made with Luau" />
  <img src="https://img.shields.io/badge/Roblox-Studio-2c5364?style=for-the-badge&logo=robloxstudio&logoColor=ffffff" alt="Roblox Studio" />
  <img src="https://img.shields.io/badge/License-Lumen%20Community%201.0-203a43?style=for-the-badge&logo=opensourceinitiative&logoColor=7fc8ff" alt="License" />
  <img src="https://img.shields.io/badge/PRs-Welcome-2c5364?style=for-the-badge&logo=git&logoColor=7fc8ff" alt="PRs welcome" />
</p>

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0f2027,50:203a43,100:2c5364&height=80&section=header" width="100%" alt="" />

# Lumen

> [!IMPORTANT]
> This README has been written with help of AI. (Im not writing this at 5 a.m or something, nor can i design READMEs well.)
> Lumen has NOT been tested on high settings yet.
> When tested on 256x144 it looked cool due to the Pixelization; so i decided to release it as is.

Real time CPU ray tracer for Roblox Studio. Written in Luau.

Lumen renders its own image every frame. It casts rays into your workspace, so it makes real shadows, real mirror reflections, a real sky and sun, fog, Neon glow and bloom. The result is drawn on an EditableImage and shown in a full screen ImageLabel.

> [!WARNING]
> **Lumen is laggy. That is normal.** It runs on the CPU only, because Roblox does not give scripts access to the GPU. Expect low FPS. Read the [Performance](#performance) section before you change `Width` or `Height` in `Config`.

> [!IMPORTANT]
> Lumen is free to use. Lumen is **not** for sale. Read [License](#license) before you release, fork or share anything.

> [!NOTE]
> Lumen is in early public release. There is no installer and no API. You place the scripts in Studio by hand. See [Installation](#installation-in-roblox-studio).

---

## Table of contents

- [Features](#features)
- [Requirements](#requirements)
- [Performance](#performance)
- [Installation in Roblox Studio](#installation-in-roblox-studio)
- [File structure](#file-structure)
- [How it works](#how-it-works)
- [Configuration](#configuration)
- [Credits and file headers](#credits-and-file-headers)
- [Forks](#forks)
- [Contributing](#contributing)
- [License](#license)
- [Disclaimer](#disclaimer)

---

## Features

- Real time ray tracing with parallel Luau. Up to 16 Actor workers render tiles at the same time.
- EditableImage output on a full screen ImageLabel, with a UI that shows resolution, FPS and frame time.
- Sun and sky model with a gradient sky.
- Sun shadows (shadow rays).
- Mirror reflections (reflection rays up to `MaxBounces`).
- Fog and a horizon haze.
- Neon parts glow and feed bloom.
- Blur bloom post process.
- Pixel style is built in. Low resolution plus pixel resampling gives a retro look. Smooth resampling gives a soft look.
- Press `F` to toggle the first person camera lock. (Straight up doesnt work btw; or lags that badly that i dont see the change)
- All settings live in one file, `Config`.

## Requirements

- Roblox Studio with a saved or published place.
- A Roblox account with age 13+ and an ID verified account. Roblox requires this for EditableImage.
- In Studio: **File -> Game Settings -> Security -> Allow Mesh / Image APIs** turned on.
- In your published game: **Allow Mesh / Image APIs** turned on in Game Settings for the place. Without it, players see a blank screen.

> [!NOTE]
> Game Settings only shows the Security tab after the place is saved or published to Roblox. Save the place first.

## Performance

> [!WARNING]
> Do NOT set `Width` and `Height` to 1920x1080 for normal play. That is about 56 times more pixels than 256x144. One frame would take several seconds. Real time 1080p is not possible on the Roblox CPU, for Lumen or for any other Roblox ray tracer.

Lumen renders every pixel with the CPU. More pixels and more rays mean slower frames. These numbers were measured with the default settings (16 workers, shadows on, 3 bounces, bloom on) on a mid range PC, at 1920x1080 display size:

| `Width` x `Height` | Pixels | Approx. FPS | Notes |
| --- | --- | --- | --- |
| 256 x 144 | 36,864 | ~6 | Default. |
| 192 x 108 | 20,736 | ~9 | A bit faster. |
| 160 x 90 | 14,400 | ~13 | Good balance. |
| 128 x 72 | 9,216 | ~20 | Ehhh. |
| 640 x 360 | 230,400 | ~1 | For screenshots only. (not really usable lol) |
| 1920 x 1080 | 2,073,600 | seconds per frame | Not for real time use. |

Keep `Width` and `Height` at a 16:9 ratio so the image fills the screen.

Other settings that change speed:

| Setting | Effect |
| --- | --- |
| `Shadows = false` | Big speed gain. No sun shadows. |
| `MaxBounces = 1` | Faster only when mirrors are on screen. |
| `ShadowDistance = 150` | Shorter shadow rays are cheaper. |
| `BloomEnabled = false` | Small gain. Skips the bloom pass. |
| `WorkerCount` | More workers help only if your CPU has more cores. Try 8 on an 8 core CPU. 16 is fine on a 16 core CPU. |

> [!TIP]
> Your FPS also depends on your CPU, on the scene size, and on how many reflective and Neon parts are visible.

## Installation in Roblox Studio

Lumen is not on the Creator Store. There is no script installer. You add the files by hand. It takes about 5 minutes.

1. Download or clone this repository.
2. In Roblox Studio, open (or create) a place and save it.
3. Turn on **File -> Game Settings -> Security -> Allow Mesh / Image APIs**.
4. Build the instance tree from [File structure](#file-structure). Use the exact names. The scripts look up each other by name.
5. For each file in the repo, create the matching instance in Studio and paste the whole file inside.
6. Press Play. Wait a few seconds. The picture appears and the HUD shows at the bottom right.

> [!WARNING]
> The names must match exactly. `Lumen`, `LumenMain`, `LumenWorkers`, `Worker`, `WorkerScript` and every module name. A wrong name gives errors like `Infinite yield possible` or `attempt to index nil`.

> [!NOTE]
> Studio Play runs the server and the client on one PC. For real FPS numbers, publish the place and test in the Roblox app.

## File structure

GitHub cannot store the Roblox instance type (ModuleScript, LocalScript, Actor), so every file here is a plain `.luau` file. This table shows what each file must be in Studio. `->` means "child of".
[This structure was made with help of Artificial Intelligence to make it easier for Readers.]

### In Roblox Studio

```text
ReplicatedStorage
└── Lumen                                  (Folder)
    ├── Config                             (ModuleScript)  <- Config.luau
    ├── MathUtil                           (ModuleScript)  <- MathUtil.luau
    ├── Sky                                (ModuleScript)  <- Sky.luau
    ├── Surface                            (ModuleScript)  <- Surface.luau
    ├── Renderer                           (ModuleScript)  <- Renderer.luau
    ├── PostFX                             (ModuleScript)  <- PostFX.luau
    └── Frame                              (ModuleScript)  <- Frame.luau

StarterPlayer
└── StarterPlayerScripts
    ├── LumenMain                          (LocalScript)   <- LumenMain.luau
    └── LumenWorkers                       (Folder)
        └── Worker                         (Actor)
            └── WorkerScript               (LocalScript)   <- WorkerScript.luau
```

### In this repository

```text
Lumen/
├── README.md
├── LICENSE
└── src/
    ├── ReplicatedStorage/
    │   └── Lumen/
    │       ├── Config.luau            ModuleScript
    │       ├── MathUtil.luau          ModuleScript
    │       ├── Sky.luau               ModuleScript
    │       ├── Surface.luau           ModuleScript
    │       ├── Renderer.luau          ModuleScript
    │       ├── PostFX.luau            ModuleScript
    │       └── Frame.luau             ModuleScript
    └── StarterPlayer/
        └── StarterPlayerScripts/
            ├── LumenMain.luau         LocalScript
            └── LumenWorkers/
                └── Worker/
                    └── WorkerScript.luau   LocalScript (inside an Actor)
```

### What each file does

| File | Type | Job |
| --- | --- | --- |
| `Config` | ModuleScript | All settings: resolution, workers, sun, sky, fog, bloom, keybind. Edit this first. |
| `MathUtil` | ModuleScript | Small math helpers used by the renderer. |
| `Sky` | ModuleScript | Sky gradient, sun color and fog color for a ray direction. |
| `Surface` | ModuleScript | Surface color, reflectance and Neon glow for a ray hit. |
| `Renderer` | ModuleScript | The ray tracer itself. Runs inside each worker. Traces one tile. |
| `PostFX` | ModuleScript | Bloom and final color processing on the CPU. |
| `Frame` | ModuleScript | Builds the EditableImage, the full screen ImageLabel and the HUD. Presents each finished frame. |
| `LumenMain` | LocalScript | Starts the workers, sends camera data, collects finished frames, calls PostFX and Frame. |
| `WorkerScript` | LocalScript in an Actor | One parallel worker. Gets a tile job, calls Renderer, writes the pixels back. |

> [!NOTE]
> `WorkerScript` must sit inside an **Actor** named `Worker`. Parallel Luau only runs code that is inside an Actor. If you put it in a folder, everything runs on one thread and FPS drops.

## How it works

1. `LumenMain` builds a fresh `EditableImage` in `Frame`, spawns the worker Actors and waits for them.
2. Every frame it writes the camera data (position, direction, resolution) to a SharedTable.
3. Each worker takes tiles from a shared job list. It runs `Renderer.renderTile`, then writes its finished pixels to the shared pixel buffer.
4. When all tiles are done, `LumenMain` runs `PostFX`, then `Frame.present` copies the frame into the EditableImage and updates the HUD.
5. The ImageLabel shows the image, scaled to your screen. The render resolution never matches 1080p, so the picture is upscaled. Pixel resampling keeps hard blocks. Smooth resampling makes it soft.

> [!TIP]
> To hide a part from the ray tracer, give it the tag in `Config.Ignore`. Tagged parts are still visible normally but rays pass through them.

## Configuration

Open `ReplicatedStorage.Lumen.Config`. The main fields:

| Field | Default | Meaning |
| --- | --- | --- |
| `Width`, `Height` | 256, 144 | Render size in pixels. Keep it 16:9. See [Performance](#performance). |
| `WorkerCount` | 16 | Number of parallel workers. |
| `FieldOfViewOverride` | nil | Use your camera FOV when nil. |
| `LockFirstPerson` | true | Start in first person. `F` toggles it. |
| `MaxDistance` | 1200 | Longest view ray. |
| `MaxBounces` | 3 | Max reflection bounces. |
| `Shadows` | true | Sun shadow rays. |
| `ShadowDistance` | 400 | Longest shadow ray. |
| `SunStrength`, `SunColor` | 1.15, (255, 238, 214) | Sun brightness and color. |
| `AmbientStrength`, `AmbientColor` | 0.34, (96, 122, 175) | Base sky light. |
| `FallbackSunDirection` | (0.45, 0.72, 0.35) | Sun direction when the scene has no sky light. |
| `SkyZenith`, `SkyHorizon`, `SkyGround` | blue tones | Sky colors. |
| `FogEnabled`, `FogDensity` | true, 0.0012 | Distance fog. |
| `Exposure` | 1.25 | Overall brightness. |
| `EmissiveStrength` | 1.7 | Neon glow strength. |
| `ReflectionThreshold` | 0.08 | Min reflectance to trace a reflection ray. |
| `MaterialReflectance` | table | Extra reflectance per Roblox material (Glass, Metal, Ice, ForceField). |
| `BloomEnabled`, `BloomThreshold`, `BloomStrength`, `BloomRadius` | true, 0.68, 0.9, 4 | Bloom settings. |
| `Toggle` | `Enum.KeyCode.F` | Key that toggles the first person lock. |
| `Ignore` | `"LumenIgnore"` | CollectionService tag for parts rays skip. |
| `RegPref` | `"LumenWorkers_"` | Prefix for worker SharedTable names. Change it if you run two copies. |

> [!WARNING]
> Missing fields in `Config` cause errors at runtime, for example `attempt to index nil with 'Name'` (missing `ToggleKey`) or `Argument 1 missing or nil` (missing `IgnoreTag`). If you edit `Config`, keep every field.

## Credits and file headers

Every file must keep this header at the top:

```lua
--[[
    Lumen
    Github: itwasforyou/Lumen
    Author: itwasforyou

    This file is an official component of Lumen.

    If this notice is missing or altered, this file may have
    been modified, redistributed, or detached from its
    original distribution.

    Check out the Repo for the latest, safe, and official Version.
]]
```

- Keep the header in every file.
- Do not remove it. Do not change it. Do not hide it.
- If you share Lumen or a modified version, keep the header and add the fork header below.
- Credit the author, **itwasforyou**, and link the official repo: https://github.com/itwasforyou/Lumen

### Fork header

A fork must replace or extend the top header with this notice:

```lua
--[[
    Lumen - Fork by : <username>
Original:
    Github: itwasforyou/Lumen
    Author: itwasforyou

    This file is an official component of Lumen.

    If this notice is missing or altered, this file may have
    been modified, redistributed, or detached from its
    original distribution.

    Check out the Repo for the latest, safe, and official Version.

   Changes in fork:
]]
```

Rules for forks:

- Put `Lumen - Fork by : <username>` with your real GitHub username.
- List your changes under `Changes in fork` in every file you changed.
- Keep the original credit block intact.
- Link back to https://github.com/itwasforyou/Lumen in your fork README.
- Do not call your fork "official". It is a fork.
- Use the same license for your fork.

## Forks

> [!NOTE]
> **Please contribute to the official repo instead of forking.** A pull request to https://github.com/itwasforyou/Lumen keeps one version, one place and one credit. Forks split the community and make it harder for people to find the safe, official version. (And help the official version improve)

Forks are allowed only under the rules above and in the [LICENSE](LICENSE). If your change is useful to others, open a pull request to the official repo.

## Contributing

Contributions are welcome.

1. Open an issue first for big changes, so we can agree on the design.
2. Keep the code modular. One file does one job. Do not stuff everything into `Config` or `LumenMain`.
3. Keep all settings in `Config`. Do not hardcode numbers in the renderer.
4. Keep it CPU only. Do not use external tools or exploits.
5. Test in Studio. Report your FPS, resolution and CPU, so others can compare.
6. Keep the credit header at the top of every file you touch.
7. Open a pull request to the official repo.

By opening a pull request you agree that your contribution may be merged into Lumen and released under the Lumen license, with credit to you in the commit history.

## License

Lumen uses the **Lumen Community License 1.0**. The full text is in [LICENSE](LICENSE). In short:

- You can use Lumen in your Roblox games for free.
- You can read, learn from and modify the code for yourself.
- You can share Lumen or a modified copy for free, only with the full credit header and the fork header, and only under this same license.
- You can contribute changes to the official repo.
- You can **not** sell Lumen. You can **not** resell it. You can **not** put it behind paid access, game passes, subscriptions or any paywall.
- You can **not** use Lumen commercially. If you want to earn money with it, ask the author for permission first.
- You can **not** share it with the credits removed or changed.
- You can **not** claim Lumen or a copy as your own work.
- You can **not** redistribute it without credit and a link to the official repo.

> [!WARNING]
> This license is not an OSI open source license, because it bans commercial use. The code is public so you can learn, use it for free and contribute. It is not public for resale.

## Disclaimer

Lumen is provided "as is", without warranty. The author is not responsible for lost data, lost revenue, bans, or any damage caused by using Lumen. Roblox can change APIs like EditableImage and parallel Luau at any time. Lumen may break when Roblox updates.

---

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:2c5364,50:203a43,100:0f2027&height=120&section=footer" width="100%" alt="" />

---

<p align="center">Made by <b>itwasforyou</b>. Official repo: <a href="https://github.com/itwasforyou/Lumen">itwasforyou/Lumen</a></p>

<p align="center">
  <a href="https://github.com/itwasforyou/Lumen/stargazers"><img src="https://img.shields.io/github/stars/itwasforyou/Lumen?style=for-the-badge&logo=github&logoColor=ffffff&label=Stars&labelColor=203a43&color=7fc8ff" alt="Stars" /></a>
  <a href="https://github.com/itwasforyou/Lumen/network/members"><img src="https://img.shields.io/github/forks/itwasforyou/Lumen?style=for-the-badge&logo=github&logoColor=ffffff&label=Forks&labelColor=203a43&color=7fc8ff" alt="Forks" /></a>
  <a href="https://github.com/itwasforyou/Lumen"><img src="https://img.shields.io/badge/Official%20Repo-Lumen-2c5364?style=for-the-badge&logo=github&logoColor=7fc8ff" alt="Official repo" /></a>
</p>
