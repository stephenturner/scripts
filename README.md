# scripts

Small command-line utilities I use, plus a few [Raycast](https://www.raycast.com) scripts.

## Utilities

| Script | What it does |
| --- | --- |
| `audio2mp3` | Re-encodes spoken audio (m4b, mp3, ...) as mono mp3s with the cover art, chapters and tags kept, written as `<name>_.mp3` (`audio2mp3 *.m4b`) |
| `body` | Runs a command on everything except the first line (e.g. `echo -e "header\n3\n1" \| body sort`) |
| `copy` | Copies stdin to the system clipboard |
| `csv2md` | Copies a CSV to the clipboard as a Markdown table for pasting into GitHub; `-f` writes it beside the CSV as `<file>.csv.md` instead |
| `denote` | Copies a .pptx to `_.pptx` with all speaker notes stripped, everything else untouched |
| `extract` | Unpacks any archive (zip, tar.gz, rar, 7z, ...) based on its extension |
| `fixms` | Fixes Windows (CRLF) and classic Mac (CR) line endings in place |
| `getpod` | Downloads a video's audio as an mp3 with chapters and cover art, at podcast-grade bitrate |
| `header` | Prints a delimited file's header row, one numbered column per line (`header samples.csv`) |
| `line` | Prints one numbered line of a file or stdin (e.g. `line 3 notes.txt`) |
| `mkcountdown` | Creates a small .mp4 file with a countdown timer ending in an audible beep. |
| `mkindex` | Prints HTML linking every file under the current directory (`mkindex > index.html`) |
| `mksh` | Scaffolds a new executable shell script and opens it in `$EDITOR` |
| `nato` | Spells its arguments out in the NATO phonetic alphabet |
| `pasta` | Prints the system clipboard's contents |
| `pastas` | Watches the clipboard and prints each new value as it's copied |
| `path` | Prints the full path of its arguments |
| `pdf2img` | Renders each page of a PDF to a 300 dpi JPEG in a `<file>.pdf.images/` folder (`pdf2img slides.pdf`) |
| `peek` | Lines up a CSV or TSV into readable columns and pages through it with long lines cut off |
| `rename` | Renames files with a Perl expression (Robin Barker's `rename`) |
| `serve` | Serves a directory on localhost only and opens it in the browser (`serve site/ 9000`; defaults to the current directory on port 8000) |
| `trash` | Moves files to the trash instead of deleting them permanently |
| `vid2gif` | Converts a short video into a looping gif at low, medium or high quality (`vid2gif clip.mp4 high`); warns past 10 seconds and refuses past 20 |
| `vid2mp3` | Extracts mono, podcast-quality mp3 audio from video files (`vid2mp3 *.mp4`) |
| `vidstitch` | Joins an intro, main clip and outro with short crossfades and evens out their volume (`vidstitch intro.mp4 talk.mov outro.mp4 final.mp4`) |
| `ytdl` | Downloads video from YouTube (or anywhere yt-dlp supports) as widely playable h264/m4a mp4; `--subs` embeds English subtitles |

Put this directory on your `PATH`, or symlink individual scripts somewhere that already is.

Most of these need nothing beyond what macOS ships with. `getpod` and `ytdl` need [yt-dlp](https://github.com/yt-dlp/yt-dlp), `audio2mp3`, `vid2mp3`, `vid2gif`, `vidstitch` and `mkcountdown` need [ffmpeg](https://ffmpeg.org), `pdf2img` needs [ImageMagick](https://imagemagick.org) and [Ghostscript](https://www.ghostscript.com) (ImageMagick calls `gs` to read PDFs and fails without it), and `extract` calls `unrar`, `7z` or `cabextract` when it runs into those formats.

## Raycast scripts

The `raycast/` directory has scripts for shortening DOIs, fetching BibTeX from a DOI, stripping tracking parameters off a URL, converting Markdown to RTF, bolding clipboard text with Unicode, replacing curly quotes and dashes with ASCII, counting the words on the clipboard, and saving clipboard text to iCloud Drive for listening to in ElevenReader. They're macOS only. See [raycast/README.md](raycast/README.md) for setup.

## Quick Actions

The `quick-actions/` directory holds Finder Quick Actions, which show up when you right-click a file and choose Quick Actions. `pdf2img.workflow` does the same thing as the `pdf2img` script for the selected PDFs, so it needs ImageMagick and Ghostscript too. `open-in-positron.workflow` opens the selected file or folder in [Positron](https://positron.posit.co/).

Install them by copying, not symlinking, then rebuild the Services cache so Finder sees them without a logout:

```bash
mkdir -p ~/Library/Services && cp -R quick-actions/*.workflow ~/Library/Services/
/System/Library/CoreServices/pbs -update
```

Double-clicking a `.workflow` in Finder also installs it, but the installer moves the bundle into `~/Library/Services` rather than copying it, which deletes it from the repo. If an action still doesn't appear, check that it's ticked in System Settings > Keyboard > Keyboard Shortcuts > Services, or run `killall Finder`.

Automator edits only the installed copy, so after changing one in Automator, copy it back and commit it:

```bash
cp -R ~/Library/Services/<name>.workflow quick-actions/
```
