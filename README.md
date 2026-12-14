# Grand Line Idle — expanded character catalogue

A browser-based One Piece fan game for GitHub Pages.

## Character catalogue
- Loads the named canon characters appearing in the TV anime, anime-only TV characters, and named characters exclusive to the theatrical One Piece movies.
- Excludes game-, novel-, stage-show- and live-action-only characters.
- Uses a public fan-maintained One Piece API when online. The catalogue is loaded in pages and merged by character name.
- Includes a small built-in starter roster as an offline fallback. The complete catalogue requires an internet connection on first load.
- Character names and catalogue metadata are used; no official character artwork is bundled. Power ratings and rarity tiers are fan-game estimates, not official rankings.

The database is community-maintained and may not be perfectly exhaustive or current. The One Piece anime and franchise continue to add characters, so the catalogue can change as the upstream database is updated.

## Game features
- Roll and collect characters across nine strength-based rarities: Common, Rare, Epic, Legendary, Secret, Mythical, Divine, Transcendent and Ultra Rare.
- Every character has a fan-estimated power rating from 1 to 100,000; index filters are grouped by rarity and ordered by power. Divine, Transcendent and Ultra Rare have extremely low roll odds.
- Storage starts at 50 spaces and has no maximum; each upgrade adds 10 spaces. The first storage upgrade costs 1,000,000 Berries and each later upgrade costs 2.5× more.
- Sell any owned character for 25% of its current per-second income; selling removes it from the collection and earning crew.
- Upgrades sit beside the player stats and roll area. Upgrade luck, earning-crew slots (starting at 3 and capped at 13), income and storage. Each roll costs exactly 1,000 Berries.
- Character discovery index, search, filters and sorting.
- Distinct animated reveals only for Divine, Transcendent and Ultra Rare rolls. Ten increasingly difficult bosses include Imu at 1,000,000 required power; each boss has a five-minute cooldown after victory.
- Rebirth resets Berries, characters, storage, upgrades, quests and boss progress. Your saved player name remains, and only permanent luck increases (+0.10× per rebirth).
- Daily rewards and quests.
- A saved player display name, browser autosave and up to 8 hours of offline earnings. A timed luck event occurs every two hours for five minutes, alternating between 2× and 5× luck.

## Run locally
Open `index.html` in a modern browser. The character catalogue needs internet access; the built-in starter roster works offline.

## Publish with GitHub Pages
1. Create a GitHub repository.
2. Upload `index.html`, `style.css`, `game.js` and `README.md` to the repository root.
3. Open **Settings → Pages**.
4. Choose **Deploy from a branch**, select `main` and `/(root)`, then save.

## Save data
The player display name and game progress are stored in this browser's `localStorage`; there is no password-based account or cloud sync, so saves do not transfer between devices or browsers.

## Data source and attribution
Character catalogue source: [One Piece API](https://www.onepieceapi.com/), a fan-maintained, open-source database. This game uses the API's character names and metadata. Availability and completeness depend on that service.

This is a fan-made, non-commercial project and is not affiliated with or endorsed by Eiichiro Oda, Shueisha, Toei Animation, or other rights holders.

## Main menu, save codes and leaderboards
- The game opens to a main menu with New Game, Load Browser Save, Load with Save Code, and Leaderboards.
- Use **Save Game** while playing to create a portable save code. Copy it and keep it somewhere safe; paste it into **Load with Save Code** to restore that game on this or another browser/device.
- Save codes contain the full game state. Anyone who has the code can load that save, so do not share it publicly if you want to keep the save private.
- The leaderboard tracks the best money, earning-crew power, and income scores in the current browser. It is local-only; a true shared online leaderboard requires a hosted backend/database and player identity service, which GitHub Pages alone does not provide.


## Latest update: tutorial, portraits and collection controls

- The main menu now offers **Continue Game** when a browser save exists, so opening the menu does not force a new game.
- A first-voyage tutorial appears after creating a new game. It can be skipped or replayed from the collection area.
- Multi-sell has a selection mode: click character cards to select or deselect them, then use **Sell selected**. Equipped characters must be unequipped before selection.
- The Character Index starts on Common and offers rarity buttons only; the All category has been removed.
- Discovering a character for the first time grants Berries equal to 5% of its power rating. Additional discovery milestones grant bonuses at 10, 25, 50 and 100 unique characters.
- Character cards use portrait URLs supplied by the One Piece API when available. If an image is unavailable or the game is offline, a stylised icon portrait is shown instead. The API catalogue requires an internet connection.

## Online accounts, cloud saves and worldwide leaderboard
This build includes optional Supabase authentication, cloud saves and a shared leaderboard. The game still keeps a browser-local save as a fallback.

### One-time setup
1. Create a Supabase project at [supabase.com](https://supabase.com/).
2. In the Supabase dashboard, open **Project Settings → API** and copy the **Project URL** and **anon/public key**. Never use the `service_role` key in a website.
3. Open `supabase-config.js` and replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY` with those values.
4. In Supabase, open **SQL Editor → New query**. Copy all of `SETUP-ONLINE.sql` into the editor and run it. This creates the save and leaderboard tables and enables Row Level Security policies.
5. In **Authentication → URL Configuration**, add your GitHub Pages website URL to the allowed redirect/site URLs. For example, `https://YOUR-USERNAME.github.io/YOUR-REPOSITORY/`.
6. Upload all game files, including `supabase-config.js` and `SETUP-ONLINE.sql`, to the GitHub repository and let GitHub Pages publish the site.
7. Open the game, choose **Online account / Cloud save**, create an account, and confirm the email if Supabase asks. Sign in. Your current game will upload when you save; use **Load cloud save** on another device.

### Important notes
- Supabase's browser anon/public key is intended to be visible in a website. Database security comes from the Row Level Security policies in the SQL script. Never publish a `service_role` key.
- The leaderboard shows usernames and game scores publicly. It does not show email addresses or save contents. Choose a username that does not reveal personal information.
- The browser game currently calculates scores on the player's device. This first online leaderboard is suitable for friendly competition, but it is not cheat-proof: a technically skilled player could alter browser data and submit inflated scores. A fully competitive leaderboard needs server-side game validation and server-authoritative progression.
- Do not share your account password or save codes. Cloud accounts use email/password through Supabase Auth; ChatGPT does not receive or store those credentials.
- If cloud sync is not configured or available, local browser saves continue to work.
