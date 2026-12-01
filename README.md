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

Package ids and versions below are what the app's dependency manager shows once installed. The `.oudep` file names are not
listed because I haven't seen the files; put the real names in the release.

| Package id | Version | What it is | Used for | Original author / license |
| --- | --- | --- | --- | --- |
| `autopitchcurve` | 1.3 | AutoPitch Curve model | Auto pitch (pitch curve generator) | UtauV by emeraldsingers (see the app's About page); check the license |
| `game` | 1.0.3-medium-talkloid-step6000 | GAME fine-tuned on speech (step 6000) | Editor → audio clip → Note extraction | GAME by [openvpi](https://github.com/openvpi/GAME); fine-tuned by sparky-commits1637; check the license |
| `moonshine-tiny` | 1.0 | Moonshine tiny speech recognition models (English) | Writes lyrics onto notes extracted from audio | Moonshine AI; check the license |
| `wav2vec2` | 1.0 | wav2vec2 CTC aligner (ONNX) | Aligns lyrics to the moment each syllable is sung | wav2vec 2.0 by Meta AI; check the license |

Not listed here: `pc_nsf_hifigan_44.1k_hop512_128bin_2025.02` (a vocoder). It is not part of this set.

Notes:
- TalkLoid, the speech pitch model, is described in the app's patch notes as bundled inside the app, so it doesn't need to be published here.
- Pack ids come from each file's `oudep.yaml`. If you rename a file, keep the id inside it unchanged, because the app installs by id.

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

- UtauV (auto pitch) — emeraldsingers
- GAME — openvpi; the speech fine-tune — sparky-commits1637
- Moonshine — Moonshine AI
- wav2vec 2.0 — Meta AI
