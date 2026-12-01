## Model packs (v1)

Dependency packs for [OpenUtau Mobile (sparky-commits1637 fork)](https://github.com/sparky-commits1637/OpenUtauMobile).
These are **not** app updates. Install them in the app: **dependency manager → Install from file**.

### Files

| Package id | Version | What it is | Needed for |
| --- | --- | --- | --- |
| `autopitchcurve` | 1.3 | AutoPitch Curve model | Auto pitch |
| `game` | 1.0.3-medium-talkloid-step6000 | GAME fine-tuned on speech | Note extraction from audio |
| `moonshine-tiny` | 1.0 | Moonshine tiny speech recognition (English) | Lyrics on extracted notes |
| `wav2vec2` | 1.0 | wav2vec2 CTC aligner (ONNX) | Syllable timing for lyrics |

### Checksums (SHA-256)

Paste the output of `bash tools/make-checksums.sh <folder>` here.

### Credits

- UtauV (auto pitch) — emeraldsingers
- GAME — [openvpi](https://github.com/openvpi/GAME); speech fine-tune by sparky-commits1637
- Moonshine — Moonshine AI
- wav2vec 2.0 — Meta AI

> Vibe-coded with AI: the app additions were written by Claude (Anthropic), directed by sparky-commits1637.
> Packs are provided as is; please report problems on the issues page.
