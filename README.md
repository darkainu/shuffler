# shuffler

Shuffles and renames MP3 files in the current folder with a random two-digit prefix, so a USB music player plays them in a random order.

## Usage

```bash
cd /path/to/mp3/folder
/path/to/shuffler.sh
```

Each run first removes any existing two-digit prefix (for example `01_`), then assigns new random prefixes (`01_`, `02_`, ...).

Only files directly in the folder are changed. Subfolders are not touched.

## Requirements

- bash
- GNU coreutils (`shuf`, `find`, `mv`)
