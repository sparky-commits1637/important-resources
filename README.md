# important-resources

Large model packs and dependency files for the [OpenUtau Mobile mod](https://github.com/sparky-commits1637/OpenUtauMobile).
They are too big for the app itself or the repo, so they are published as **release assets**, not as files in the code.

> **Download from the [Releases page](../../releases)**, not from the file list on this page. The code view only holds
> this documentation.

> **Vibe-coded with AI.** The additions in the app (and this page) were written with [Claude](https://claude.com/claude-code)
> and directed by sparky-commits1637. The models were not made by Claude. Credit goes to each model's original authors, below.

## How to install a pack in the app

The packs are `.oudep` files (a zip archive that contains an `oudep.yaml` describing the package).

1. Download the `.oudep` file from the release to your phone.
2. In the app, open the **dependency manager** and choose **Install from file**.
3. Pick the `.oudep` file. The app reads `oudep.yaml`, installs the package under its `id` and shows it in the **Installed** tab.
4. The feature that needs the pack (for example Note extraction) then sees it. A feature whose pack is missing shows a
   "missing model" message instead.

To remove a pack, uninstall it from the same screen.

If installing fails with "Missing oudep.yaml" or "Invalid package id", the file is not a valid `.oudep` (or the download was
cut short). Download it again and compare the SHA-256 with the value in the release notes (see *Checking a download*).

## What's here

Fill in the table when you publish a release. One row per file.

| File | What it is | Used for | Size | Original author / license |
| --- | --- | --- | --- | --- |
| `game-….oudep` | Retrained GAME note-extraction model | Editor → audio clip → Note extraction | ~300 MB | GAME by [openvpi](https://github.com/openvpi/GAME); retrained by sparky-commits1637 — check the license before sharing |
| `moonshine-….oudep` | Moonshine speech recognition | Writes lyrics onto notes extracted from audio | _fill in_ | Moonshine AI — check the license |
| `talkloid_pitch.onnx` (11.9 MB) | TalkLoid speech pitch model | Pitch curve after note extraction | 11.9 MB | sparky-commits1637 — check the license |

Notes:
- TalkLoid is described in the app's patch notes as bundled inside the app (`Assets/Models`). If it is bundled, it does not need to be
  published here. Only list it if you want people to have the raw file.
- The exact file names, `oudep.yaml` ids and versions are not written here because they depend on how you packaged the files. Copy them from
  the real files.

## Checking a download

Each release lists a SHA-256 for every file. To generate the list for the files you are about to upload, run
`tools/make-checksums.sh` in the folder that holds them (works on Linux, macOS and Git Bash on Windows):

```bash
bash tools/make-checksums.sh /path/to/folder-with-the-files
```

To check a download on a computer: `sha256sum file.oudep` (Linux / Git Bash) or `shasum -a 256 file.oudep` (macOS).
Compare the result with the release notes. If they differ, download again.

## Credits and licenses

Each model keeps the license of its original authors. Before re-publishing one here, make sure its license allows redistribution.
When it does not, link to the original source in the table above instead of attaching the file.

- GAME — openvpi
- Moonshine — Moonshine AI
- wav2vec 2.0 — Meta AI
- TalkLoid and the retrained GAME model — sparky-commits1637
