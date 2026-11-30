# video-fixer

[![check](https://github.com/OoSunoO/video-fixer/actions/workflows/check.yml/badge.svg)](https://github.com/OoSunoO/video-fixer/actions/workflows/check.yml)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![platform](https://img.shields.io/badge/platform-macOS-lightgrey.svg)](#known-limitations)

English | [中文](README.zh-CN.md)

Scan a folder of videos, find out which ones are fixable and how, then process them in bulk.

Typical case: a video opens in the player but stutters, or the timeline cannot be scrubbed.

No re-encoding, no quality loss, no uploads, no network.

![demo](demo.gif)

## Install

```bash
brew install ffmpeg fzf python3
git clone https://github.com/OoSunoO/video-fixer.git
cd video-fixer
./vf
```

To run `vf` from anywhere:

```bash
ln -sfn "$(pwd)/vf" ~/bin/vf
```

Nothing to compile, no `pip install`. Delete the folder to uninstall.

## Usage

```bash
./vf
```

Main menu:

```
  Main menu
       Action                  Current
    1) Pick folder             (none)
    2) Rescan                  (not scanned)
    3) Details
    4) Process                 Smart
    5) Batch rename            No rename
    6) Settings
    7) More
    8) Quit
```

Flow: **pick a folder → scan → look at details → process**.

Keys: `↑↓` to move, `Enter` to select, `Esc` to go back. You can also just start typing to search.

### Scanning

Results are grouped by category:

```
Scan results:
  OK                         1 files  nothing to do
  No index / fragmented      1 files  remux fixes it
  Extension mismatch         1 files  rename or remux
  Broken header              1 files  usually unrepairable

No index / fragmented (1):
  · movie-a.mp4  — no index / fragmented
  ...
```

### Processing

| Mode | What it does |
|---|---|
| **Smart** (default) | Fix the extension when it is wrong; remux only when the index is broken |
| Always remux | Fully rebuild every file |

Before starting it asks for the scope:

- everything under current settings
- one category only
- hand-picked files

Progress is shown per file. The summary reports succeeded / failed / skipped, and failures can be retried.

### Batch rename

Three rule types:

| Rule | Description |
|---|---|
| Suggested | Detects junk fragments to strip from names automatically |
| Regex | Your own `sed` expression |
| Template | Uses `{name}`, `{ext}` placeholders |

Order: preview → confirm each → run.

- Conflicts are listed up front, nothing is renamed blind
- A rename log is kept, the whole batch can be undone
- Only filenames change, never file contents
- To tweak individual names, it opens the plan in your editor line by line

### Settings

`6) Settings` covers: which statuses to process, processing mode, where source files go, scan depth, output folder, whether to verify decoding, and the UI language.

## Configuration

Config lives in a `config` file inside the tool folder, and everything is also editable from the menus. All files (config, scan reports, logs, temp files) stay inside the tool folder — nothing is written to `~/.config` or `~/.cache`.

To use it on another machine, copy the whole folder.

## Interface language

The UI follows your system locale and defaults to English. Three ways to set it:

- **Menu**: `6) Settings` → `8) UI language` → 中文 / English / Follow system. It applies immediately, and "Follow system" clears the saved value
- **Per run**: `./vf --lang zh` (or `en`)
- **Config or environment**: `LANG_UI=zh` in the `config` file, or `LANG_UI=zh ./vf`. The environment variable wins over the config file; `--lang` wins over both.

`config` is a machine-written file: every save rewrites it from scratch, so comments and unknown keys are discarded, and values you never set are written back as explicit defaults.

## Safety

- Source files are kept by default; moving or deleting them is an explicit opt-in
- A failed run never touches the source
- Deleting requires typing `DELETE` to confirm
- `Esc` backs out of any step

## Known limitations

- **macOS only** (relies on BSD `stat -f` and BSD `script`)
- **Index problems only.** If the data itself is corrupt, remuxing will not save it
- **Missing headers are unrecoverable** (ffmpeg cannot read the duration)
- **No transcoding** — if you need that, use ffmpeg directly

## Development

```bash
./vf-test     # run the test suite
./vf-check    # syntax + shellcheck + custom rules + i18n self-check + tests
./scripts/make-demo.sh /tmp/vfdemo   # generate fake videos for demos
```

## License

MIT, see [LICENSE](LICENSE).
