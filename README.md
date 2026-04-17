# Limited Claude Oracle

A Magic: The Gathering limited (Draft & Sealed) knowledge base designed to work with Claude as your coach. Paste a deck list, get structured feedback on card quality, archetype fit, mana curve, synergies, and suggested improvements.

## Usage

Open this folder in Claude Code and paste your sealed pool or draft deck. Claude will load the relevant set data and provide analysis.

## Project structure

```
sets/<set-name>/          # Structured analysis per set
  overview.md             # Mechanics, format speed, key themes
  archetypes.md           # All 10 color pair archetypes with tier ratings
  strategy.md             # Draft pick priorities and sealed building tips
  traps.md                # Cards that look better than they are
  cards/                  # Per-color card ratings and notes
sources/<set-name>/       # Raw ingested material (transcripts, articles, card data)
scripts/                  # Utility scripts (e.g. Scryfall card fetcher)
```

## Adding a new set

### 1. Fetch card data from Scryfall

```sh
ruby scripts/fetch_scryfall.rb <set_code> sources/<set-name>/
# e.g. ruby scripts/fetch_scryfall.rb sos sources/secrets-of-strixhaven/
```

This saves per-color JSON files with official card data (names, costs, types, oracle text).

### 2. Gather source material

The best source material is expert limited reviews. A typical workflow:

1. Find a set review video on YouTube (e.g. from Lords of Limited, Limited Resources, Nizzahon).
2. Use Gemini to transcribe it -- paste the YouTube URL and ask for a full transcription.
3. Save the transcript to `sources/<set-name>/` (e.g. `video_transcript_summary.md`).
4. Repeat for written articles, tier lists, or other reviews.

### 3. Generate set analysis

Ask Claude to read the source material and Scryfall data, then produce the set files:

```
Read the sources in sources/<set-name>/ and generate the set analysis files:
- sets/<set-name>/overview.md
- sets/<set-name>/archetypes.md
- sets/<set-name>/strategy.md
- sets/<set-name>/traps.md
- sets/<set-name>/cards/ (one file per color: white.md, blue.md, black.md, red.md, green.md, multicolor.md, colorless.md, mystical-archive.md if applicable)
```

The more source material you provide, the better the ratings and analysis will be.
