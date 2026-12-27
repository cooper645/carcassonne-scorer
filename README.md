# 🏰 Carcassonne Scorer

> [!NOTE]
> A web-based score tracker for Carcassonne and its expansions. It runs entirely in the browser, with no accounts, no backend and no database.

## Start here

### 👉 [Open Carcassonne Scorer](https://cooper645.github.io/carcassonne-scorer/)

**That's all you need.** It's free, and there's nothing to download and no account to create. Open the link on the phone, tablet or computer you'll keep score on, and start a game.

To keep it handy, save it to your device:

| Device | How to save it |
|--------|----------------|
| **iPhone or iPad** (Safari) | Tap **Share**, then **Add to Home Screen** |
| **Android** (Chrome) | Tap **⋮**, then **Add to Home screen** or **Install app** |
| **Computer** | Bookmark the page, or use your browser's **Install** option if it offers one |

Then open it once from the new icon while you're online. After that, it works without a connection too.

> [!TIP]
> Always open it the same way. A game started in the browser may not show up in the home screen version, or the other way round.

You only need the [hosting](#hosting) or [fork](#fork-and-host-your-own) sections if you want to run your own copy.

## Expansions included

- **Big Box:** Expansion 1 (Inns & Cathedrals), Expansion 2 (Traders & Builders) and the mini expansions
- **Expansion 4:** Towers & Thieves (2025 edition)

Pick any mix of them when you set up a game, or none for the base game. See [what the app does for each one](#supported-expansions).

**Need one that isn't here?** [Vote for the next expansion](https://docs.google.com/forms/d/e/1FAIpQLSf3DyuoQ9BM40PfaUIRH5zhujBeQh9cB8NLhthoDjq3d9wgzw/viewform), no account needed. More will be added as we get them. If you have a GitHub account, you can also [send a detailed request](https://github.com/cooper645/carcassonne-scorer/issues/new?template=feature_request.md).

## Features

- **Pick your expansions** at setup (or change them mid-game _{not recommended though}_), and the scoring and tracking adapt.
- **Road board:** a winding road of all 50 spaces, with pieces that walk to their new space and a small number for later laps.
- **Fits your screen:** player cards grow to fill a phone, tablet or laptop. In landscape on bigger screens, the cards and board sit side by side.
- **Photo board:** a photo of the real scoreboard with your pieces on it, ready to use with no setup. Tap **Photo board** beside **Hide board** to switch to it.
- **Points by source:** every score is tagged City, Road, Field, Monastery, Garden, Message, Magician/Witch or Other. Tap ▾ on a player card for the breakdown as you play, and a full results table appears at Final Scoring.
- **Score helper:** works out city, road, monastery, garden and field points, including Cathedral, Inn, Pig, Mage and Witch modifiers.
- **Trade goods:** Cloth, Barrel and Wheat counters, with a 10-point end bonus for whoever holds the most of each (ties all get it).
- **Gold:** gold bar counter, scored at the end by tier.
- **Messengers:** separate Meeple and Messenger tracks. When a piece stops on a free dark space, a popup asks whether it is that player's turn and then resolves the Message tile, including a second tile if its points reach another free dark space.
- **Auto-pick piece (optional, Messengers):** moves whichever piece reaches a free dark space, or turn it off to choose each time.
- **Keeps the screen on** during a game, where the browser allows it (switch it off in the ⋯ menu).
- **Two looks:** Meadow (light) and Citadel (dark). It follows your device by default, or pick one when setting up a game or with **Look** in the ⋯ menu. Icons can be plain or in colour.
- **Rules in the app:** a Rules button with a short reference for the expansions in your game, plus room to add your own copy of the rulebook PDF (kept on that device only).
- **Update notice:** self-hosted copies tell you when a new version is out.
- **Works offline:** after one visit over https, the app opens without a connection.
- **Score queue:** score several features in one turn (for example City 8 and Road 2), then apply them together as one score while each feature is still credited to its own source. It matters for Robbers (they steal half of the whole turn) and for Messengers (one piece moves by the total).
- **Robbers:** attach to an opponent through a popup and steal half of their next score (rounded up), whichever piece they move.
- **Watchmen (Towers & Thieves):** count each player's watchmen, then tap **Thief tile drawn** and pick the number. The app scores everyone at once, keeps track of the stolen tile and pays the 2 points when a watchman is replaced.
- **Final Scoring:** combines tracks _(Meeple & Messenger)_, adds goods and gold bonuses, then announces the winner once you've added the last points.
- **Play again:** start a new game with the same players, colours and expansions.
- Undo (up to 40 steps, kept even if you refresh or close the app), a collapsible game log (collapsed by default to save screen space), and automatic saving in your browser.


## Supported expansions

### Big Box: large expansions

| Expansion | What the app does |
|-----------|-------------------|
| 1. Inns & Cathedrals | Inn and Cathedral options in the Score helper |
| 2. Traders & Builders | 🧵Cloth, 🛢️Barrel and 🌾Wheat counters, end bonus, 🐷Pig in the Score helper |

### Big Box: mini expansions

| Expansion | What the app does |
|-----------|-------------------|
| The River | Setup only, nothing to score |
| The Abbot | Adds the Garden scoring source |
| The Flying Machines | No scoring, nothing tracked |
| The Messengers | Second track, occupied-space check, Message tile popup (up to two per turn), optional Auto-pick |
| The Ferries | No scoring, nothing tracked |
| The Gold Mines | 🪙Gold bar counter, added at Final Scoring |
| Magician & Witch | Mage (+1 per tile) and Witch (halves, rounded up) options in the Score helper for cities and roads, plus a manual +/- source |
| The Robbers | 🦹Robber placement through a popup, stealing half of the robbed player's next score |
| The Crop Circles | No scoring, nothing tracked |

### Sold separately

| Expansion | What the app does |
|-----------|-------------------|
| 4. Towers & Thieves (2025) | Watchmen counter, Thief tile popup, stolen tile, end bonus |

## How to use

1. Add 2 or more players, pick a colour for each, tick the expansions you're playing, then click **Start Game**.
2. Choose the **Road board** or **Photo board** with the button above the board. Both are ready to use, and **Hide board** gives the cards more room.
3. **Tap a player's card** to open their score popup. Key in the points on the keypad, tap where they came from (City, Road and so on), then tap **Add**. Use **−** beside the points for deductions, or the **Helper** button, which opens its own popup, to work a value out. With Mage or Witch selected in the helper, **Use this value** keeps the breakdown: the base points go to City or Road and the Mage/Witch change goes to its own source (a Witch reduction is negative).
4. Adjust Cloth, Barrels, Wheat and Gold with the − / + buttons on the popup's second tab as they are collected. The popup stays open so you can change several things at once.
5. **Towers & Thieves only:** tap **+** beside **Watchmen on towers** (second tab of the player's popup) when a watchman is placed. When a thief tile turns up, tap **Thief tile drawn** above the player cards.
6. Use **Place Robber** on the second tab of the player's popup to attach a robber to an opponent. A second popup asks who to rob, and you tap their name. Use **Recall** if you place one in error. The popup also warns you if someone's Robber is on that player.
7. At the end of the game, open the **⋯** menu and tap **Final Scoring**. The confirmation lists the bonuses that will be added.
8. Enter any remaining end-game points (fields, unfinished features), then tap **All points added: show the winner**. Adding more points afterwards reopens the scoring.
9. **Messengers only:** when a score stops a piece on a free dark space, tap **Yes** if it is that player's turn. In the tile popup, pick the tile drawn (or **Take 2 points instead**) and which piece moves. Close it with ✕ to do it later using **Resolve tile** on the banner.
10. **Several features in one turn:** enter each feature with **+ Queue** in the popup (for example City 8, then Road 2), then tap **Apply queue** to score them together (with Messengers, one piece moves by the total). A queued score also shows above the player cards so it can't be forgotten. Each feature is still credited to its own source.
11. **Messengers only, choosing the piece:** choose **Auto** beside Meeple and Messenger to move whichever piece reaches a free dark space. If both or neither would, the Messenger moves on 5, 10, 15 and so on, and the Meeple for everything else. Tap Meeple or Messenger to choose yourself.

## Scoring rules used

- **Trade goods:** 10 points to the player with the most Cloth, 10 for Barrels and 10 for Wheat. Tied players each get the 10. Nothing is awarded if nobody holds any.
- **Gold bars:** 1-3 bars score 1 point each, 4-6 score 2 each, 7-9 score 3 each, 10+ score 4 each.
- **Towers & Thieves (2025 edition):** when a thief tile is drawn, each watchman scores the number on it plus the stolen tile's number, if there is one. With no watchmen out, the tile becomes the stolen tile. A player whose watchman is replaced by someone else scores 2. At Final Scoring, each watchman still on a tower scores 5 plus the stolen tile's number. The older expansion, The Tower, has different rules and isn't supported.
- **Robbers (house rule):** a robber follows a player, not a piece. It steals half of that player's next score (rounded up) whichever piece they move, then returns to its owner. The official rules tie a robber to a piece, so this is simpler to track. At Final Scoring, a robber still on the board scores 3 points for its owner (shown under Other) and returns to their supply.
- **Dark spaces (Messengers only):** a Message tile is drawn only when your piece stops on a dark space (every 5th space) with no other piece on it, including your own other piece. The app checks the space (scores 5 and 55 share one) and asks whether it is your turn. A popup then resolves the tile: pick which of the 8 it is, or take 2 points instead. If those points reach another free dark space, you draw a second tile (no third). Points stolen by a Robber never draw a tile.
- **Message tiles:** one per turn, plus a second if the first tile's points reach another free dark space. Each tile can be swapped for 2 points. Road, city, monastery and single-feature tiles need the points typed in; coats of arms, knights and farmers are worked out from a count. Use your own tiles and pick the one drawn, or choose **App shuffles & draws** when setting up the game: the 8 tiles are shuffled each game, drawn from the top and returned to the bottom. If a tile would score nothing, you take the 2 points (tile 8 can still just return a meeple).
- **Auto-pick piece (optional):** picks the piece that would land on a free dark space. If both or neither would, a multiple of 5 moves the Messenger and any other score moves the Meeple. It does not know whose turn it is.
- **Mage:** adds 1 point per tile in the city or road (pennants don't count). Applies to unfinished features at the end of the game too.
- **Witch:** halves the feature's total, rounded up, after any Cathedral or Inn bonus has been added.

## Fork and host your own

**Optional:** you don't need this to use the app. You're welcome to fork this repo and run your own copy, or simply pull this and get the latest updates as they occur.

1. Click **Fork** at the top right of this repo.
2. In your fork, go to **Settings → Pages**, set the source to the `main` branch and `/ (root)` folder, then click **Save**.
3. After a minute or two your copy is live at `https://YOUR-USERNAME.github.io/carcassonne-scorer/`.
4. **Only if you want your own board photo:** replace `board.jpg` with a top-down photo of **your own** scoring board (keep the file name `board.jpg`). Use **Add file → Upload files** and drag it in.
5. If you replaced the photo, open your site, start a game, open the **⋯** menu and click **Calibrate photo board** to mark the 50 spaces on your photo.

Without your own photo, there's nothing to calibrate, as the supplied one is already set up.

> [!IMPORTANT]
> When uploading your own scoring board photo, you must keep the exact file name `board.jpg`. Please only upload images you have the right to use.

## Hosting

**Optional:** only for running your own copy. To just use the app, [open the link](https://cooper645.github.io/carcassonne-scorer/).

### Option A: GitHub Pages (no server needed)

1. Go to **Settings → Pages**.
2. Set the source to the `main` branch and the `/ (root)` folder, then click **Save**.
3. The site will be live at `https://YOUR-USERNAME.github.io/carcassonne-scorer/` after a minute or two.

### Option B: Self-host with Docker

There's a ready-made image, so you don't need to download the code. It runs on Intel/AMD and ARM (such as a Raspberry Pi).

1. Make a folder and save this in it as `docker-compose.yml`:

```yaml
services:
  carcassonne-scorer:
    image: ghcr.io/cooper645/carcassonne-scorer:latest
    container_name: carcassonne-scorer
    restart: unless-stopped
    ports:
      - "8085:80"
```

2. In that folder, start it:

```bash
docker compose up -d
```

3. Open `http://YOUR-SERVER-IP:8085`.

To use a photo of your own scoring board, put `board.jpg` in the same folder and add this to the end of the file, level with `ports:`

```yaml
    volumes:
      - ./board.jpg:/usr/share/nginx/html/board.jpg:ro
```

### Option C: Proxmox VE

Paste this into the shell of your Proxmox **host** (select the node, then **Shell**):

```bash
bash -c "$(wget -qO- https://raw.githubusercontent.com/cooper645/carcassonne-scorer/main/proxmox/install.sh)"
```

It creates a small Alpine container (128 MB memory, 1 GB disk, no Docker), installs the app and shows you the address to open. It lists the settings and asks before creating anything, and it doesn't touch your other containers.

It runs as root, so you may want to [read the script](proxmox/install.sh) first.

To choose your own settings, put them in front, for example:

```bash
CTID=150 STORAGE=local-lvm IP=192.168.1.50/24 GATEWAY=192.168.1.1 bash -c "$(wget -qO- https://raw.githubusercontent.com/cooper645/carcassonne-scorer/main/proxmox/install.sh)"
```

You can also set `CT_NAME`, `BRIDGE`, `VLAN`, `TEMPLATE_STORAGE` and `AUTO_UPDATE=yes`. `YES=1` skips the questions.

To use a photo of your own scoring board, save it in the container as `/root/board.jpg`, then run the update command below.

### Updating

The app tells you when there's a new version, on the new game screen and in the **⋯** menu.

**Proxmox:** run this in the Proxmox shell, with your container's ID. If you chose weekly updates during the install, there's nothing to do.

```bash
pct exec 105 -- update-scorer
```

**Docker:** run this in the folder with your `docker-compose.yml`:

```bash
docker compose pull && docker compose up -d
```

Your games are safe, because they're saved in your browser and not in the container.

- **Automatic updates with Docker:** to update every Monday at 4am, run `crontab -e` and add this line, with your own folder:

```
0 4 * * 1 cd /path/to/carcassonne-scorer && docker compose pull -q && docker compose up -d
```

- **Installed it with `git clone`?** Run `git pull` once to get the new `docker-compose.yml`, then use the command above from then on.
- **GitHub Pages fork?** Open your fork on GitHub and choose **Sync fork**.
- **Stay on one version:** change `latest` to a version number, such as `2.2.0`.

About once a day, a self-hosted copy asks GitHub for the latest version number. It sends nothing about you or your games, though GitHub sees your IP address, as with any website. Turn it off with **Check for updates** in the **⋯** menu.

### Using it offline

1. Open the app once while online, from the home screen icon if you added one. The **Rules** popup shows **✓ App saved for offline use** when it is ready.
2. To have the rulebook too, open **Rules**, download the PDF from the publisher, then tap **Add rulebook (PDF)** and pick it.
3. Do this on each device. Clearing the browser's site data removes both.

Offline mode needs **https** (GitHub Pages is) or `localhost`. A Docker install reached by plain `http://` on your network works as before, but won't open offline until you put it behind https, for example with a reverse proxy.

## Project structure

```
carcassonne-scorer/
├── index.html                 The whole app (HTML, CSS and JavaScript)
├── board.jpg                  Photo of the scoring board used as the track background
├── icon.svg                   App icon (browser tab)
├── icon-192.png               App icon (home screen / install)
├── icon-512.png               App icon (home screen / install)
├── icon-maskable-512.png      App icon (Android adaptive shape)
├── apple-touch-icon.png       App icon (iPhone / iPad home screen)
├── manifest.webmanifest       Lets the site be installed to a home screen or dock
├── sw.js                      Saves the app on the device for offline use
├── almendra-bold.woff2        Lettering for titles and player names
├── almendra-OFL.txt           Licence for that font
├── Dockerfile                 Builds a small Nginx container serving the app
├── proxmox/install.sh         One-line installer for Proxmox VE
├── docker-compose.yml         Runs the ready-made image on port 8085
├── LICENSE                    MIT License
├── README.md                  This file
└── .github/
    ├── workflows/docker.yml   Publishes the Docker image for each release
    ├── FUNDING.yml            Adds the Sponsor button on GitHub
    ├── ISSUE_TEMPLATE/        Templates for bug reports and feature requests
    ├── ACCESSIBILITY.md       Accessibility statement
    ├── CODE_OF_CONDUCT.md     Community standards
    ├── CONTRIBUTING.md        How to contribute
    ├── SECURITY.md            How to report a security issue
    └── pull_request_template.md   Template for pull requests
```

## Support this project

Carcassonne Scorer is free for everyone, with no adverts, and nothing is locked behind a payment. If it's made your game nights easier, you can [buy me a coffee](https://buymeacoffee.com/cooper645). It's appreciated, never expected.

## Notes

- This is an unofficial fan project. It isn't affiliated with or endorsed by Hans im Glück, who publish Carcassonne.
- Game data and board calibration live in your browser's local storage, so they are not shared between devices. Everyone should watch one screen.
- Scoring rules are based on the Big Box rulebook (C3 edition) and the 2025 Towers & Thieves rulebook, and may differ slightly from older versions. Robbers are played as a house rule, as described above.
- **Official rules:** if a ruling needs checking during play, the publisher hosts the [Big Box rulebook (PDF)](https://www.hans-im-glueck.de/wp-content/uploads/2023/06/Carc-Big-Box_Rulebook_EN-komprimiert.pdf-komprimiert_1.pdf) this scorer's Message tiles and trade goods follow (also linked in the app footer). The [Towers & Thieves rules (PDF)](https://www.hans-im-glueck.de/wp-content/uploads/2025/11/CC_ERW_4_2025_rules_EN.pdf) are there too. The rulebook is the publisher's copyright, so it is not included in this repository. Other editions differ, so check it matches the one in your box.

> [!WARNING]
> Clearing your browser's site data will delete active games and wipe your saved board calibration.

> [!TIP]
> Using your own board photo? To share a single calibration across multiple devices, open the **⋯** menu, click **Copy board positions** and paste the output into `BAKED_SPOTS` near the top of the script in `index.html`. Set `BAKED_SIZE` below it to your photo's width and height in pixels.
