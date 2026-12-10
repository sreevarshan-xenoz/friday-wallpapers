# FRIDAY wallpapers

Wallpapers for [FRIDAY](https://github.com/sreevarshan-xenoz/project-friday) and FRIDAY OS. FRIDAY reads `manifest.json` from this repository's `main` branch, so a wallpaper added here reaches FRIDAY without a FRIDAY release.

```sh
friday wallpaper pack list            # the packs here, and how many in each
friday wallpaper pack add pop         # download a whole pack
friday wallpaper get pop/rooftop-dusk # download one wallpaper by name
```

FRIDAY downloads only the files `manifest.json` lists and refuses any file whose sha256 doesn't match. Nothing is downloaded until you ask.

## Packs

| Pack | What it is |
|---|---|
| `pop` | 203 soft pastel anime-style illustrations for the FRIDAY Pop look. Original characters, AI-made with Google Flow (Nano Banana). |

## Layout

```
packs/<pack>/<name>.jpg     3840x2160 JPG
manifest.json               every file: pack, name, path, sha256, bytes, width, height, tags
tools/add.sh                rebuilds manifest.json from packs/
```

To add a wallpaper, put it in `packs/<pack>/`, run `bash tools/add.sh`, and commit both.

## Licence

[CC0 1.0](LICENSE): public domain. Use them for anything, no credit needed.
