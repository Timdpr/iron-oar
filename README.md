# Iron Oar

A standalone training log for the three-session kettlebell and rowing plan (Heavy, Engine, Power, plus an optional Easy day). It is a static web app: no build step, no server-side code, no dependencies.

## Files

- `index.html` is the whole app (markup, styles and script).
- `manifest.webmanifest` and `icons/` make it installable.
- `fonts/` holds the two typefaces, so the page loads nothing from other sites.
- `sw.js` caches the app so it opens offline.
- `serve.sh` runs it locally for development.

## Run it locally

```sh
./serve.sh
```

Then open http://localhost:8377 in Chrome. It must be served this way: opening `index.html` as a file will not install or cache.

## Host it (GitHub Pages)

```sh
git init -b main
git add .
git commit -m "Iron Oar"
gh repo create iron-oar --public --source=. --push
gh api -X POST repos/{owner}/iron-oar/pages -f "source[branch]=main" -f "source[path]=/"
```

After a minute or two the app is at `https://<your-username>.github.io/iron-oar/`. The last command can also be done in the repo's Settings, under Pages: deploy from the `main` branch, root folder.

This copy has its own address, `https://iron.timdpr.com/`, set by the `CNAME` file and a DNS record (`iron` as a CNAME for `<your-username>.github.io`). A separate address keeps its log apart from everything else on the main domain.

The address is public, but it only serves the app. Your log never leaves your devices.

## Install it

- **Mac (Chrome):** open the hosted address, then use the install icon in the address bar, or the three-dot menu, Cast, save and share, Install.
- **Android (Chrome):** open the hosted address, then three-dot menu, Add to Home screen, Install.

Use the hosted address on both. Each address keeps its own log, so `localhost` and the hosted site do not share data.

## Your data

The log is stored in the browser on each device. To keep a second copy:

- **Plan tab, Your data, Choose backup file.** In Chrome the app rewrites that file after every change. Save it in `backup/` in this folder, which Git ignores. Chrome may ask you to reconnect the file after a restart; the header shows "Backup file paused" when it does.
- **Export log** downloads the log as JSON. **Import log** merges a file in and never removes anything.

To move the log between devices before sync exists: Export on one, Import on the other.

## Updating

Edit the files, bump `VERSION` in `sw.js`, commit and push. Installed copies pick up the new version the next time they open while online.

## Later: sync

The log is an append-only list of entries with unique ids, so syncing is a merge of two lists. The hooks are `events()`, `mergeEvents()` and `saveEvent()` in `index.html`.
