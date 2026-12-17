# Martin — Animated Codex Pet

<p align="center">
  <img src="assets/animations/idle.gif" width="192" alt="Martin idle animation">
</p>

**Martin** is a custom animated pet for Codex Desktop. He is an original, stylized interpretation inspired by the stage persona of British musician **Martyn Jacques**, founder and frontman of **The Tiger Lillies**.

> This is an independent fan-made project. It is not affiliated with, endorsed by, sponsored by, or produced by Martyn Jacques, The Tiger Lillies, their representatives, or OpenAI.

## What Is This?

Martin is designed as a small, painterly theatrical puppet: black bowler hat, white stage makeup with dark eye sockets, waistcoat, and a tiny red accordion. His look blends dark cabaret, eccentricity, and a touch of melancholy clowning.

This repository contains a ready-to-install v2 pet atlas, its manifest, all nine standard animation states, sixteen look directions, installation scripts, preview images, and machine-readable visual QA reports.

## Character Origin and Story

The musician's real first name is spelled **Martyn Jacques**; **Martin** is the pet's project name. Jacques is a British singer, songwriter, and musician who founded The Tiger Lillies in London in 1989. He performs with accordion, piano, and ukulele, and his distinctive falsetto, theatrical makeup, and stagecraft are central to the trio's recognizable aesthetic.

The Tiger Lillies combine dark cabaret, circus music, theatre, and black comedy. Martin is not intended as a literal portrait. Instead, the character translates motifs from Jacques's public stage persona into a compact animated companion: a bowler hat, contrasting makeup, a black-white-red palette, an accordion, and exaggerated cabaret movement.

Sources and further reading:

- [Martyn Jacques — official biography at The Tiger Lillies](https://www.tigerlillies.com/martyn-jaques)
- [Martyn Jacques — Wikipedia](https://en.wikipedia.org/wiki/Martyn_Jacques)
- [The Tiger Lillies — Wikipedia](https://en.wikipedia.org/wiki/The_Tiger_Lillies)
- [The Tiger Lillies — Wikipedia in Russian](https://ru.wikipedia.org/wiki/The_Tiger_Lillies)
- [The Tiger Lillies — official website](https://www.tigerlillies.com/)

The source photograph used as a visual reference is deliberately not redistributed in this repository. The archive contains only newly created pet artwork and QA materials.

## Gallery

### Complete State Sheet

![Martin contact sheet](assets/contact-sheet.png)

### Look Directions

![Martin look directions](assets/look-directions.png)

### Animations

| Idle | Running right | Running left |
|---|---|---|
| ![Idle](assets/animations/idle.gif) | ![Running right](assets/animations/running-right.gif) | ![Running left](assets/animations/running-left.gif) |

| Waving | Jumping | Failed |
|---|---|---|
| ![Waving](assets/animations/waving.gif) | ![Jumping](assets/animations/jumping.gif) | ![Failed](assets/animations/failed.gif) |

| Waiting | Working | Review |
|---|---|---|
| ![Waiting](assets/animations/waiting.gif) | ![Working](assets/animations/running.gif) | ![Review](assets/animations/review.gif) |

## How It Works

Codex reads the pet definition from `pet/pet.json` and the animation frames from `pet/spritesheet.webp`. The `spriteVersionNumber: 2` value selects the extended eleven-row sprite contract.

```json
{
  "id": "martin",
  "displayName": "Martin",
  "description": "A darkly comic theatrical cabaret pet with bowler hat, black-and-white stage makeup, waistcoat, and a tiny red accordion.",
  "spriteVersionNumber": 2,
  "spritesheetPath": "spritesheet.webp"
}
```

The atlas is `1536 × 2288` pixels: eight columns, eleven rows, and `192 × 208` pixel cells.

| Row | State | Frames used |
|---:|---|---:|
| 0 | Idle + neutral | 6 + neutral |
| 1 | Running right | 8 |
| 2 | Running left | 8 |
| 3 | Waving | 4 |
| 4 | Jumping | 5 |
| 5 | Failed | 8 |
| 6 | Waiting for input | 6 |
| 7 | Active work / processing | 6 |
| 8 | Review | 6 |
| 9 | Look `000°`–`157.5°` | 8 |
| 10 | Look `180°`–`337.5°` | 8 |

Unused cells are transparent. Look directions proceed clockwise in `22.5°` increments; `000°` means looking up, not the neutral pose.

## Installation

OpenAI's public documentation does not currently describe custom pets as a stable public interface. The instructions below target the local Codex Desktop pet format for which this package was built.

### macOS / Linux

Run the following commands from the repository root:

```bash
chmod +x scripts/install.sh
./scripts/install.sh
```

The script installs the pet to `${CODEX_HOME:-$HOME/.codex}/pets/martin`.

### Windows PowerShell

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

If `CODEX_HOME` is not set, the script uses `%USERPROFILE%\.codex`.

### Manual Installation

Create a `pets/martin` directory inside `CODEX_HOME` and copy these two files into it:

```text
<CODEX_HOME>/pets/martin/
├── pet.json
└── spritesheet.webp
```

Both files are available in the [`pet/`](pet/) directory. If Martin does not appear immediately, fully restart Codex Desktop.

## Build Validation

The final package passed the following checks:

- atlas dimensions: `1536 × 2288`;
- grid: `8 × 11`, with `192 × 208` pixel cells;
- `spriteVersionNumber: 2`;
- structural atlas validation: `ok: true`;
- chroma-edge removal with alpha preservation: `ok: true`;
- blind validation of the four cardinal look directions: `ok: true`;
- labeled validation of all sixteen look directions: no errors;
- final visual QA: `pass`.

Machine-readable reports are included in the [`qa/`](qa/) directory.

Checksums for the main files are recorded in [`SHA256SUMS`](SHA256SUMS). From the project root, verify them with:

```bash
shasum -a 256 -c SHA256SUMS
```

## Repository Structure

```text
martin-codex-pet-en/
├── README.md
├── NOTICE.md
├── SHA256SUMS
├── pet/
│   ├── pet.json
│   └── spritesheet.webp
├── assets/
│   ├── contact-sheet.png
│   ├── look-directions.png
│   └── animations/*.gif
├── qa/*.json
└── scripts/
    ├── install.sh
    └── install.ps1
```

## Publishing and Rights

The maintainer confirms that Martyn Jacques authorized the use of his likeness for this character and that the rights holders authorized the use of the reference photographs to create the published artwork. To the best of the maintainer’s knowledge, this use complies with the agreed terms and infringes no copyright, likeness, privacy or other third-party rights. These permissions do not authorize others to reuse the likeness or photographs.

Martin is a fictional fan-art character inspired by Martyn Jacques’s stage persona. His exaggerated expressions and antics are playful inventions. They make no claims about the musician’s private life, conduct or opinions.

The character is intended as a tribute. The project rejects discrimination and aims to avoid ridicule, personal insult or infringement of anyone’s rights. See [the attribution and rights notice](NOTICE.md).

The [MIT License](scripts/LICENSE) covers only the shell and PowerShell installers in `scripts/`. It grants no rights to the character, name, likeness, sprite sheet, previews or other artwork.
