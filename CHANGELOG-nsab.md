# m3u-tv fork (nsab) changelog

Fork releases are versioned `<upstream version>-nsab.<n>` and published on
`nsabella/m3u-tv`. Installed builds update from that repo's release feed.

## v1.5.0-nsab.1 (2026-12-29)

Rebased on upstream **v1.5.0** (23 upstream commits since 1.4.0). All nsab.7
fork features are retained unchanged; this release mainly brings the upstream
features that landed since the last merge.

### Added
- **Parental controls**: lock chosen live/movie/series categories behind a
  PIN. Locked categories are hidden throughout the app until the PIN is
  entered; managed per device under Settings › Parental controls.
- **Up and Down on live TV**: new opt-in player setting
  (Settings › Playback › Player). Choose "Change channel (Up for next)" or
  "(Down for next)" to zap channels with the D-pad while the player controls
  are hidden — useful on remotes without channel keys. Default is unchanged.
- **Subtitle style panel** with a live preview, and its saved style is applied
  across the native players.
- **Live sports scores** shown over live TV when the editor provides fixtures.
- **M3U Web playback backend** for the web build (upstream 0.3.0 tracks).

### Changed
- **Flutter 3.50.4**: built and tested on the same toolchain upstream CI uses.
- Upstream fixes carried in: queued playback-progress reports per item, HDMI
  surround on macOS, multiview Mute/Unmute, 1.5px rounded borders, tvOS
  sqflite/secure-storage ports, and the Linux libmpv lazy load.

