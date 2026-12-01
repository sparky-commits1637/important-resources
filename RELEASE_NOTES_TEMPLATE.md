## Model packs (v1)

Dependency packs for [OpenUtau Mobile (sparky-commits1637 fork)](https://github.com/sparky-commits1637/OpenUtauMobile).
These are **not** app updates. Install them in the app: **dependency manager → Install from file**.

### Files

| File | What it is | Needed for |
| --- | --- | --- |
| `game-….oudep` | Retrained GAME model | Note extraction from audio |
| `moonshine-….oudep` | Moonshine speech recognition | Lyrics on extracted notes |

### Checksums (SHA-256)

Paste the output of `bash tools/make-checksums.sh <folder>` here.

### Credits

- GAME — [openvpi](https://github.com/openvpi/GAME); retrained model by sparky-commits1637
- Moonshine — Moonshine AI

> Vibe-coded with AI: the app additions were written by Claude (Anthropic), directed by sparky-commits1637.
> Packs are provided as is; please report problems on the issues page.
