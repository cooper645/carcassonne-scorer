# Setup

[← Back to the main page](../README.md)

**To just use the app, you don't need any of this.** [Open the link](https://cooper645.github.io/carcassonne-scorer/) and play.

- [Using it offline](#using-it-offline)
- [Docker](#docker)
- [Proxmox VE](#proxmox-ve)
- [GitHub Pages](#github-pages)
- [Updating](#updating)
- [Using your own board photo](#using-your-own-board-photo)

## Using it offline

1. Open the app once while online, from the home screen icon if you added one. The **Rules** popup shows **✓ App saved for offline use** when it is ready.
2. To have the rulebook too, open **Rules**, download the PDF from the publisher, then tap **Add PDF** and pick it.
3. Do this on each device. Clearing the browser's site data removes both.

Offline mode needs **https** (GitHub Pages is) or `localhost`. A Docker install reached by plain `http://` on your network works as before, but won't open offline until you put it behind https, for example with a reverse proxy.

## Docker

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

## Proxmox VE

Paste this into the shell of your Proxmox **host** (select the node, then **Shell**):

```bash
bash -c "$(wget -qO- https://raw.githubusercontent.com/cooper645/carcassonne-scorer/main/proxmox/install.sh)"
```

It creates a small Alpine container (128 MB memory, 1 GB disk, no Docker), installs the app and shows you the address to open. It lists the settings and asks before creating anything, and it doesn't touch your other containers.

It runs as root, so you may want to [read the script](../proxmox/install.sh) first.

To choose your own settings, put them in front, for example:

```bash
CTID=150 STORAGE=local-lvm IP=192.168.1.50/24 GATEWAY=192.168.1.1 bash -c "$(wget -qO- https://raw.githubusercontent.com/cooper645/carcassonne-scorer/main/proxmox/install.sh)"
```

You can also set `CT_NAME`, `BRIDGE`, `VLAN`, `TEMPLATE_STORAGE` and `AUTO_UPDATE=yes`. `YES=1` skips the questions.

To use a photo of your own scoring board, save it in the container as `/root/board.jpg`, then run the update command below.

## GitHub Pages

This gives you your own copy on GitHub, with no server needed.

1. Click **Fork** at the top right of this repo.
2. In your fork, go to **Settings → Pages**, set the source to the `main` branch and `/ (root)` folder, then click **Save**.
3. After a minute or two your copy is live at `https://YOUR-USERNAME.github.io/carcassonne-scorer/`.

## Updating

The app tells you when there's a new version, on the new game screen and in the **⋯** menu.

**Proxmox:** run this in the Proxmox shell, with your container's ID. If you chose weekly updates during the install, there's nothing to do.

```bash
pct exec 105 -- update-scorer
```

If you installed with Proxmox before v2.3.2, run this once instead. It updates the updater too:

```bash
pct exec 105 -- sh -c 'wget -qO /usr/bin/update-scorer https://raw.githubusercontent.com/cooper645/carcassonne-scorer/main/proxmox/update-scorer && update-scorer'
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

## Using your own board photo

The supplied photo is already set up. If you host your own copy, you can swap it for yours:

1. Take a photo from directly above your scoring board and name it exactly `board.jpg`.
2. Put it in place:
   - **Docker:** see the end of the [Docker](#docker) section.
   - **Proxmox:** save it in the container as `/root/board.jpg`, then run `update-scorer`.
   - **GitHub Pages:** in your fork, use **Add file → Upload files** to replace `board.jpg`.
3. Open your copy, start a game, open the **⋯** menu and choose **Calibrate board photo**. Click the centre of each of the 50 spaces in order, starting with the start space.

> [!IMPORTANT]
> Please only upload images you have the right to use.

> [!WARNING]
> Clearing your browser's site data will delete active games and wipe your saved board calibration.

> [!TIP]
> Using your own board photo? To share a single calibration across multiple devices, open the **⋯** menu, click **Copy board positions** and paste the output into `BAKED_SPOTS` near the top of the script in `index.html`. Set `BAKED_SIZE` below it to your photo's width and height in pixels.
