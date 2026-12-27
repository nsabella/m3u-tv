import 'dart:io';

import 'package:drift/drift.dart';
import 'package:m3u_tv/services/catalog_db/catalog_connection.dart';

part 'catalog_database.g.dart';

/// One row per catalog stream (live channel, VOD item, or series), keyed by
/// `(sourceKey, kind, streamId)`. The full domain payload is kept as [json];
/// the promoted columns exist only so the app can page, sort, filter, and
/// search in SQLite instead of materializing the whole catalog in Dart.
@DataClassName('CatalogItemRow')
@TableIndex(
  name: 'catalog_items_name_sort',
  columns: {#sourceKey, #kind, #nameSortKey},
)
// FORK: backs the duplicate-collapse predicate (same-key lookups ordered by
// preference) on VOD/series windows.
@TableIndex(
  name: 'catalog_items_duplicate',
  columns: {#sourceKey, #kind, #duplicateKey, #duplicatePref},
)
class CatalogItems extends Table {
  /// Which configured source this row belongs to (Xtream server + account,
  /// hashed). Lets a future multi-source setup share one database.
  TextColumn get sourceKey => text()();

  /// `live` | `vod` | `series`.
  TextColumn get kind => text()();

  /// Provider stream/series id.
  IntColumn get streamId => integer()();

  TextColumn get name => text()();

  /// Lower-cased [name] for case-insensitive `LIKE` search and ordering.
  TextColumn get nameFold => text()();

  /// Primary category id (provider order). Null for uncategorized rows.
  TextColumn get categoryId => text().nullable()();

  /// JSON array of every category id this row belongs to, when the provider
  /// reports more than one. Null when there is only [categoryId].
  TextColumn get categoryIdsJson => text().nullable()();

  /// m3u-editor fork: JSON object of `{dynamic category id: TMDB rank}` from
  /// the `dynamic_positions` wire key, so a dynamic category (Christmas,
  /// Netflix, …) can be ordered by its own popularity rank in SQL. Null when
  /// the row belongs to no dynamic category.
  TextColumn get dynamicPositionsJson => text().nullable()();

  /// FORK: JSON array of this row's trimmed, lower-cased genre names, from
  /// the domain object's comma-separated `genre` string (VOD via m3u-editor's
  /// fork `genre` field, series natively). Null when the provider reported no
  /// genre. Backs the Genres filter's token-exact `LIKE` predicates.
  TextColumn get genresJson => text().nullable()();

  RealColumn get rating => real().nullable()();

  /// Four-digit release year (VOD/Series only; null for live channels and
  /// any item the provider didn't report a year for), promoted from the
  /// domain object's `year` string so release-date sort can run in SQL
  /// instead of over a fully materialized list.
  IntColumn get year => integer().nullable()();

  /// Unix seconds the provider reports for "newness": VOD `added`, series
  /// `last_modified`. Null for live channels and rows the provider left
  /// blank. Backs the Recently Added / Recently Updated sort.
  IntColumn get recency => integer().nullable()();

  /// Position in the provider's original ordering, so the default sort is
  /// stable without a name comparison.
  IntColumn get sortIndex => integer()();

  /// `NaturalSortKey.encode()` of [name], so an `ORDER BY` on it matches the
  /// in-memory `compareNatural` order (Live TV's A-Z / Z-A sorts).
  TextColumn get nameSortKey => text().withDefault(const Constant(''))();

  /// FORK: duplicate-variant group key from m3u-editor's `duplicate_key` (one
  /// `tmdb:<id>` per title), set only on VOD/series rows whose group has more
  /// than one copy. Windowed reads collapse each group to its best copy.
  TextColumn get duplicateKey => text().nullable()();

  /// FORK: this copy's rank within its duplicate group (lower wins - English
  /// feed first, then quality); null for rows outside any group.
  IntColumn get duplicatePref => integer().nullable()();

  /// Live channels only: the provider-assigned channel number, null when the
  /// provider left it blank or reported 0, so unnumbered channels sink below
  /// numbered ones under the channel-number sort.
  IntColumn get channelNumber => integer().nullable()();

  /// Live channels only: catchup retention in days (0 when the channel has
  /// no catchup), as `EpgService.effectiveCatchupRetentionDays` resolves it,
  /// so the guide can find the deepest retention in a slice without loading
  /// every channel.
  IntColumn get catchupDays => integer().nullable()();

  /// The full serialized domain object (`Channel` / `VodItem` / `Series`),
  /// same shape `CacheService` used to persist.
  TextColumn get json => text()();

  @override
  Set<Column> get primaryKey => {sourceKey, kind, streamId};
}

@DataClassName('CatalogCategoryRow')
class CatalogCategories extends Table {
  TextColumn get sourceKey => text()();
  TextColumn get kind => text()();
  TextColumn get categoryId => text()();
  TextColumn get name => text()();

  /// Parent category id as the provider reports it: `0` means "no parent"
  /// (mirrors `Category.parentId`).
  IntColumn get parentId => integer().withDefault(const Constant(0))();
  IntColumn get sortIndex => integer()();

  /// FORK: m3u-editor dynamic-group role metadata (`popular`, `trending`,
  /// `provider`, …) and the trending window. Persisted so a catalog restored
  /// from storage keeps the fields the rank-only tab hiding and the sort
  /// menu's rank lookups depend on — rebuilding a `Category` from the
  /// promoted columns alone would silently drop them.
  TextColumn get dynamicSource => text().nullable()();
  TextColumn get dynamicTimeWindow => text().nullable()();

  /// FORK: the editor's DVR library category flag; kept visible alongside the
  /// dynamic groups (see `visibleMediaCategories`).
  BoolColumn get isDvr => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {sourceKey, kind, categoryId};
}

/// FORK: distinct genre names per catalog, keyed by `(sourceKey, kind, genre)`.
/// Rebuilt with the items on every replace so the Genres filter dialog can
/// list what the catalog actually contains without scanning every row's
/// [CatalogItems.genresJson].
@DataClassName('CatalogGenreRow')
class CatalogGenres extends Table {
  TextColumn get sourceKey => text()();
  TextColumn get kind => text()();
  TextColumn get genre => text()();

  @override
  Set<Column> get primaryKey => {sourceKey, kind, genre};
}

/// EPG programmes, keyed by `(sourceKey, channelId, startMs)`. Replaces the
/// capped `epgGuide` JSON blob `CacheService` persisted.
@DataClassName('EpgProgrammeRow')
@TableIndex(name: 'epg_programmes_end', columns: {#sourceKey, #endMs})
class EpgProgrammes extends Table {
  /// The playlist this guide belongs to (see [CatalogItems.sourceKey]).
  TextColumn get sourceKey => text()();
  TextColumn get channelId => text()();
  IntColumn get startMs => integer()();
  IntColumn get endMs => integer()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get subtitle => text().nullable()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get iconUrl => text().nullable()();
  TextColumn get posterUrl => text().nullable()();
  TextColumn get backdropUrl => text().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get rating => text().nullable()();
  IntColumn get season => integer().nullable()();
  IntColumn get episode => integer().nullable()();
  IntColumn get year => integer().nullable()();
  BoolColumn get isNew => boolean().withDefault(const Constant(false))();
  BoolColumn get isPremiere => boolean().withDefault(const Constant(false))();
  BoolColumn get isRepeat => boolean().withDefault(const Constant(false))();
  BoolColumn get isPlaceholder =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {sourceKey, channelId, startMs};
}

/// Small key/value slots: the scalars that used to live as individual
/// `CacheService` keys (`sourceType`, `viewers`), plus one `__ts_*` marker row
/// per SQLite-backed catalog key. [updatedAtMs] is the row's last write time;
/// `CacheService` reads it back via `kvUpdatedAt` as the catalog key's age for
/// the staleness check.
@DataClassName('KvCacheRow')
class KvCache extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  IntColumn get updatedAtMs => integer()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    CatalogItems,
    CatalogCategories,
    CatalogGenres,
    EpgProgrammes,
    KvCache,
  ],
)
class CatalogDatabase extends _$CatalogDatabase {
  CatalogDatabase(super.e);

  /// In-memory database for tests.
  CatalogDatabase.memory() : super(openInMemoryCatalog());

  /// Opens (creating if needed) `m3u_tv_catalog.db` inside [directory], which
  /// callers resolve the same way `_createAppStateStores` resolves the JSON
  /// stores (Caches on tvOS, Documents on mobile, app-support on desktop).
  factory CatalogDatabase.open(Directory directory) =>
      CatalogDatabase(openCatalogFile(directory, databaseFileName));

  /// Web builds: the same catalog, kept in browser storage.
  factory CatalogDatabase.browser() =>
      CatalogDatabase(openBrowserCatalog('m3u_tv_catalog'));

  /// The database file plus its WAL sidecars, so a caller that needs to
  /// discard a corrupt / stale-schema catalog can delete all of them.
  static const String databaseFileName = 'm3u_tv_catalog.db';
  static const List<String> databaseFileNames = <String>[
    databaseFileName,
    '$databaseFileName-wal',
    '$databaseFileName-shm',
  ];

  // FORK: 9 added dynamic_positions_json, 10 added genres_json + CatalogGenres,
  // 11 added the dynamic-category role columns to CatalogCategories,
  // 12 added duplicate_key/duplicate_pref (duplicate-copy collapsing).
  @override
  int get schemaVersion => 12;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    // The catalog is a disposable cache: on a schema change, drop every table
    // and recreate at the new version; it refills from the source on the
    // next load. (`_openCatalogRepository` in main.dart is the
    // belt-and-braces path for a file too corrupt to even reach this.)
    onUpgrade: (m, from, to) async {
      if (from == 7) {
        // Each playlist now keeps its own guide. The stored one is whichever
        // playlist was shown, so it starts over; the catalogs are kept.
        await m.deleteTable(epgProgrammes.actualTableName);
        await m.createTable(epgProgrammes);
        await m.createIndex(epgProgrammesEnd);
        await (delete(
          kvCache,
        )..where((t) => t.key.equals('__ts_epgGuide'))).go();
        // FORK: tables added after v8 still need creating on this preserved
        // path.
        if (to >= 10) {
          await m.createTable(catalogGenres);
        }
        return;
      }
      for (final table in allTables) {
        await m.deleteTable(table.actualTableName);
      }
      await m.createAll();
    },
  );
}