### Fixed
- Editor channel IDs now prefer the provider TVG ID (#1429). Guide mappings
  that were saved by the old generated ID may need a one-time remap.

## v1.4.0-nsab.7 (2026-12-28)

### Added
- **One card per title**: when the provider ships the same movie or series as
  several copies (different source feeds or qualities), the list now shows a
  single card with the clean title. Opening it offers a **Choose a version**
  picker, best copy first; choosing one opens that copy's details page. Cards
  show an "N versions" badge. Favorites and playback stay per copy.

### Changed
- **Clean titles everywhere**: Movies, Series, Home rows, Search and Continue
  Watching display the prefix-free title (`EN - `, `SC - `, `SC-4K - ` … are
  stripped); DVR recordings keep their `DVR - ` names.

### Fixed
- **Pair with Code on bare server addresses**: editor REST POSTs (pairing
  included) now follow HTTP→HTTPS redirects, so pairing works with
  `tv.sabella.qzz.io` entered without `https://`.

## v1.4.0-nsab.6 (2026-12-23)

### Added
- **DVR Recordings tab back**: the DVR library category stays visible in
  Movies and Series alongside the editor's dynamic groups. Recordings are no
  longer classified into dynamic groups, so they stay in their own tab.

### Fixed
- **Popular/Trending tabs reappearing after a restart**: the catalog cache
  now keeps each category's dynamic role, so the rank-only tabs stay hidden
  and the Trending/Popular sorts keep their ranks after the app restarts.

## v1.4.0-nsab.5 (2026-12-23)

### Added
- **Genres filter**: a Genres button beside Sort on the Movies and Series
  screens filters the list by one or more TMDB genres (multi-select, Clear
  All). Localized and synonym spellings are folded together, and the
  selection can be remembered with Filter Persistence.
- **Trending sorts**: the sort menu gained **Trending Today** and **Trending
  This Week** beside **Popular (Default)**. Each ranks the whole list by
  TMDB's trending lists first, then by popularity, then by the provider
  order; Favorites follow the same ranking.

### Changed
- **Dynamic categories open in TMDB order**: a Christmas, Netflix, or other
  editor dynamic category now sorts by that list's own rank instead of the
  provider's order.
- **All Movies / All Series open popularity-first**: the All tabs rank by the
  editor's Popular list, with everything it doesn't rank following in
  provider order.
- **Curated categories as tabs**: when the editor supplies dynamic groups,
  the app shows those plus the Genres filter instead of the provider's own
  groups. Popular and the trending lists are sort options, so their tabs are
  hidden.
- **Compact action buttons on phones**: Sort, Filter and Genres share the
  row evenly; TV and desktop keep the standard sidebar buttons.

### Fixed
- **TV button size**: the phone button sizing no longer leaks into the TV
  sidebar, where the buttons had become oversized.

## v1.4.0-nsab.4 (2026-12-17)

### Added
- **Channel names scroll instead of wrapping**: in the EPG guide, a name too
  long for its column stays on one line and marquees (after a short pause)
  while its row is selected; other rows are ellipsized. Long names are no
  longer cut off by wrapping to a second line.
- **Guide numbers follow the list**: the EPG channel column shows each row's
  position within the current tab — All Channels, Favorites, and every group
  each start at 1 — instead of the provider's channel number.

### Changed
- **Shorter EPG rows**: programme cells now show only the title (the header
  ruler already gives the times; episode details stay in the preview and
  programme details), and TV guide rows are half their previous height. The
  NEW badge moved next to the title so it remains visible.

### Fixed
- **No video on Fire OS 6 / Android 7.1 (API 25)**: the ExoPlayer video layer
  could be composited behind the Flutter UI, playing audio with a black
  screen. It is now raised above the UI layer, matching the mpv backend.

## v1.4.0-nsab.3 (2026-12-14)

### Added
- **Quality badges**: resolution (SD / HD / FHD / 4K tier on live, exact
  `1920×1080` on VOD/series), frame rate, and audio layout (Mono / Stereo /
  5.1 / 7.1) shown on the player. Values come from what the player actually
  detects, not provider metadata; for live HLS, where the container declares
  no frame rate, the frame rate is measured a few seconds after playback
  starts.
- **Guide follows the player**: closing the full-screen player selects the
  channel that was playing in the EPG guide (its current programme for live,
  the replayed slot for catchup), switching to the channel's group when the
  row isn't visible. Favourited channels land on the Favorites tab.
- **Back from Search returns to what you were watching**: after backing out of
  the player into Search, a second Back jumps to the last-played content —
  live opens the guide on that channel in its group; a movie or series opens
  its screen on the item's category, scrolled to and focused.
- **The group strip scrolls to programmatic selections**, so returning from the
  player or Search never leaves the selected group hidden off-screen.
- **Hold Back expands the preview full screen** from the guide grid, from the
  group strip, and from the main menu (hold ≥ 0.5 s while the preview is
  playing; a short press behaves as before).

### Fixed
- Short Back did nothing while the guide's channel context menu was open
  (the hold-Back echo guard stamped a shortcut source even when the press was
  refused by the dialog, so the platform Back was dropped as an echo).
- Holding Up/Down in the sidebar group list could jump focus out of the groups
  onto Sort / EPG / Search and stop the list scrolling. The group list is now
  its own d-pad region: the engine scrolls the lazily built list and retries
  instead of leaving it, only handing focus to the actions above at the true
  top.

## v1.4.0-nsab.2 (2026-12-06)

### Added
- **Hold Back to expand the preview full screen**: TiviMate-style gesture in
  the timeline guide. Holding Back while the preview pane is playing opens
  that channel without restarting it; a short Back press is unchanged.
- **Fork-aware versioning and update feed**: releases use the
  `x.y.z-nsab.N` scheme and the in-app updater compares fork releases
  correctly (`nsab.2` vs `nsab.10`, and upstream releases of the same base
  never trigger a downgrade prompt).

### Changed
- Internal: POST-redirect handling and catchup auto-extend moved into their
  own files with unit tests (no behaviour change).

## v1.4.0-nsab.1 (2026-12-05)

First fork release, based on upstream 1.4.0.

### Added
- **In-app self-update** from the fork's GitHub releases, including a
  version-less download for Fire TV's Downloader.
- **Catchup for the currently-airing show**: the show airing right now can be
  replayed from the catchup list and the EPG details sheet, clamped to the
  aired portion. Playback auto-extends as the archive grows until it covers
  the whole show.
- **Household defaults**: 6-hour EPG refresh (instead of 30 minutes), timeline
  guide layout, logo-and-title channel column, and click-to-preview.

### Fixed
- **DVR scheduling failed through an HTTPS proxy**: dart:io drops the body of
  a POST on a redirect, so Xtream POSTs now follow redirects manually,
  replaying method, headers and body (and refusing cross-host hops, since
  credentials live in the query string).
- **Catchup replay showed "Source error"** on Android TV / Fire TV: Media3
  inferred progressive MPEG-TS from the `.ts` URI and parsed the HLS playlist
  as video. Catchup sources now force the HLS MIME type.

### Changed
- The Go-To Channels group is hidden from the category tabs (its channels
  stay in All Channels and Favorites).
- `minSdk` raised to 25 for Fire OS 6 devices; upstream keeps 26.
