# Project

[← Back to the main page](../README.md)

## Files

```
carcassonne-scorer/
├── index.html              The whole app (HTML, CSS and JavaScript)
├── sw.js                   Saves the app on the device for offline use
├── manifest.webmanifest    Lets the site be installed to a home screen or dock
├── board.jpg               Photo of the scoring board
├── assets/                 App icons, plus the font for titles and names (with its licence)
├── docs/                   These guides
├── proxmox/                Proxmox VE installer, and the updater it adds to the container
├── Dockerfile              Builds a small Nginx container serving the app
├── docker-compose.yml      Runs the ready-made image on port 8085
├── LICENSE                 MIT License
├── README.md               The front page
└── .github/                Issue and pull request templates, policies and the Docker build
```

`index.html`, `sw.js`, `manifest.webmanifest` and `board.jpg` need to stay at the top level.

## Releases

1. Set `APP_VERSION` in `index.html` to the new version in the pull request.
2. Merge it. The live site updates within a few minutes.
3. Publish a release with the matching tag, for example `v2.3.2`. This builds the Docker image, and self-hosted copies then show an update notice within about a day.

If the tag and `APP_VERSION` don't match, the Docker build stops and says so.

## Contributing

See [CONTRIBUTING.md](../.github/CONTRIBUTING.md).
