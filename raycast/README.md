These are scripts that work well with [Raycast](https://www.raycast.com).

| Script | Raycast command | What it does |
| --- | --- | --- |
| `bold.sh` | Bold Text on Clipboard | Converts clipboard text to bold Unicode characters |
| `clean-url.sh` | Clean URL | Strips tracking params (`utm_*`, `fbclid`, etc.) from a URL on the clipboard |
| `clipboard-to-icloud-text.sh` | Clipboard to iCloud Drive | Saves clipboard text as a dated `.txt` file in `iCloud Drive/Apps/ElevenReader`, named from the first three words of its first line (or an optional title), so it can be opened on an iPhone and shared to ElevenReader |
| `doi-to-short-doi.sh` | DOI to Short DOI | Turns a DOI or doi.org link on the clipboard into a [shortdoi.org](https://shortdoi.org) link |
| `doi-to-bibtex.sh` | DOI to BiBTeX | Fetches the BibTeX record for a DOI or doi.org link on the clipboard |
| `markdown-to-rtf.sh` | Markdown to RTF | Renders clipboard Markdown as RTF, ready to paste into Word or email |
| `unsmart.py` | Unsmart Text | Replaces curly quotes, dashes, ligatures and other Unicode punctuation with plain ASCII |
| `word-count.py` | Word Count | Counts the words and characters of the clipboard, for when there's a limit |

Each one reads the clipboard and writes its result back to the clipboard, except `word-count.py`, which only reports, and `clipboard-to-icloud-text.sh`, which writes a file instead. All are macOS only (`pbpaste`/`pbcopy`), and `markdown-to-rtf.sh` also needs [pandoc](https://pandoc.org).

## Setup

Open Raycast settings (`Cmd+,`), under **Scripts**, and add this directory.

You can then invoke a script by its Raycast command above, or assign it a keyboard shortcut.
