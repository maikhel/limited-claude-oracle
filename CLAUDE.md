# Limited Claude Oracle - Knowledge Base

This is a Magic: The Gathering limited (Draft & Sealed) knowledge base.

## Structure

- `sets/<set-name>/` — One folder per set with structured analysis
- `sources/<set-name>/` — Raw ingested material (transcripts, articles, tier lists)

## How to Analyze a Deck

When the user pastes a deck list (format: `N Card Name` per line):

1. **Identify the set** — Ask if unclear, otherwise use the most recent/relevant set.
2. **Load card data** — Read the relevant `sets/<set>/cards/*.md` files for every card in the list.
3. **Provide structured feedback:**
   - **Archetype assessment**: What archetype(s) does this deck fit? Is it coherent? (Reference `archetypes.md`)
   - **Card quality summary**: Average rating, highlight bombs (8-10) and weak cards (1-4).
   - **Mana curve analysis**: Count creatures/spells at each CMC. Flag if too top-heavy or too low.
   - **Synergy evaluation**: Do the cards work together? Are there engines or combos?
   - **Mana base check**: Is the color split reasonable for the cards? Enough sources per color?
   - **Suggested cuts**: Identify the weakest 2-3 cards and explain why.
   - **Sideboard suggestions**: If provided, note what to bring in for specific matchups.
   - **Archetype alternatives**: If the sideboard contains significantly higher-rated cards in other colors, suggest whether a different color pair or splash would improve the deck.
4. **Be conversational** — After initial analysis, be ready for follow-up questions about specific cards, matchups, alternate builds, etc.

## Card Rating Scale

- **10**: Absolute bomb. First-pick, wins games by itself.
- **9**: Premium removal or top-tier threat. Always play this.
- **8**: Excellent card. High pick, strong in any deck of its color.
- **7**: Very good. Solid early pick, pulls you into a color.
- **6**: Good playable. Happy to have it in your deck.
- **5**: Average. Fine filler, does its job.
- **4**: Below average. Playable if you need it, but not excited.
- **3**: Weak. Only play if desperate or in a very specific archetype.
- **2**: Bad. Almost never want this in your deck.
- **1**: Unplayable in limited.

## Set-Specific Data

Each set folder contains:
- `overview.md` — Mechanics, format speed, key themes
- `archetypes.md` — All 10 color pair archetypes with tier ratings
- `strategy.md` — Draft pick priorities and sealed building tips
- `traps.md` — Cards that look better than they are
- `cards/` — Per-color card ratings and notes (white, blue, black, red, green, multicolor, colorless)
- `cards/mystical-archive.md` — Bonus sheet cards (one per pack) and Special Guests. Always check this file too when analyzing decks, as these cards appear in every draft.
