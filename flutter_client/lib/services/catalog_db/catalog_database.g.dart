// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_database.dart';

// ignore_for_file: type=lint
class $CatalogItemsTable extends CatalogItems
    with TableInfo<$CatalogItemsTable, CatalogItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sourceKeyMeta = const VerificationMeta(
    'sourceKey',
  );
  @override
  late final GeneratedColumn<String> sourceKey = GeneratedColumn<String>(
    'source_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameFoldMeta = const VerificationMeta(
    'nameFold',
  );
  @override
  late final GeneratedColumn<String> nameFold = GeneratedColumn<String>(
    'name_fold',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryIdsJsonMeta = const VerificationMeta(
    'categoryIdsJson',
  );
  @override
  late final GeneratedColumn<String> categoryIdsJson = GeneratedColumn<String>(
    'category_ids_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dynamicPositionsJsonMeta =
      const VerificationMeta('dynamicPositionsJson');
  @override
  late final GeneratedColumn<String> dynamicPositionsJson =
      GeneratedColumn<String>(
        'dynamic_positions_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _genresJsonMeta = const VerificationMeta(
    'genresJson',
  );
  @override
  late final GeneratedColumn<String> genresJson = GeneratedColumn<String>(
    'genres_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recencyMeta = const VerificationMeta(
    'recency',
  );
  @override
  late final GeneratedColumn<int> recency = GeneratedColumn<int>(
    'recency',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortIndexMeta = const VerificationMeta(
    'sortIndex',
  );
  @override
  late final GeneratedColumn<int> sortIndex = GeneratedColumn<int>(
    'sort_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameSortKeyMeta = const VerificationMeta(
    'nameSortKey',
  );
  @override
  late final GeneratedColumn<String> nameSortKey = GeneratedColumn<String>(
    'name_sort_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _duplicateKeyMeta = const VerificationMeta(
    'duplicateKey',
  );
  @override
  late final GeneratedColumn<String> duplicateKey = GeneratedColumn<String>(
    'duplicate_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duplicatePrefMeta = const VerificationMeta(
    'duplicatePref',
  );
  @override
  late final GeneratedColumn<int> duplicatePref = GeneratedColumn<int>(
    'duplicate_pref',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _channelNumberMeta = const VerificationMeta(
    'channelNumber',
  );
  @override
  late final GeneratedColumn<int> channelNumber = GeneratedColumn<int>(
    'channel_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catchupDaysMeta = const VerificationMeta(
    'catchupDays',
  );
  @override
  late final GeneratedColumn<int> catchupDays = GeneratedColumn<int>(
    'catchup_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sourceKey,
    kind,
    streamId,
    name,
    nameFold,
    categoryId,
    categoryIdsJson,
    dynamicPositionsJson,
    genresJson,
    rating,
    year,
    recency,
    sortIndex,
    nameSortKey,
    duplicateKey,
    duplicatePref,
    channelNumber,
    catchupDays,
    json,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('source_key')) {
      context.handle(
        _sourceKeyMeta,
        sourceKey.isAcceptableOrUnknown(data['source_key']!, _sourceKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceKeyMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('name_fold')) {
      context.handle(
        _nameFoldMeta,
        nameFold.isAcceptableOrUnknown(data['name_fold']!, _nameFoldMeta),
      );
    } else if (isInserting) {
      context.missing(_nameFoldMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('category_ids_json')) {
      context.handle(
        _categoryIdsJsonMeta,
        categoryIdsJson.isAcceptableOrUnknown(
          data['category_ids_json']!,
          _categoryIdsJsonMeta,
        ),
      );
    }
    if (data.containsKey('dynamic_positions_json')) {
      context.handle(
        _dynamicPositionsJsonMeta,
        dynamicPositionsJson.isAcceptableOrUnknown(
          data['dynamic_positions_json']!,
          _dynamicPositionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('genres_json')) {
      context.handle(
        _genresJsonMeta,
        genresJson.isAcceptableOrUnknown(data['genres_json']!, _genresJsonMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('recency')) {
      context.handle(
        _recencyMeta,
        recency.isAcceptableOrUnknown(data['recency']!, _recencyMeta),
      );
    }
    if (data.containsKey('sort_index')) {
      context.handle(
        _sortIndexMeta,
        sortIndex.isAcceptableOrUnknown(data['sort_index']!, _sortIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_sortIndexMeta);
    }
    if (data.containsKey('name_sort_key')) {
      context.handle(
        _nameSortKeyMeta,
        nameSortKey.isAcceptableOrUnknown(
          data['name_sort_key']!,
          _nameSortKeyMeta,
        ),
      );
    }
    if (data.containsKey('duplicate_key')) {
      context.handle(
        _duplicateKeyMeta,
        duplicateKey.isAcceptableOrUnknown(
          data['duplicate_key']!,
          _duplicateKeyMeta,
        ),
      );
    }
    if (data.containsKey('duplicate_pref')) {
      context.handle(
        _duplicatePrefMeta,
        duplicatePref.isAcceptableOrUnknown(
          data['duplicate_pref']!,
          _duplicatePrefMeta,
        ),
      );
    }
    if (data.containsKey('channel_number')) {
      context.handle(
        _channelNumberMeta,
        channelNumber.isAcceptableOrUnknown(
          data['channel_number']!,
          _channelNumberMeta,
        ),
      );
    }
    if (data.containsKey('catchup_days')) {
      context.handle(
        _catchupDaysMeta,
        catchupDays.isAcceptableOrUnknown(
          data['catchup_days']!,
          _catchupDaysMeta,
        ),
      );
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sourceKey, kind, streamId};
  @override
  CatalogItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogItemRow(
      sourceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_key'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nameFold: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_fold'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      categoryIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_ids_json'],
      ),
      dynamicPositionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dynamic_positions_json'],
      ),
      genresJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genres_json'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      ),
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      recency: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recency'],
      ),
      sortIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_index'],
      )!,
      nameSortKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_sort_key'],
      )!,
      duplicateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}duplicate_key'],
      ),
      duplicatePref: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duplicate_pref'],
      ),
      channelNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_number'],
      ),
      catchupDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}catchup_days'],
      ),
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
    );
  }

  @override
  $CatalogItemsTable createAlias(String alias) {
    return $CatalogItemsTable(attachedDatabase, alias);
  }
}

class CatalogItemRow extends DataClass implements Insertable<CatalogItemRow> {
  /// Which configured source this row belongs to (Xtream server + account,
  /// hashed). Lets a future multi-source setup share one database.
  final String sourceKey;

  /// `live` | `vod` | `series`.
  final String kind;

  /// Provider stream/series id.
  final int streamId;
  final String name;

  /// Lower-cased [name] for case-insensitive `LIKE` search and ordering.
  final String nameFold;

  /// Primary category id (provider order). Null for uncategorized rows.
  final String? categoryId;

  /// JSON array of every category id this row belongs to, when the provider
  /// reports more than one. Null when there is only [categoryId].
  final String? categoryIdsJson;

  /// m3u-editor fork: JSON object of `{dynamic category id: TMDB rank}` from
  /// the `dynamic_positions` wire key, so a dynamic category (Christmas,
  /// Netflix, …) can be ordered by its own popularity rank in SQL. Null when
  /// the row belongs to no dynamic category.
  final String? dynamicPositionsJson;

  /// FORK: JSON array of this row's trimmed, lower-cased genre names, from
  /// the domain object's comma-separated `genre` string (VOD via m3u-editor's
  /// fork `genre` field, series natively). Null when the provider reported no
  /// genre. Backs the Genres filter's token-exact `LIKE` predicates.
  final String? genresJson;
  final double? rating;

  /// Four-digit release year (VOD/Series only; null for live channels and
  /// any item the provider didn't report a year for), promoted from the
  /// domain object's `year` string so release-date sort can run in SQL
  /// instead of over a fully materialized list.
  final int? year;

  /// Unix seconds the provider reports for "newness": VOD `added`, series
  /// `last_modified`. Null for live channels and rows the provider left
  /// blank. Backs the Recently Added / Recently Updated sort.
  final int? recency;

  /// Position in the provider's original ordering, so the default sort is
  /// stable without a name comparison.
  final int sortIndex;

  /// `NaturalSortKey.encode()` of [name], so an `ORDER BY` on it matches the
  /// in-memory `compareNatural` order (Live TV's A-Z / Z-A sorts).
  final String nameSortKey;

  /// FORK: duplicate-variant group key from m3u-editor's `duplicate_key` (one
  /// `tmdb:<id>` per title), set only on VOD/series rows whose group has more
  /// than one copy. Windowed reads collapse each group to its best copy.
  final String? duplicateKey;

  /// FORK: this copy's rank within its duplicate group (lower wins - English
  /// feed first, then quality); null for rows outside any group.
  final int? duplicatePref;

  /// Live channels only: the provider-assigned channel number, null when the
  /// provider left it blank or reported 0, so unnumbered channels sink below
  /// numbered ones under the channel-number sort.
  final int? channelNumber;

  /// Live channels only: catchup retention in days (0 when the channel has
  /// no catchup), as `EpgService.effectiveCatchupRetentionDays` resolves it,
  /// so the guide can find the deepest retention in a slice without loading
  /// every channel.
  final int? catchupDays;

  /// The full serialized domain object (`Channel` / `VodItem` / `Series`),
  /// same shape `CacheService` used to persist.
  final String json;
  const CatalogItemRow({
    required this.sourceKey,
    required this.kind,
    required this.streamId,
    required this.name,
    required this.nameFold,
    this.categoryId,
    this.categoryIdsJson,
    this.dynamicPositionsJson,
    this.genresJson,
    this.rating,
    this.year,
    this.recency,
    required this.sortIndex,
    required this.nameSortKey,
    this.duplicateKey,
    this.duplicatePref,
    this.channelNumber,
    this.catchupDays,
    required this.json,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['source_key'] = Variable<String>(sourceKey);
    map['kind'] = Variable<String>(kind);
    map['stream_id'] = Variable<int>(streamId);
    map['name'] = Variable<String>(name);
    map['name_fold'] = Variable<String>(nameFold);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    if (!nullToAbsent || categoryIdsJson != null) {
      map['category_ids_json'] = Variable<String>(categoryIdsJson);
    }
    if (!nullToAbsent || dynamicPositionsJson != null) {
      map['dynamic_positions_json'] = Variable<String>(dynamicPositionsJson);
    }
    if (!nullToAbsent || genresJson != null) {
      map['genres_json'] = Variable<String>(genresJson);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<double>(rating);
    }
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || recency != null) {
      map['recency'] = Variable<int>(recency);
    }
    map['sort_index'] = Variable<int>(sortIndex);
    map['name_sort_key'] = Variable<String>(nameSortKey);
    if (!nullToAbsent || duplicateKey != null) {
      map['duplicate_key'] = Variable<String>(duplicateKey);
    }
    if (!nullToAbsent || duplicatePref != null) {
      map['duplicate_pref'] = Variable<int>(duplicatePref);
    }
    if (!nullToAbsent || channelNumber != null) {
      map['channel_number'] = Variable<int>(channelNumber);
    }
    if (!nullToAbsent || catchupDays != null) {
      map['catchup_days'] = Variable<int>(catchupDays);
    }
    map['json'] = Variable<String>(json);
    return map;
  }

  CatalogItemsCompanion toCompanion(bool nullToAbsent) {
    return CatalogItemsCompanion(
      sourceKey: Value(sourceKey),
      kind: Value(kind),
      streamId: Value(streamId),
      name: Value(name),
      nameFold: Value(nameFold),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      categoryIdsJson: categoryIdsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryIdsJson),
      dynamicPositionsJson: dynamicPositionsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(dynamicPositionsJson),
      genresJson: genresJson == null && nullToAbsent
          ? const Value.absent()
          : Value(genresJson),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      recency: recency == null && nullToAbsent
          ? const Value.absent()
          : Value(recency),
      sortIndex: Value(sortIndex),
      nameSortKey: Value(nameSortKey),
      duplicateKey: duplicateKey == null && nullToAbsent
          ? const Value.absent()
          : Value(duplicateKey),
      duplicatePref: duplicatePref == null && nullToAbsent
          ? const Value.absent()
          : Value(duplicatePref),
      channelNumber: channelNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(channelNumber),
      catchupDays: catchupDays == null && nullToAbsent
          ? const Value.absent()
          : Value(catchupDays),
      json: Value(json),
    );
  }

  factory CatalogItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogItemRow(
      sourceKey: serializer.fromJson<String>(json['sourceKey']),
      kind: serializer.fromJson<String>(json['kind']),
      streamId: serializer.fromJson<int>(json['streamId']),
      name: serializer.fromJson<String>(json['name']),
      nameFold: serializer.fromJson<String>(json['nameFold']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      categoryIdsJson: serializer.fromJson<String?>(json['categoryIdsJson']),
      dynamicPositionsJson: serializer.fromJson<String?>(
        json['dynamicPositionsJson'],
      ),
      genresJson: serializer.fromJson<String?>(json['genresJson']),
      rating: serializer.fromJson<double?>(json['rating']),
      year: serializer.fromJson<int?>(json['year']),
      recency: serializer.fromJson<int?>(json['recency']),
      sortIndex: serializer.fromJson<int>(json['sortIndex']),
      nameSortKey: serializer.fromJson<String>(json['nameSortKey']),
      duplicateKey: serializer.fromJson<String?>(json['duplicateKey']),
      duplicatePref: serializer.fromJson<int?>(json['duplicatePref']),
      channelNumber: serializer.fromJson<int?>(json['channelNumber']),
      catchupDays: serializer.fromJson<int?>(json['catchupDays']),
      json: serializer.fromJson<String>(json['json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sourceKey': serializer.toJson<String>(sourceKey),
      'kind': serializer.toJson<String>(kind),
      'streamId': serializer.toJson<int>(streamId),
      'name': serializer.toJson<String>(name),
      'nameFold': serializer.toJson<String>(nameFold),
      'categoryId': serializer.toJson<String?>(categoryId),
      'categoryIdsJson': serializer.toJson<String?>(categoryIdsJson),
      'dynamicPositionsJson': serializer.toJson<String?>(dynamicPositionsJson),
      'genresJson': serializer.toJson<String?>(genresJson),
      'rating': serializer.toJson<double?>(rating),
      'year': serializer.toJson<int?>(year),
      'recency': serializer.toJson<int?>(recency),
      'sortIndex': serializer.toJson<int>(sortIndex),
      'nameSortKey': serializer.toJson<String>(nameSortKey),
      'duplicateKey': serializer.toJson<String?>(duplicateKey),
      'duplicatePref': serializer.toJson<int?>(duplicatePref),
      'channelNumber': serializer.toJson<int?>(channelNumber),
      'catchupDays': serializer.toJson<int?>(catchupDays),
      'json': serializer.toJson<String>(json),
    };
  }

  CatalogItemRow copyWith({
    String? sourceKey,
    String? kind,
    int? streamId,
    String? name,
    String? nameFold,
    Value<String?> categoryId = const Value.absent(),
    Value<String?> categoryIdsJson = const Value.absent(),
    Value<String?> dynamicPositionsJson = const Value.absent(),
    Value<String?> genresJson = const Value.absent(),
    Value<double?> rating = const Value.absent(),
    Value<int?> year = const Value.absent(),
    Value<int?> recency = const Value.absent(),
    int? sortIndex,
    String? nameSortKey,
    Value<String?> duplicateKey = const Value.absent(),
    Value<int?> duplicatePref = const Value.absent(),
    Value<int?> channelNumber = const Value.absent(),
    Value<int?> catchupDays = const Value.absent(),
    String? json,
  }) => CatalogItemRow(
    sourceKey: sourceKey ?? this.sourceKey,
    kind: kind ?? this.kind,
    streamId: streamId ?? this.streamId,
    name: name ?? this.name,
    nameFold: nameFold ?? this.nameFold,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    categoryIdsJson: categoryIdsJson.present
        ? categoryIdsJson.value
        : this.categoryIdsJson,
    dynamicPositionsJson: dynamicPositionsJson.present
        ? dynamicPositionsJson.value
        : this.dynamicPositionsJson,
    genresJson: genresJson.present ? genresJson.value : this.genresJson,
    rating: rating.present ? rating.value : this.rating,
    year: year.present ? year.value : this.year,
    recency: recency.present ? recency.value : this.recency,
    sortIndex: sortIndex ?? this.sortIndex,
    nameSortKey: nameSortKey ?? this.nameSortKey,
    duplicateKey: duplicateKey.present ? duplicateKey.value : this.duplicateKey,
    duplicatePref: duplicatePref.present
        ? duplicatePref.value
        : this.duplicatePref,
    channelNumber: channelNumber.present
        ? channelNumber.value
        : this.channelNumber,
    catchupDays: catchupDays.present ? catchupDays.value : this.catchupDays,
    json: json ?? this.json,
  );
  CatalogItemRow copyWithCompanion(CatalogItemsCompanion data) {
    return CatalogItemRow(
      sourceKey: data.sourceKey.present ? data.sourceKey.value : this.sourceKey,
      kind: data.kind.present ? data.kind.value : this.kind,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      name: data.name.present ? data.name.value : this.name,
      nameFold: data.nameFold.present ? data.nameFold.value : this.nameFold,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      categoryIdsJson: data.categoryIdsJson.present
          ? data.categoryIdsJson.value
          : this.categoryIdsJson,
      dynamicPositionsJson: data.dynamicPositionsJson.present
          ? data.dynamicPositionsJson.value
          : this.dynamicPositionsJson,
      genresJson: data.genresJson.present
          ? data.genresJson.value
          : this.genresJson,
      rating: data.rating.present ? data.rating.value : this.rating,
      year: data.year.present ? data.year.value : this.year,
      recency: data.recency.present ? data.recency.value : this.recency,
      sortIndex: data.sortIndex.present ? data.sortIndex.value : this.sortIndex,
      nameSortKey: data.nameSortKey.present
          ? data.nameSortKey.value
          : this.nameSortKey,
      duplicateKey: data.duplicateKey.present
          ? data.duplicateKey.value
          : this.duplicateKey,
      duplicatePref: data.duplicatePref.present
          ? data.duplicatePref.value
          : this.duplicatePref,
      channelNumber: data.channelNumber.present
          ? data.channelNumber.value
          : this.channelNumber,
      catchupDays: data.catchupDays.present
          ? data.catchupDays.value
          : this.catchupDays,
      json: data.json.present ? data.json.value : this.json,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogItemRow(')
          ..write('sourceKey: $sourceKey, ')
          ..write('kind: $kind, ')
          ..write('streamId: $streamId, ')
          ..write('name: $name, ')
          ..write('nameFold: $nameFold, ')
          ..write('categoryId: $categoryId, ')
          ..write('categoryIdsJson: $categoryIdsJson, ')
          ..write('dynamicPositionsJson: $dynamicPositionsJson, ')
          ..write('genresJson: $genresJson, ')
          ..write('rating: $rating, ')
          ..write('year: $year, ')
          ..write('recency: $recency, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('nameSortKey: $nameSortKey, ')
          ..write('duplicateKey: $duplicateKey, ')
          ..write('duplicatePref: $duplicatePref, ')
          ..write('channelNumber: $channelNumber, ')
          ..write('catchupDays: $catchupDays, ')
          ..write('json: $json')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sourceKey,
    kind,
    streamId,
    name,
    nameFold,
    categoryId,
    categoryIdsJson,
    dynamicPositionsJson,
    genresJson,
    rating,
    year,
    recency,
    sortIndex,
    nameSortKey,
    duplicateKey,
    duplicatePref,
    channelNumber,
    catchupDays,
    json,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogItemRow &&
          other.sourceKey == this.sourceKey &&
          other.kind == this.kind &&
          other.streamId == this.streamId &&
          other.name == this.name &&
          other.nameFold == this.nameFold &&
          other.categoryId == this.categoryId &&
          other.categoryIdsJson == this.categoryIdsJson &&
          other.dynamicPositionsJson == this.dynamicPositionsJson &&
          other.genresJson == this.genresJson &&
          other.rating == this.rating &&
          other.year == this.year &&
          other.recency == this.recency &&
          other.sortIndex == this.sortIndex &&
          other.nameSortKey == this.nameSortKey &&
          other.duplicateKey == this.duplicateKey &&
          other.duplicatePref == this.duplicatePref &&
          other.channelNumber == this.channelNumber &&
          other.catchupDays == this.catchupDays &&
          other.json == this.json);
}

class CatalogItemsCompanion extends UpdateCompanion<CatalogItemRow> {
  final Value<String> sourceKey;
  final Value<String> kind;
  final Value<int> streamId;
  final Value<String> name;
  final Value<String> nameFold;
  final Value<String?> categoryId;
  final Value<String?> categoryIdsJson;
  final Value<String?> dynamicPositionsJson;
  final Value<String?> genresJson;
  final Value<double?> rating;
  final Value<int?> year;
  final Value<int?> recency;
  final Value<int> sortIndex;
  final Value<String> nameSortKey;
  final Value<String?> duplicateKey;
  final Value<int?> duplicatePref;
  final Value<int?> channelNumber;
  final Value<int?> catchupDays;
  final Value<String> json;
  final Value<int> rowid;
  const CatalogItemsCompanion({
    this.sourceKey = const Value.absent(),
    this.kind = const Value.absent(),
    this.streamId = const Value.absent(),
    this.name = const Value.absent(),
    this.nameFold = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.categoryIdsJson = const Value.absent(),
    this.dynamicPositionsJson = const Value.absent(),
    this.genresJson = const Value.absent(),
    this.rating = const Value.absent(),
    this.year = const Value.absent(),
    this.recency = const Value.absent(),
    this.sortIndex = const Value.absent(),
    this.nameSortKey = const Value.absent(),
    this.duplicateKey = const Value.absent(),
    this.duplicatePref = const Value.absent(),
    this.channelNumber = const Value.absent(),
    this.catchupDays = const Value.absent(),
    this.json = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogItemsCompanion.insert({
    required String sourceKey,
    required String kind,
    required int streamId,
    required String name,
    required String nameFold,
    this.categoryId = const Value.absent(),
    this.categoryIdsJson = const Value.absent(),
    this.dynamicPositionsJson = const Value.absent(),
    this.genresJson = const Value.absent(),
    this.rating = const Value.absent(),
    this.year = const Value.absent(),
    this.recency = const Value.absent(),
    required int sortIndex,
    this.nameSortKey = const Value.absent(),
    this.duplicateKey = const Value.absent(),
    this.duplicatePref = const Value.absent(),
    this.channelNumber = const Value.absent(),
    this.catchupDays = const Value.absent(),
    required String json,
    this.rowid = const Value.absent(),
  }) : sourceKey = Value(sourceKey),
       kind = Value(kind),
       streamId = Value(streamId),
       name = Value(name),
       nameFold = Value(nameFold),
       sortIndex = Value(sortIndex),
       json = Value(json);
  static Insertable<CatalogItemRow> custom({
    Expression<String>? sourceKey,
    Expression<String>? kind,
    Expression<int>? streamId,
    Expression<String>? name,
    Expression<String>? nameFold,
    Expression<String>? categoryId,
    Expression<String>? categoryIdsJson,
    Expression<String>? dynamicPositionsJson,
    Expression<String>? genresJson,
    Expression<double>? rating,
    Expression<int>? year,
    Expression<int>? recency,
    Expression<int>? sortIndex,
    Expression<String>? nameSortKey,
    Expression<String>? duplicateKey,
    Expression<int>? duplicatePref,
    Expression<int>? channelNumber,
    Expression<int>? catchupDays,
    Expression<String>? json,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sourceKey != null) 'source_key': sourceKey,
      if (kind != null) 'kind': kind,
      if (streamId != null) 'stream_id': streamId,
      if (name != null) 'name': name,
      if (nameFold != null) 'name_fold': nameFold,
      if (categoryId != null) 'category_id': categoryId,
      if (categoryIdsJson != null) 'category_ids_json': categoryIdsJson,
      if (dynamicPositionsJson != null)
        'dynamic_positions_json': dynamicPositionsJson,
      if (genresJson != null) 'genres_json': genresJson,
      if (rating != null) 'rating': rating,
      if (year != null) 'year': year,
      if (recency != null) 'recency': recency,
      if (sortIndex != null) 'sort_index': sortIndex,
      if (nameSortKey != null) 'name_sort_key': nameSortKey,
      if (duplicateKey != null) 'duplicate_key': duplicateKey,
      if (duplicatePref != null) 'duplicate_pref': duplicatePref,
      if (channelNumber != null) 'channel_number': channelNumber,
      if (catchupDays != null) 'catchup_days': catchupDays,
      if (json != null) 'json': json,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatalogItemsCompanion copyWith({
    Value<String>? sourceKey,
    Value<String>? kind,
    Value<int>? streamId,
    Value<String>? name,
    Value<String>? nameFold,
    Value<String?>? categoryId,
    Value<String?>? categoryIdsJson,
    Value<String?>? dynamicPositionsJson,
    Value<String?>? genresJson,
    Value<double?>? rating,
    Value<int?>? year,
    Value<int?>? recency,
    Value<int>? sortIndex,
    Value<String>? nameSortKey,
    Value<String?>? duplicateKey,
    Value<int?>? duplicatePref,
    Value<int?>? channelNumber,
    Value<int?>? catchupDays,
    Value<String>? json,
    Value<int>? rowid,
  }) {
    return CatalogItemsCompanion(
      sourceKey: sourceKey ?? this.sourceKey,
      kind: kind ?? this.kind,
      streamId: streamId ?? this.streamId,
      name: name ?? this.name,
      nameFold: nameFold ?? this.nameFold,
      categoryId: categoryId ?? this.categoryId,
      categoryIdsJson: categoryIdsJson ?? this.categoryIdsJson,
      dynamicPositionsJson: dynamicPositionsJson ?? this.dynamicPositionsJson,
      genresJson: genresJson ?? this.genresJson,
      rating: rating ?? this.rating,
      year: year ?? this.year,
      recency: recency ?? this.recency,
      sortIndex: sortIndex ?? this.sortIndex,
      nameSortKey: nameSortKey ?? this.nameSortKey,
      duplicateKey: duplicateKey ?? this.duplicateKey,
      duplicatePref: duplicatePref ?? this.duplicatePref,
      channelNumber: channelNumber ?? this.channelNumber,
      catchupDays: catchupDays ?? this.catchupDays,
      json: json ?? this.json,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sourceKey.present) {
      map['source_key'] = Variable<String>(sourceKey.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameFold.present) {
      map['name_fold'] = Variable<String>(nameFold.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (categoryIdsJson.present) {
      map['category_ids_json'] = Variable<String>(categoryIdsJson.value);
    }
    if (dynamicPositionsJson.present) {
      map['dynamic_positions_json'] = Variable<String>(
        dynamicPositionsJson.value,
      );
    }
    if (genresJson.present) {
      map['genres_json'] = Variable<String>(genresJson.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (recency.present) {
      map['recency'] = Variable<int>(recency.value);
    }
    if (sortIndex.present) {
      map['sort_index'] = Variable<int>(sortIndex.value);
    }
    if (nameSortKey.present) {
      map['name_sort_key'] = Variable<String>(nameSortKey.value);
    }
    if (duplicateKey.present) {
      map['duplicate_key'] = Variable<String>(duplicateKey.value);
    }
    if (duplicatePref.present) {
      map['duplicate_pref'] = Variable<int>(duplicatePref.value);
    }
    if (channelNumber.present) {
      map['channel_number'] = Variable<int>(channelNumber.value);
    }
    if (catchupDays.present) {
      map['catchup_days'] = Variable<int>(catchupDays.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogItemsCompanion(')
          ..write('sourceKey: $sourceKey, ')
          ..write('kind: $kind, ')
          ..write('streamId: $streamId, ')
          ..write('name: $name, ')
          ..write('nameFold: $nameFold, ')
          ..write('categoryId: $categoryId, ')
          ..write('categoryIdsJson: $categoryIdsJson, ')
          ..write('dynamicPositionsJson: $dynamicPositionsJson, ')
          ..write('genresJson: $genresJson, ')
          ..write('rating: $rating, ')
          ..write('year: $year, ')
          ..write('recency: $recency, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('nameSortKey: $nameSortKey, ')
          ..write('duplicateKey: $duplicateKey, ')
          ..write('duplicatePref: $duplicatePref, ')
          ..write('channelNumber: $channelNumber, ')
          ..write('catchupDays: $catchupDays, ')
          ..write('json: $json, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatalogCategoriesTable extends CatalogCategories
    with TableInfo<$CatalogCategoriesTable, CatalogCategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sourceKeyMeta = const VerificationMeta(
    'sourceKey',
  );
  @override
  late final GeneratedColumn<String> sourceKey = GeneratedColumn<String>(
    'source_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
    'parent_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sortIndexMeta = const VerificationMeta(
    'sortIndex',
  );
  @override
  late final GeneratedColumn<int> sortIndex = GeneratedColumn<int>(
    'sort_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dynamicSourceMeta = const VerificationMeta(
    'dynamicSource',
  );
  @override
  late final GeneratedColumn<String> dynamicSource = GeneratedColumn<String>(
    'dynamic_source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dynamicTimeWindowMeta = const VerificationMeta(
    'dynamicTimeWindow',
  );
  @override
  late final GeneratedColumn<String> dynamicTimeWindow =
      GeneratedColumn<String>(
        'dynamic_time_window',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isDvrMeta = const VerificationMeta('isDvr');
  @override
  late final GeneratedColumn<bool> isDvr = GeneratedColumn<bool>(
    'is_dvr',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dvr" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    sourceKey,
    kind,
    categoryId,
    name,
    parentId,
    sortIndex,
    dynamicSource,
    dynamicTimeWindow,
    isDvr,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogCategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('source_key')) {
      context.handle(
        _sourceKeyMeta,
        sourceKey.isAcceptableOrUnknown(data['source_key']!, _sourceKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceKeyMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('sort_index')) {
      context.handle(
        _sortIndexMeta,
        sortIndex.isAcceptableOrUnknown(data['sort_index']!, _sortIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_sortIndexMeta);
    }
    if (data.containsKey('dynamic_source')) {
      context.handle(
        _dynamicSourceMeta,
        dynamicSource.isAcceptableOrUnknown(
          data['dynamic_source']!,
          _dynamicSourceMeta,
        ),
      );
    }
    if (data.containsKey('dynamic_time_window')) {
      context.handle(
        _dynamicTimeWindowMeta,
        dynamicTimeWindow.isAcceptableOrUnknown(
          data['dynamic_time_window']!,
          _dynamicTimeWindowMeta,
        ),
      );
    }
    if (data.containsKey('is_dvr')) {
      context.handle(
        _isDvrMeta,
        isDvr.isAcceptableOrUnknown(data['is_dvr']!, _isDvrMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sourceKey, kind, categoryId};
  @override
  CatalogCategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogCategoryRow(
      sourceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_key'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_id'],
      )!,
      sortIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_index'],
      )!,
      dynamicSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dynamic_source'],
      ),
      dynamicTimeWindow: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dynamic_time_window'],
      ),
      isDvr: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dvr'],
      )!,
    );
  }

  @override
  $CatalogCategoriesTable createAlias(String alias) {
    return $CatalogCategoriesTable(attachedDatabase, alias);
  }
}

class CatalogCategoryRow extends DataClass
    implements Insertable<CatalogCategoryRow> {
  final String sourceKey;
  final String kind;
  final String categoryId;
  final String name;

  /// Parent category id as the provider reports it: `0` means "no parent"
  /// (mirrors `Category.parentId`).
  final int parentId;
  final int sortIndex;

  /// FORK: m3u-editor dynamic-group role metadata (`popular`, `trending`,
  /// `provider`, …) and the trending window. Persisted so a catalog restored
  /// from storage keeps the fields the rank-only tab hiding and the sort
  /// menu's rank lookups depend on — rebuilding a `Category` from the
  /// promoted columns alone would silently drop them.
  final String? dynamicSource;
  final String? dynamicTimeWindow;

  /// FORK: the editor's DVR library category flag; kept visible alongside the
  /// dynamic groups (see `visibleMediaCategories`).
  final bool isDvr;
  const CatalogCategoryRow({
    required this.sourceKey,
    required this.kind,
    required this.categoryId,
    required this.name,
    required this.parentId,
    required this.sortIndex,
    this.dynamicSource,
    this.dynamicTimeWindow,
    required this.isDvr,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['source_key'] = Variable<String>(sourceKey);
    map['kind'] = Variable<String>(kind);
    map['category_id'] = Variable<String>(categoryId);
    map['name'] = Variable<String>(name);
    map['parent_id'] = Variable<int>(parentId);
    map['sort_index'] = Variable<int>(sortIndex);
    if (!nullToAbsent || dynamicSource != null) {
      map['dynamic_source'] = Variable<String>(dynamicSource);
    }
    if (!nullToAbsent || dynamicTimeWindow != null) {
      map['dynamic_time_window'] = Variable<String>(dynamicTimeWindow);
    }
    map['is_dvr'] = Variable<bool>(isDvr);
    return map;
  }

  CatalogCategoriesCompanion toCompanion(bool nullToAbsent) {
    return CatalogCategoriesCompanion(
      sourceKey: Value(sourceKey),
      kind: Value(kind),
      categoryId: Value(categoryId),
      name: Value(name),
      parentId: Value(parentId),
      sortIndex: Value(sortIndex),
      dynamicSource: dynamicSource == null && nullToAbsent
          ? const Value.absent()
          : Value(dynamicSource),
      dynamicTimeWindow: dynamicTimeWindow == null && nullToAbsent
          ? const Value.absent()
          : Value(dynamicTimeWindow),
      isDvr: Value(isDvr),
    );
  }

  factory CatalogCategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogCategoryRow(
      sourceKey: serializer.fromJson<String>(json['sourceKey']),
      kind: serializer.fromJson<String>(json['kind']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      name: serializer.fromJson<String>(json['name']),
      parentId: serializer.fromJson<int>(json['parentId']),
      sortIndex: serializer.fromJson<int>(json['sortIndex']),
      dynamicSource: serializer.fromJson<String?>(json['dynamicSource']),
      dynamicTimeWindow: serializer.fromJson<String?>(
        json['dynamicTimeWindow'],
      ),
      isDvr: serializer.fromJson<bool>(json['isDvr']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sourceKey': serializer.toJson<String>(sourceKey),
      'kind': serializer.toJson<String>(kind),
      'categoryId': serializer.toJson<String>(categoryId),
      'name': serializer.toJson<String>(name),
      'parentId': serializer.toJson<int>(parentId),
      'sortIndex': serializer.toJson<int>(sortIndex),
      'dynamicSource': serializer.toJson<String?>(dynamicSource),
      'dynamicTimeWindow': serializer.toJson<String?>(dynamicTimeWindow),
      'isDvr': serializer.toJson<bool>(isDvr),
    };
  }

  CatalogCategoryRow copyWith({
    String? sourceKey,
    String? kind,
    String? categoryId,
    String? name,
    int? parentId,
    int? sortIndex,
    Value<String?> dynamicSource = const Value.absent(),
    Value<String?> dynamicTimeWindow = const Value.absent(),
    bool? isDvr,
  }) => CatalogCategoryRow(
    sourceKey: sourceKey ?? this.sourceKey,
    kind: kind ?? this.kind,
    categoryId: categoryId ?? this.categoryId,
    name: name ?? this.name,
    parentId: parentId ?? this.parentId,
    sortIndex: sortIndex ?? this.sortIndex,
    dynamicSource: dynamicSource.present
        ? dynamicSource.value
        : this.dynamicSource,
    dynamicTimeWindow: dynamicTimeWindow.present
        ? dynamicTimeWindow.value
        : this.dynamicTimeWindow,
    isDvr: isDvr ?? this.isDvr,
  );
  CatalogCategoryRow copyWithCompanion(CatalogCategoriesCompanion data) {
    return CatalogCategoryRow(
      sourceKey: data.sourceKey.present ? data.sourceKey.value : this.sourceKey,
      kind: data.kind.present ? data.kind.value : this.kind,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      name: data.name.present ? data.name.value : this.name,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      sortIndex: data.sortIndex.present ? data.sortIndex.value : this.sortIndex,
      dynamicSource: data.dynamicSource.present
          ? data.dynamicSource.value
          : this.dynamicSource,
      dynamicTimeWindow: data.dynamicTimeWindow.present
          ? data.dynamicTimeWindow.value
          : this.dynamicTimeWindow,
      isDvr: data.isDvr.present ? data.isDvr.value : this.isDvr,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogCategoryRow(')
          ..write('sourceKey: $sourceKey, ')
          ..write('kind: $kind, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('dynamicSource: $dynamicSource, ')
          ..write('dynamicTimeWindow: $dynamicTimeWindow, ')
          ..write('isDvr: $isDvr')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sourceKey,
    kind,
    categoryId,
    name,
    parentId,
    sortIndex,
    dynamicSource,
    dynamicTimeWindow,
    isDvr,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogCategoryRow &&
          other.sourceKey == this.sourceKey &&
          other.kind == this.kind &&
          other.categoryId == this.categoryId &&
          other.name == this.name &&
          other.parentId == this.parentId &&
          other.sortIndex == this.sortIndex &&
          other.dynamicSource == this.dynamicSource &&
          other.dynamicTimeWindow == this.dynamicTimeWindow &&
          other.isDvr == this.isDvr);
}

class CatalogCategoriesCompanion extends UpdateCompanion<CatalogCategoryRow> {
  final Value<String> sourceKey;
  final Value<String> kind;
  final Value<String> categoryId;
  final Value<String> name;
  final Value<int> parentId;
  final Value<int> sortIndex;
  final Value<String?> dynamicSource;
  final Value<String?> dynamicTimeWindow;
  final Value<bool> isDvr;
  final Value<int> rowid;
  const CatalogCategoriesCompanion({
    this.sourceKey = const Value.absent(),
    this.kind = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.name = const Value.absent(),
    this.parentId = const Value.absent(),
    this.sortIndex = const Value.absent(),
    this.dynamicSource = const Value.absent(),
    this.dynamicTimeWindow = const Value.absent(),
    this.isDvr = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogCategoriesCompanion.insert({
    required String sourceKey,
    required String kind,
    required String categoryId,
    required String name,
    this.parentId = const Value.absent(),
    required int sortIndex,
    this.dynamicSource = const Value.absent(),
    this.dynamicTimeWindow = const Value.absent(),
    this.isDvr = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : sourceKey = Value(sourceKey),
       kind = Value(kind),
       categoryId = Value(categoryId),
       name = Value(name),
       sortIndex = Value(sortIndex);
  static Insertable<CatalogCategoryRow> custom({
    Expression<String>? sourceKey,
    Expression<String>? kind,
    Expression<String>? categoryId,
    Expression<String>? name,
    Expression<int>? parentId,
    Expression<int>? sortIndex,
    Expression<String>? dynamicSource,
    Expression<String>? dynamicTimeWindow,
    Expression<bool>? isDvr,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sourceKey != null) 'source_key': sourceKey,
      if (kind != null) 'kind': kind,
      if (categoryId != null) 'category_id': categoryId,
      if (name != null) 'name': name,
      if (parentId != null) 'parent_id': parentId,
      if (sortIndex != null) 'sort_index': sortIndex,
      if (dynamicSource != null) 'dynamic_source': dynamicSource,
      if (dynamicTimeWindow != null) 'dynamic_time_window': dynamicTimeWindow,
      if (isDvr != null) 'is_dvr': isDvr,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatalogCategoriesCompanion copyWith({
    Value<String>? sourceKey,
    Value<String>? kind,
    Value<String>? categoryId,
    Value<String>? name,
    Value<int>? parentId,
    Value<int>? sortIndex,
    Value<String?>? dynamicSource,
    Value<String?>? dynamicTimeWindow,
    Value<bool>? isDvr,
    Value<int>? rowid,
  }) {
    return CatalogCategoriesCompanion(
      sourceKey: sourceKey ?? this.sourceKey,
      kind: kind ?? this.kind,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      sortIndex: sortIndex ?? this.sortIndex,
      dynamicSource: dynamicSource ?? this.dynamicSource,
      dynamicTimeWindow: dynamicTimeWindow ?? this.dynamicTimeWindow,
      isDvr: isDvr ?? this.isDvr,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sourceKey.present) {
      map['source_key'] = Variable<String>(sourceKey.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (sortIndex.present) {
      map['sort_index'] = Variable<int>(sortIndex.value);
    }
    if (dynamicSource.present) {
      map['dynamic_source'] = Variable<String>(dynamicSource.value);
    }
    if (dynamicTimeWindow.present) {
      map['dynamic_time_window'] = Variable<String>(dynamicTimeWindow.value);
    }
    if (isDvr.present) {
      map['is_dvr'] = Variable<bool>(isDvr.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogCategoriesCompanion(')
          ..write('sourceKey: $sourceKey, ')
          ..write('kind: $kind, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('dynamicSource: $dynamicSource, ')
          ..write('dynamicTimeWindow: $dynamicTimeWindow, ')
          ..write('isDvr: $isDvr, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatalogGenresTable extends CatalogGenres
    with TableInfo<$CatalogGenresTable, CatalogGenreRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogGenresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sourceKeyMeta = const VerificationMeta(
    'sourceKey',
  );
  @override
  late final GeneratedColumn<String> sourceKey = GeneratedColumn<String>(
    'source_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genreMeta = const VerificationMeta('genre');
  @override
  late final GeneratedColumn<String> genre = GeneratedColumn<String>(
    'genre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [sourceKey, kind, genre];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_genres';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogGenreRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('source_key')) {
      context.handle(
        _sourceKeyMeta,
        sourceKey.isAcceptableOrUnknown(data['source_key']!, _sourceKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceKeyMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('genre')) {
      context.handle(
        _genreMeta,
        genre.isAcceptableOrUnknown(data['genre']!, _genreMeta),
      );
    } else if (isInserting) {
      context.missing(_genreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sourceKey, kind, genre};
  @override
  CatalogGenreRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogGenreRow(
      sourceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_key'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      genre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genre'],
      )!,
    );
  }

  @override
  $CatalogGenresTable createAlias(String alias) {
    return $CatalogGenresTable(attachedDatabase, alias);
  }
}

class CatalogGenreRow extends DataClass implements Insertable<CatalogGenreRow> {
  final String sourceKey;
  final String kind;
  final String genre;
  const CatalogGenreRow({
    required this.sourceKey,
    required this.kind,
    required this.genre,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['source_key'] = Variable<String>(sourceKey);
    map['kind'] = Variable<String>(kind);
    map['genre'] = Variable<String>(genre);
    return map;
  }

  CatalogGenresCompanion toCompanion(bool nullToAbsent) {
    return CatalogGenresCompanion(
      sourceKey: Value(sourceKey),
      kind: Value(kind),
      genre: Value(genre),
    );
  }

  factory CatalogGenreRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogGenreRow(
      sourceKey: serializer.fromJson<String>(json['sourceKey']),
      kind: serializer.fromJson<String>(json['kind']),
      genre: serializer.fromJson<String>(json['genre']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sourceKey': serializer.toJson<String>(sourceKey),
      'kind': serializer.toJson<String>(kind),
      'genre': serializer.toJson<String>(genre),
    };
  }

  CatalogGenreRow copyWith({String? sourceKey, String? kind, String? genre}) =>
      CatalogGenreRow(
        sourceKey: sourceKey ?? this.sourceKey,
        kind: kind ?? this.kind,
        genre: genre ?? this.genre,
      );
  CatalogGenreRow copyWithCompanion(CatalogGenresCompanion data) {
    return CatalogGenreRow(
      sourceKey: data.sourceKey.present ? data.sourceKey.value : this.sourceKey,
      kind: data.kind.present ? data.kind.value : this.kind,
      genre: data.genre.present ? data.genre.value : this.genre,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogGenreRow(')
          ..write('sourceKey: $sourceKey, ')
          ..write('kind: $kind, ')
          ..write('genre: $genre')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sourceKey, kind, genre);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogGenreRow &&
          other.sourceKey == this.sourceKey &&
          other.kind == this.kind &&
          other.genre == this.genre);
}

class CatalogGenresCompanion extends UpdateCompanion<CatalogGenreRow> {
  final Value<String> sourceKey;
  final Value<String> kind;
  final Value<String> genre;
  final Value<int> rowid;
  const CatalogGenresCompanion({
    this.sourceKey = const Value.absent(),
    this.kind = const Value.absent(),
    this.genre = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogGenresCompanion.insert({
    required String sourceKey,
    required String kind,
    required String genre,
    this.rowid = const Value.absent(),
  }) : sourceKey = Value(sourceKey),
       kind = Value(kind),
       genre = Value(genre);
  static Insertable<CatalogGenreRow> custom({
    Expression<String>? sourceKey,
    Expression<String>? kind,
    Expression<String>? genre,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sourceKey != null) 'source_key': sourceKey,
      if (kind != null) 'kind': kind,
      if (genre != null) 'genre': genre,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatalogGenresCompanion copyWith({
    Value<String>? sourceKey,
    Value<String>? kind,
    Value<String>? genre,
    Value<int>? rowid,
  }) {
    return CatalogGenresCompanion(
      sourceKey: sourceKey ?? this.sourceKey,
      kind: kind ?? this.kind,
      genre: genre ?? this.genre,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sourceKey.present) {
      map['source_key'] = Variable<String>(sourceKey.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (genre.present) {
      map['genre'] = Variable<String>(genre.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogGenresCompanion(')
          ..write('sourceKey: $sourceKey, ')
          ..write('kind: $kind, ')
          ..write('genre: $genre, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EpgProgrammesTable extends EpgProgrammes
    with TableInfo<$EpgProgrammesTable, EpgProgrammeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EpgProgrammesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sourceKeyMeta = const VerificationMeta(
    'sourceKey',
  );
  @override
  late final GeneratedColumn<String> sourceKey = GeneratedColumn<String>(
    'source_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  @override
  late final GeneratedColumn<String> channelId = GeneratedColumn<String>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMsMeta = const VerificationMeta(
    'startMs',
  );
  @override
  late final GeneratedColumn<int> startMs = GeneratedColumn<int>(
    'start_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMsMeta = const VerificationMeta('endMs');
  @override
  late final GeneratedColumn<int> endMs = GeneratedColumn<int>(
    'end_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _subtitleMeta = const VerificationMeta(
    'subtitle',
  );
  @override
  late final GeneratedColumn<String> subtitle = GeneratedColumn<String>(
    'subtitle',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _iconUrlMeta = const VerificationMeta(
    'iconUrl',
  );
  @override
  late final GeneratedColumn<String> iconUrl = GeneratedColumn<String>(
    'icon_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _posterUrlMeta = const VerificationMeta(
    'posterUrl',
  );
  @override
  late final GeneratedColumn<String> posterUrl = GeneratedColumn<String>(
    'poster_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backdropUrlMeta = const VerificationMeta(
    'backdropUrl',
  );
  @override
  late final GeneratedColumn<String> backdropUrl = GeneratedColumn<String>(
    'backdrop_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<String> rating = GeneratedColumn<String>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonMeta = const VerificationMeta('season');
  @override
  late final GeneratedColumn<int> season = GeneratedColumn<int>(
    'season',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _episodeMeta = const VerificationMeta(
    'episode',
  );
  @override
  late final GeneratedColumn<int> episode = GeneratedColumn<int>(
    'episode',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isNewMeta = const VerificationMeta('isNew');
  @override
  late final GeneratedColumn<bool> isNew = GeneratedColumn<bool>(
    'is_new',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_new" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isPremiereMeta = const VerificationMeta(
    'isPremiere',
  );
  @override
  late final GeneratedColumn<bool> isPremiere = GeneratedColumn<bool>(
    'is_premiere',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_premiere" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isRepeatMeta = const VerificationMeta(
    'isRepeat',
  );
  @override
  late final GeneratedColumn<bool> isRepeat = GeneratedColumn<bool>(
    'is_repeat',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_repeat" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isPlaceholderMeta = const VerificationMeta(
    'isPlaceholder',
  );
  @override
  late final GeneratedColumn<bool> isPlaceholder = GeneratedColumn<bool>(
    'is_placeholder',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_placeholder" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    sourceKey,
    channelId,
    startMs,
    endMs,
    title,
    subtitle,
    description,
    iconUrl,
    posterUrl,
    backdropUrl,
    category,
    rating,
    season,
    episode,
    year,
    isNew,
    isPremiere,
    isRepeat,
    isPlaceholder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'epg_programmes';
  @override
  VerificationContext validateIntegrity(
    Insertable<EpgProgrammeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('source_key')) {
      context.handle(
        _sourceKeyMeta,
        sourceKey.isAcceptableOrUnknown(data['source_key']!, _sourceKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceKeyMeta);
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_channelIdMeta);
    }
    if (data.containsKey('start_ms')) {
      context.handle(
        _startMsMeta,
        startMs.isAcceptableOrUnknown(data['start_ms']!, _startMsMeta),
      );
    } else if (isInserting) {
      context.missing(_startMsMeta);
    }
    if (data.containsKey('end_ms')) {
      context.handle(
        _endMsMeta,
        endMs.isAcceptableOrUnknown(data['end_ms']!, _endMsMeta),
      );
    } else if (isInserting) {
      context.missing(_endMsMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('subtitle')) {
      context.handle(
        _subtitleMeta,
        subtitle.isAcceptableOrUnknown(data['subtitle']!, _subtitleMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('icon_url')) {
      context.handle(
        _iconUrlMeta,
        iconUrl.isAcceptableOrUnknown(data['icon_url']!, _iconUrlMeta),
      );
    }
    if (data.containsKey('poster_url')) {
      context.handle(
        _posterUrlMeta,
        posterUrl.isAcceptableOrUnknown(data['poster_url']!, _posterUrlMeta),
      );
    }
    if (data.containsKey('backdrop_url')) {
      context.handle(
        _backdropUrlMeta,
        backdropUrl.isAcceptableOrUnknown(
          data['backdrop_url']!,
          _backdropUrlMeta,
        ),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('season')) {
      context.handle(
        _seasonMeta,
        season.isAcceptableOrUnknown(data['season']!, _seasonMeta),
      );
    }
    if (data.containsKey('episode')) {
      context.handle(
        _episodeMeta,
        episode.isAcceptableOrUnknown(data['episode']!, _episodeMeta),
      );
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('is_new')) {
      context.handle(
        _isNewMeta,
        isNew.isAcceptableOrUnknown(data['is_new']!, _isNewMeta),
      );
    }
    if (data.containsKey('is_premiere')) {
      context.handle(
        _isPremiereMeta,
        isPremiere.isAcceptableOrUnknown(data['is_premiere']!, _isPremiereMeta),
      );
    }
    if (data.containsKey('is_repeat')) {
      context.handle(
        _isRepeatMeta,
        isRepeat.isAcceptableOrUnknown(data['is_repeat']!, _isRepeatMeta),
      );
    }
    if (data.containsKey('is_placeholder')) {
      context.handle(
        _isPlaceholderMeta,
        isPlaceholder.isAcceptableOrUnknown(
          data['is_placeholder']!,
          _isPlaceholderMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sourceKey, channelId, startMs};
  @override
  EpgProgrammeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpgProgrammeRow(
      sourceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_key'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_id'],
      )!,
      startMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_ms'],
      )!,
      endMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_ms'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      subtitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitle'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      iconUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_url'],
      ),
      posterUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poster_url'],
      ),
      backdropUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backdrop_url'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rating'],
      ),
      season: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}season'],
      ),
      episode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}episode'],
      ),
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      isNew: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_new'],
      )!,
      isPremiere: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_premiere'],
      )!,
      isRepeat: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_repeat'],
      )!,
      isPlaceholder: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_placeholder'],
      )!,
    );
  }

  @override
  $EpgProgrammesTable createAlias(String alias) {
    return $EpgProgrammesTable(attachedDatabase, alias);
  }
}

class EpgProgrammeRow extends DataClass implements Insertable<EpgProgrammeRow> {
  /// The playlist this guide belongs to (see [CatalogItems.sourceKey]).
  final String sourceKey;
  final String channelId;
  final int startMs;
  final int endMs;
  final String title;
  final String? subtitle;
  final String description;
  final String? iconUrl;
  final String? posterUrl;
  final String? backdropUrl;
  final String? category;
  final String? rating;
  final int? season;
  final int? episode;
  final int? year;
  final bool isNew;
  final bool isPremiere;
  final bool isRepeat;
  final bool isPlaceholder;
  const EpgProgrammeRow({
    required this.sourceKey,
    required this.channelId,
    required this.startMs,
    required this.endMs,
    required this.title,
    this.subtitle,
    required this.description,
    this.iconUrl,
    this.posterUrl,
    this.backdropUrl,
    this.category,
    this.rating,
    this.season,
    this.episode,
    this.year,
    required this.isNew,
    required this.isPremiere,
    required this.isRepeat,
    required this.isPlaceholder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['source_key'] = Variable<String>(sourceKey);
    map['channel_id'] = Variable<String>(channelId);
    map['start_ms'] = Variable<int>(startMs);
    map['end_ms'] = Variable<int>(endMs);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || subtitle != null) {
      map['subtitle'] = Variable<String>(subtitle);
    }
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || iconUrl != null) {
      map['icon_url'] = Variable<String>(iconUrl);
    }
    if (!nullToAbsent || posterUrl != null) {
      map['poster_url'] = Variable<String>(posterUrl);
    }
    if (!nullToAbsent || backdropUrl != null) {
      map['backdrop_url'] = Variable<String>(backdropUrl);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<String>(rating);
    }
    if (!nullToAbsent || season != null) {
      map['season'] = Variable<int>(season);
    }
    if (!nullToAbsent || episode != null) {
      map['episode'] = Variable<int>(episode);
    }
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    map['is_new'] = Variable<bool>(isNew);
    map['is_premiere'] = Variable<bool>(isPremiere);
    map['is_repeat'] = Variable<bool>(isRepeat);
    map['is_placeholder'] = Variable<bool>(isPlaceholder);
    return map;
  }

  EpgProgrammesCompanion toCompanion(bool nullToAbsent) {
    return EpgProgrammesCompanion(
      sourceKey: Value(sourceKey),
      channelId: Value(channelId),
      startMs: Value(startMs),
      endMs: Value(endMs),
      title: Value(title),
      subtitle: subtitle == null && nullToAbsent
          ? const Value.absent()
          : Value(subtitle),
      description: Value(description),
      iconUrl: iconUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(iconUrl),
      posterUrl: posterUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(posterUrl),
      backdropUrl: backdropUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(backdropUrl),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      season: season == null && nullToAbsent
          ? const Value.absent()
          : Value(season),
      episode: episode == null && nullToAbsent
          ? const Value.absent()
          : Value(episode),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      isNew: Value(isNew),
      isPremiere: Value(isPremiere),
      isRepeat: Value(isRepeat),
      isPlaceholder: Value(isPlaceholder),
    );
  }

  factory EpgProgrammeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpgProgrammeRow(
      sourceKey: serializer.fromJson<String>(json['sourceKey']),
      channelId: serializer.fromJson<String>(json['channelId']),
      startMs: serializer.fromJson<int>(json['startMs']),
      endMs: serializer.fromJson<int>(json['endMs']),
      title: serializer.fromJson<String>(json['title']),
      subtitle: serializer.fromJson<String?>(json['subtitle']),
      description: serializer.fromJson<String>(json['description']),
      iconUrl: serializer.fromJson<String?>(json['iconUrl']),
      posterUrl: serializer.fromJson<String?>(json['posterUrl']),
      backdropUrl: serializer.fromJson<String?>(json['backdropUrl']),
      category: serializer.fromJson<String?>(json['category']),
      rating: serializer.fromJson<String?>(json['rating']),
      season: serializer.fromJson<int?>(json['season']),
      episode: serializer.fromJson<int?>(json['episode']),
      year: serializer.fromJson<int?>(json['year']),
      isNew: serializer.fromJson<bool>(json['isNew']),
      isPremiere: serializer.fromJson<bool>(json['isPremiere']),
      isRepeat: serializer.fromJson<bool>(json['isRepeat']),
      isPlaceholder: serializer.fromJson<bool>(json['isPlaceholder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sourceKey': serializer.toJson<String>(sourceKey),
      'channelId': serializer.toJson<String>(channelId),
      'startMs': serializer.toJson<int>(startMs),
      'endMs': serializer.toJson<int>(endMs),
      'title': serializer.toJson<String>(title),
      'subtitle': serializer.toJson<String?>(subtitle),
      'description': serializer.toJson<String>(description),
      'iconUrl': serializer.toJson<String?>(iconUrl),
      'posterUrl': serializer.toJson<String?>(posterUrl),
      'backdropUrl': serializer.toJson<String?>(backdropUrl),
      'category': serializer.toJson<String?>(category),
      'rating': serializer.toJson<String?>(rating),
      'season': serializer.toJson<int?>(season),
      'episode': serializer.toJson<int?>(episode),
      'year': serializer.toJson<int?>(year),
      'isNew': serializer.toJson<bool>(isNew),
      'isPremiere': serializer.toJson<bool>(isPremiere),
      'isRepeat': serializer.toJson<bool>(isRepeat),
      'isPlaceholder': serializer.toJson<bool>(isPlaceholder),
    };
  }

  EpgProgrammeRow copyWith({
    String? sourceKey,
    String? channelId,
    int? startMs,
    int? endMs,
    String? title,
    Value<String?> subtitle = const Value.absent(),
    String? description,
    Value<String?> iconUrl = const Value.absent(),
    Value<String?> posterUrl = const Value.absent(),
    Value<String?> backdropUrl = const Value.absent(),
    Value<String?> category = const Value.absent(),
    Value<String?> rating = const Value.absent(),
    Value<int?> season = const Value.absent(),
    Value<int?> episode = const Value.absent(),
    Value<int?> year = const Value.absent(),
    bool? isNew,
    bool? isPremiere,
    bool? isRepeat,
    bool? isPlaceholder,
  }) => EpgProgrammeRow(
    sourceKey: sourceKey ?? this.sourceKey,
    channelId: channelId ?? this.channelId,
    startMs: startMs ?? this.startMs,
    endMs: endMs ?? this.endMs,
    title: title ?? this.title,
    subtitle: subtitle.present ? subtitle.value : this.subtitle,
    description: description ?? this.description,
    iconUrl: iconUrl.present ? iconUrl.value : this.iconUrl,
    posterUrl: posterUrl.present ? posterUrl.value : this.posterUrl,
    backdropUrl: backdropUrl.present ? backdropUrl.value : this.backdropUrl,
    category: category.present ? category.value : this.category,
    rating: rating.present ? rating.value : this.rating,
    season: season.present ? season.value : this.season,
    episode: episode.present ? episode.value : this.episode,
    year: year.present ? year.value : this.year,
    isNew: isNew ?? this.isNew,
    isPremiere: isPremiere ?? this.isPremiere,
    isRepeat: isRepeat ?? this.isRepeat,
    isPlaceholder: isPlaceholder ?? this.isPlaceholder,
  );
  EpgProgrammeRow copyWithCompanion(EpgProgrammesCompanion data) {
    return EpgProgrammeRow(
      sourceKey: data.sourceKey.present ? data.sourceKey.value : this.sourceKey,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      startMs: data.startMs.present ? data.startMs.value : this.startMs,
      endMs: data.endMs.present ? data.endMs.value : this.endMs,
      title: data.title.present ? data.title.value : this.title,
      subtitle: data.subtitle.present ? data.subtitle.value : this.subtitle,
      description: data.description.present
          ? data.description.value
          : this.description,
      iconUrl: data.iconUrl.present ? data.iconUrl.value : this.iconUrl,
      posterUrl: data.posterUrl.present ? data.posterUrl.value : this.posterUrl,
      backdropUrl: data.backdropUrl.present
          ? data.backdropUrl.value
          : this.backdropUrl,
      category: data.category.present ? data.category.value : this.category,
      rating: data.rating.present ? data.rating.value : this.rating,
      season: data.season.present ? data.season.value : this.season,
      episode: data.episode.present ? data.episode.value : this.episode,
      year: data.year.present ? data.year.value : this.year,
      isNew: data.isNew.present ? data.isNew.value : this.isNew,
      isPremiere: data.isPremiere.present
          ? data.isPremiere.value
          : this.isPremiere,
      isRepeat: data.isRepeat.present ? data.isRepeat.value : this.isRepeat,
      isPlaceholder: data.isPlaceholder.present
          ? data.isPlaceholder.value
          : this.isPlaceholder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpgProgrammeRow(')
          ..write('sourceKey: $sourceKey, ')
          ..write('channelId: $channelId, ')
          ..write('startMs: $startMs, ')
          ..write('endMs: $endMs, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('description: $description, ')
          ..write('iconUrl: $iconUrl, ')
          ..write('posterUrl: $posterUrl, ')
          ..write('backdropUrl: $backdropUrl, ')
          ..write('category: $category, ')
          ..write('rating: $rating, ')
          ..write('season: $season, ')
          ..write('episode: $episode, ')
          ..write('year: $year, ')
          ..write('isNew: $isNew, ')
          ..write('isPremiere: $isPremiere, ')
          ..write('isRepeat: $isRepeat, ')
          ..write('isPlaceholder: $isPlaceholder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sourceKey,
    channelId,
    startMs,
    endMs,
    title,
    subtitle,
    description,
    iconUrl,
    posterUrl,
    backdropUrl,
    category,
    rating,
    season,
    episode,
    year,
    isNew,
    isPremiere,
    isRepeat,
    isPlaceholder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpgProgrammeRow &&
          other.sourceKey == this.sourceKey &&
          other.channelId == this.channelId &&
          other.startMs == this.startMs &&
          other.endMs == this.endMs &&
          other.title == this.title &&
          other.subtitle == this.subtitle &&
          other.description == this.description &&
          other.iconUrl == this.iconUrl &&
          other.posterUrl == this.posterUrl &&
          other.backdropUrl == this.backdropUrl &&
          other.category == this.category &&
          other.rating == this.rating &&
          other.season == this.season &&
          other.episode == this.episode &&
          other.year == this.year &&
          other.isNew == this.isNew &&
          other.isPremiere == this.isPremiere &&
          other.isRepeat == this.isRepeat &&
          other.isPlaceholder == this.isPlaceholder);
}

class EpgProgrammesCompanion extends UpdateCompanion<EpgProgrammeRow> {
  final Value<String> sourceKey;
  final Value<String> channelId;
  final Value<int> startMs;
  final Value<int> endMs;
  final Value<String> title;
  final Value<String?> subtitle;
  final Value<String> description;
  final Value<String?> iconUrl;
  final Value<String?> posterUrl;
  final Value<String?> backdropUrl;
  final Value<String?> category;
  final Value<String?> rating;
  final Value<int?> season;
  final Value<int?> episode;
  final Value<int?> year;
  final Value<bool> isNew;
  final Value<bool> isPremiere;
  final Value<bool> isRepeat;
  final Value<bool> isPlaceholder;
  final Value<int> rowid;
  const EpgProgrammesCompanion({
    this.sourceKey = const Value.absent(),
    this.channelId = const Value.absent(),
    this.startMs = const Value.absent(),
    this.endMs = const Value.absent(),
    this.title = const Value.absent(),
    this.subtitle = const Value.absent(),
    this.description = const Value.absent(),
    this.iconUrl = const Value.absent(),
    this.posterUrl = const Value.absent(),
    this.backdropUrl = const Value.absent(),
    this.category = const Value.absent(),
    this.rating = const Value.absent(),
    this.season = const Value.absent(),
    this.episode = const Value.absent(),
    this.year = const Value.absent(),
    this.isNew = const Value.absent(),
    this.isPremiere = const Value.absent(),
    this.isRepeat = const Value.absent(),
    this.isPlaceholder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EpgProgrammesCompanion.insert({
    required String sourceKey,
    required String channelId,
    required int startMs,
    required int endMs,
    this.title = const Value.absent(),
    this.subtitle = const Value.absent(),
    this.description = const Value.absent(),
    this.iconUrl = const Value.absent(),
    this.posterUrl = const Value.absent(),
    this.backdropUrl = const Value.absent(),
    this.category = const Value.absent(),
    this.rating = const Value.absent(),
    this.season = const Value.absent(),
    this.episode = const Value.absent(),
    this.year = const Value.absent(),
    this.isNew = const Value.absent(),
    this.isPremiere = const Value.absent(),
    this.isRepeat = const Value.absent(),
    this.isPlaceholder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : sourceKey = Value(sourceKey),
       channelId = Value(channelId),
       startMs = Value(startMs),
       endMs = Value(endMs);
  static Insertable<EpgProgrammeRow> custom({
    Expression<String>? sourceKey,
    Expression<String>? channelId,
    Expression<int>? startMs,
    Expression<int>? endMs,
    Expression<String>? title,
    Expression<String>? subtitle,
    Expression<String>? description,
    Expression<String>? iconUrl,
    Expression<String>? posterUrl,
    Expression<String>? backdropUrl,
    Expression<String>? category,
    Expression<String>? rating,
    Expression<int>? season,
    Expression<int>? episode,
    Expression<int>? year,
    Expression<bool>? isNew,
    Expression<bool>? isPremiere,
    Expression<bool>? isRepeat,
    Expression<bool>? isPlaceholder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sourceKey != null) 'source_key': sourceKey,
      if (channelId != null) 'channel_id': channelId,
      if (startMs != null) 'start_ms': startMs,
      if (endMs != null) 'end_ms': endMs,
      if (title != null) 'title': title,
      if (subtitle != null) 'subtitle': subtitle,
      if (description != null) 'description': description,
      if (iconUrl != null) 'icon_url': iconUrl,
      if (posterUrl != null) 'poster_url': posterUrl,
      if (backdropUrl != null) 'backdrop_url': backdropUrl,
      if (category != null) 'category': category,
      if (rating != null) 'rating': rating,
      if (season != null) 'season': season,
      if (episode != null) 'episode': episode,
      if (year != null) 'year': year,
      if (isNew != null) 'is_new': isNew,
      if (isPremiere != null) 'is_premiere': isPremiere,
      if (isRepeat != null) 'is_repeat': isRepeat,
      if (isPlaceholder != null) 'is_placeholder': isPlaceholder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EpgProgrammesCompanion copyWith({
    Value<String>? sourceKey,
    Value<String>? channelId,
    Value<int>? startMs,
    Value<int>? endMs,
    Value<String>? title,
    Value<String?>? subtitle,
    Value<String>? description,
    Value<String?>? iconUrl,
    Value<String?>? posterUrl,
    Value<String?>? backdropUrl,
    Value<String?>? category,
    Value<String?>? rating,
    Value<int?>? season,
    Value<int?>? episode,
    Value<int?>? year,
    Value<bool>? isNew,
    Value<bool>? isPremiere,
    Value<bool>? isRepeat,
    Value<bool>? isPlaceholder,
    Value<int>? rowid,
  }) {
    return EpgProgrammesCompanion(
      sourceKey: sourceKey ?? this.sourceKey,
      channelId: channelId ?? this.channelId,
      startMs: startMs ?? this.startMs,
      endMs: endMs ?? this.endMs,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      description: description ?? this.description,
      iconUrl: iconUrl ?? this.iconUrl,
      posterUrl: posterUrl ?? this.posterUrl,
      backdropUrl: backdropUrl ?? this.backdropUrl,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      season: season ?? this.season,
      episode: episode ?? this.episode,
      year: year ?? this.year,
      isNew: isNew ?? this.isNew,
      isPremiere: isPremiere ?? this.isPremiere,
      isRepeat: isRepeat ?? this.isRepeat,
      isPlaceholder: isPlaceholder ?? this.isPlaceholder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sourceKey.present) {
      map['source_key'] = Variable<String>(sourceKey.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<String>(channelId.value);
    }
    if (startMs.present) {
      map['start_ms'] = Variable<int>(startMs.value);
    }
    if (endMs.present) {
      map['end_ms'] = Variable<int>(endMs.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (subtitle.present) {
      map['subtitle'] = Variable<String>(subtitle.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (iconUrl.present) {
      map['icon_url'] = Variable<String>(iconUrl.value);
    }
    if (posterUrl.present) {
      map['poster_url'] = Variable<String>(posterUrl.value);
    }
    if (backdropUrl.present) {
      map['backdrop_url'] = Variable<String>(backdropUrl.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (rating.present) {
      map['rating'] = Variable<String>(rating.value);
    }
    if (season.present) {
      map['season'] = Variable<int>(season.value);
    }
    if (episode.present) {
      map['episode'] = Variable<int>(episode.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (isNew.present) {
      map['is_new'] = Variable<bool>(isNew.value);
    }
    if (isPremiere.present) {
      map['is_premiere'] = Variable<bool>(isPremiere.value);
    }
    if (isRepeat.present) {
      map['is_repeat'] = Variable<bool>(isRepeat.value);
    }
    if (isPlaceholder.present) {
      map['is_placeholder'] = Variable<bool>(isPlaceholder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpgProgrammesCompanion(')
          ..write('sourceKey: $sourceKey, ')
          ..write('channelId: $channelId, ')
          ..write('startMs: $startMs, ')
          ..write('endMs: $endMs, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('description: $description, ')
          ..write('iconUrl: $iconUrl, ')
          ..write('posterUrl: $posterUrl, ')
          ..write('backdropUrl: $backdropUrl, ')
          ..write('category: $category, ')
          ..write('rating: $rating, ')
          ..write('season: $season, ')
          ..write('episode: $episode, ')
          ..write('year: $year, ')
          ..write('isNew: $isNew, ')
          ..write('isPremiere: $isPremiere, ')
          ..write('isRepeat: $isRepeat, ')
          ..write('isPlaceholder: $isPlaceholder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KvCacheTable extends KvCache with TableInfo<$KvCacheTable, KvCacheRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KvCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMsMeta = const VerificationMeta(
    'updatedAtMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtMs = GeneratedColumn<int>(
    'updated_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAtMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kv_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<KvCacheRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at_ms')) {
      context.handle(
        _updatedAtMsMeta,
        updatedAtMs.isAcceptableOrUnknown(
          data['updated_at_ms']!,
          _updatedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  KvCacheRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KvCacheRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_ms'],
      )!,
    );
  }

  @override
  $KvCacheTable createAlias(String alias) {
    return $KvCacheTable(attachedDatabase, alias);
  }
}

class KvCacheRow extends DataClass implements Insertable<KvCacheRow> {
  final String key;
  final String value;
  final int updatedAtMs;
  const KvCacheRow({
    required this.key,
    required this.value,
    required this.updatedAtMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at_ms'] = Variable<int>(updatedAtMs);
    return map;
  }

  KvCacheCompanion toCompanion(bool nullToAbsent) {
    return KvCacheCompanion(
      key: Value(key),
      value: Value(value),
      updatedAtMs: Value(updatedAtMs),
    );
  }

  factory KvCacheRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KvCacheRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAtMs: serializer.fromJson<int>(json['updatedAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAtMs': serializer.toJson<int>(updatedAtMs),
    };
  }

  KvCacheRow copyWith({String? key, String? value, int? updatedAtMs}) =>
      KvCacheRow(
        key: key ?? this.key,
        value: value ?? this.value,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      );
  KvCacheRow copyWithCompanion(KvCacheCompanion data) {
    return KvCacheRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAtMs: data.updatedAtMs.present
          ? data.updatedAtMs.value
          : this.updatedAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KvCacheRow(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAtMs: $updatedAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KvCacheRow &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAtMs == this.updatedAtMs);
}

class KvCacheCompanion extends UpdateCompanion<KvCacheRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> updatedAtMs;
  final Value<int> rowid;
  const KvCacheCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KvCacheCompanion.insert({
    required String key,
    required String value,
    required int updatedAtMs,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value),
       updatedAtMs = Value(updatedAtMs);
  static Insertable<KvCacheRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? updatedAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAtMs != null) 'updated_at_ms': updatedAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KvCacheCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? updatedAtMs,
    Value<int>? rowid,
  }) {
    return KvCacheCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAtMs.present) {
      map['updated_at_ms'] = Variable<int>(updatedAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KvCacheCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$CatalogDatabase extends GeneratedDatabase {
  _$CatalogDatabase(QueryExecutor e) : super(e);
  $CatalogDatabaseManager get managers => $CatalogDatabaseManager(this);
  late final $CatalogItemsTable catalogItems = $CatalogItemsTable(this);
  late final $CatalogCategoriesTable catalogCategories =
      $CatalogCategoriesTable(this);
  late final $CatalogGenresTable catalogGenres = $CatalogGenresTable(this);
  late final $EpgProgrammesTable epgProgrammes = $EpgProgrammesTable(this);
  late final $KvCacheTable kvCache = $KvCacheTable(this);
  late final Index catalogItemsNameSort = Index(
    'catalog_items_name_sort',
    'CREATE INDEX catalog_items_name_sort ON catalog_items (source_key, kind, name_sort_key)',
  );
  late final Index catalogItemsDuplicate = Index(
    'catalog_items_duplicate',
    'CREATE INDEX catalog_items_duplicate ON catalog_items (source_key, kind, duplicate_key, duplicate_pref)',
  );
  late final Index epgProgrammesEnd = Index(
    'epg_programmes_end',
    'CREATE INDEX epg_programmes_end ON epg_programmes (source_key, end_ms)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    catalogItems,
    catalogCategories,
    catalogGenres,
    epgProgrammes,
    kvCache,
    catalogItemsNameSort,
    catalogItemsDuplicate,
    epgProgrammesEnd,
  ];
}

typedef $$CatalogItemsTableCreateCompanionBuilder =
    CatalogItemsCompanion Function({
      required String sourceKey,
      required String kind,
      required int streamId,
      required String name,
      required String nameFold,
      Value<String?> categoryId,
      Value<String?> categoryIdsJson,
      Value<String?> dynamicPositionsJson,
      Value<String?> genresJson,
      Value<double?> rating,
      Value<int?> year,
      Value<int?> recency,
      required int sortIndex,
      Value<String> nameSortKey,
      Value<String?> duplicateKey,
      Value<int?> duplicatePref,
      Value<int?> channelNumber,
      Value<int?> catchupDays,
      required String json,
      Value<int> rowid,
    });
typedef $$CatalogItemsTableUpdateCompanionBuilder =
    CatalogItemsCompanion Function({
      Value<String> sourceKey,
      Value<String> kind,
      Value<int> streamId,
      Value<String> name,
      Value<String> nameFold,
      Value<String?> categoryId,
      Value<String?> categoryIdsJson,
      Value<String?> dynamicPositionsJson,
      Value<String?> genresJson,
      Value<double?> rating,
      Value<int?> year,
      Value<int?> recency,
      Value<int> sortIndex,
      Value<String> nameSortKey,
      Value<String?> duplicateKey,
      Value<int?> duplicatePref,
      Value<int?> channelNumber,
      Value<int?> catchupDays,
      Value<String> json,
      Value<int> rowid,
    });

class $$CatalogItemsTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogItemsTable> {
  $$CatalogItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameFold => $composableBuilder(
    column: $table.nameFold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryIdsJson => $composableBuilder(
    column: $table.categoryIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dynamicPositionsJson => $composableBuilder(
    column: $table.dynamicPositionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genresJson => $composableBuilder(
    column: $table.genresJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recency => $composableBuilder(
    column: $table.recency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameSortKey => $composableBuilder(
    column: $table.nameSortKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get duplicateKey => $composableBuilder(
    column: $table.duplicateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duplicatePref => $composableBuilder(
    column: $table.duplicatePref,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get channelNumber => $composableBuilder(
    column: $table.channelNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get catchupDays => $composableBuilder(
    column: $table.catchupDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatalogItemsTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogItemsTable> {
  $$CatalogItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameFold => $composableBuilder(
    column: $table.nameFold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryIdsJson => $composableBuilder(
    column: $table.categoryIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dynamicPositionsJson => $composableBuilder(
    column: $table.dynamicPositionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genresJson => $composableBuilder(
    column: $table.genresJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recency => $composableBuilder(
    column: $table.recency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameSortKey => $composableBuilder(
    column: $table.nameSortKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get duplicateKey => $composableBuilder(
    column: $table.duplicateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duplicatePref => $composableBuilder(
    column: $table.duplicatePref,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get channelNumber => $composableBuilder(
    column: $table.channelNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get catchupDays => $composableBuilder(
    column: $table.catchupDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogItemsTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogItemsTable> {
  $$CatalogItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sourceKey =>
      $composableBuilder(column: $table.sourceKey, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nameFold =>
      $composableBuilder(column: $table.nameFold, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryIdsJson => $composableBuilder(
    column: $table.categoryIdsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dynamicPositionsJson => $composableBuilder(
    column: $table.dynamicPositionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get genresJson => $composableBuilder(
    column: $table.genresJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get recency =>
      $composableBuilder(column: $table.recency, builder: (column) => column);

  GeneratedColumn<int> get sortIndex =>
      $composableBuilder(column: $table.sortIndex, builder: (column) => column);

  GeneratedColumn<String> get nameSortKey => $composableBuilder(
    column: $table.nameSortKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get duplicateKey => $composableBuilder(
    column: $table.duplicateKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get duplicatePref => $composableBuilder(
    column: $table.duplicatePref,
    builder: (column) => column,
  );

  GeneratedColumn<int> get channelNumber => $composableBuilder(
    column: $table.channelNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get catchupDays => $composableBuilder(
    column: $table.catchupDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);
}

class $$CatalogItemsTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogItemsTable,
          CatalogItemRow,
          $$CatalogItemsTableFilterComposer,
          $$CatalogItemsTableOrderingComposer,
          $$CatalogItemsTableAnnotationComposer,
          $$CatalogItemsTableCreateCompanionBuilder,
          $$CatalogItemsTableUpdateCompanionBuilder,
          (
            CatalogItemRow,
            BaseReferences<
              _$CatalogDatabase,
              $CatalogItemsTable,
              CatalogItemRow
            >,
          ),
          CatalogItemRow,
          PrefetchHooks Function()
        > {
  $$CatalogItemsTableTableManager(
    _$CatalogDatabase db,
    $CatalogItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sourceKey = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> nameFold = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<String?> categoryIdsJson = const Value.absent(),
                Value<String?> dynamicPositionsJson = const Value.absent(),
                Value<String?> genresJson = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<int?> recency = const Value.absent(),
                Value<int> sortIndex = const Value.absent(),
                Value<String> nameSortKey = const Value.absent(),
                Value<String?> duplicateKey = const Value.absent(),
                Value<int?> duplicatePref = const Value.absent(),
                Value<int?> channelNumber = const Value.absent(),
                Value<int?> catchupDays = const Value.absent(),
                Value<String> json = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogItemsCompanion(
                sourceKey: sourceKey,
                kind: kind,
                streamId: streamId,
                name: name,
                nameFold: nameFold,
                categoryId: categoryId,
                categoryIdsJson: categoryIdsJson,
                dynamicPositionsJson: dynamicPositionsJson,
                genresJson: genresJson,
                rating: rating,
                year: year,
                recency: recency,
                sortIndex: sortIndex,
                nameSortKey: nameSortKey,
                duplicateKey: duplicateKey,
                duplicatePref: duplicatePref,
                channelNumber: channelNumber,
                catchupDays: catchupDays,
                json: json,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sourceKey,
                required String kind,
                required int streamId,
                required String name,
                required String nameFold,
                Value<String?> categoryId = const Value.absent(),
                Value<String?> categoryIdsJson = const Value.absent(),
                Value<String?> dynamicPositionsJson = const Value.absent(),
                Value<String?> genresJson = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<int?> recency = const Value.absent(),
                required int sortIndex,
                Value<String> nameSortKey = const Value.absent(),
                Value<String?> duplicateKey = const Value.absent(),
                Value<int?> duplicatePref = const Value.absent(),
                Value<int?> channelNumber = const Value.absent(),
                Value<int?> catchupDays = const Value.absent(),
                required String json,
                Value<int> rowid = const Value.absent(),
              }) => CatalogItemsCompanion.insert(
                sourceKey: sourceKey,
                kind: kind,
                streamId: streamId,
                name: name,
                nameFold: nameFold,
                categoryId: categoryId,
                categoryIdsJson: categoryIdsJson,
                dynamicPositionsJson: dynamicPositionsJson,
                genresJson: genresJson,
                rating: rating,
                year: year,
                recency: recency,
                sortIndex: sortIndex,
                nameSortKey: nameSortKey,
                duplicateKey: duplicateKey,
                duplicatePref: duplicatePref,
                channelNumber: channelNumber,
                catchupDays: catchupDays,
                json: json,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogItemsTable, CatalogItemRow>(table),
                  BaseReferences<
                    _$CatalogDatabase,
                    $CatalogItemsTable,
                    CatalogItemRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogItemsTable,
      CatalogItemRow,
      $$CatalogItemsTableFilterComposer,
      $$CatalogItemsTableOrderingComposer,
      $$CatalogItemsTableAnnotationComposer,
      $$CatalogItemsTableCreateCompanionBuilder,
      $$CatalogItemsTableUpdateCompanionBuilder,
      (
        CatalogItemRow,
        BaseReferences<_$CatalogDatabase, $CatalogItemsTable, CatalogItemRow>,
      ),
      CatalogItemRow,
      PrefetchHooks Function()
    >;
typedef $$CatalogCategoriesTableCreateCompanionBuilder =
    CatalogCategoriesCompanion Function({
      required String sourceKey,
      required String kind,
      required String categoryId,
      required String name,
      Value<int> parentId,
      required int sortIndex,
      Value<String?> dynamicSource,
      Value<String?> dynamicTimeWindow,
      Value<bool> isDvr,
      Value<int> rowid,
    });
typedef $$CatalogCategoriesTableUpdateCompanionBuilder =
    CatalogCategoriesCompanion Function({
      Value<String> sourceKey,
      Value<String> kind,
      Value<String> categoryId,
      Value<String> name,
      Value<int> parentId,
      Value<int> sortIndex,
      Value<String?> dynamicSource,
      Value<String?> dynamicTimeWindow,
      Value<bool> isDvr,
      Value<int> rowid,
    });

class $$CatalogCategoriesTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogCategoriesTable> {
  $$CatalogCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dynamicSource => $composableBuilder(
    column: $table.dynamicSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dynamicTimeWindow => $composableBuilder(
    column: $table.dynamicTimeWindow,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDvr => $composableBuilder(
    column: $table.isDvr,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatalogCategoriesTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogCategoriesTable> {
  $$CatalogCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dynamicSource => $composableBuilder(
    column: $table.dynamicSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dynamicTimeWindow => $composableBuilder(
    column: $table.dynamicTimeWindow,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDvr => $composableBuilder(
    column: $table.isDvr,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogCategoriesTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogCategoriesTable> {
  $$CatalogCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sourceKey =>
      $composableBuilder(column: $table.sourceKey, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get sortIndex =>
      $composableBuilder(column: $table.sortIndex, builder: (column) => column);

  GeneratedColumn<String> get dynamicSource => $composableBuilder(
    column: $table.dynamicSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dynamicTimeWindow => $composableBuilder(
    column: $table.dynamicTimeWindow,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDvr =>
      $composableBuilder(column: $table.isDvr, builder: (column) => column);
}

class $$CatalogCategoriesTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogCategoriesTable,
          CatalogCategoryRow,
          $$CatalogCategoriesTableFilterComposer,
          $$CatalogCategoriesTableOrderingComposer,
          $$CatalogCategoriesTableAnnotationComposer,
          $$CatalogCategoriesTableCreateCompanionBuilder,
          $$CatalogCategoriesTableUpdateCompanionBuilder,
          (
            CatalogCategoryRow,
            BaseReferences<
              _$CatalogDatabase,
              $CatalogCategoriesTable,
              CatalogCategoryRow
            >,
          ),
          CatalogCategoryRow,
          PrefetchHooks Function()
        > {
  $$CatalogCategoriesTableTableManager(
    _$CatalogDatabase db,
    $CatalogCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> sourceKey = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> parentId = const Value.absent(),
                Value<int> sortIndex = const Value.absent(),
                Value<String?> dynamicSource = const Value.absent(),
                Value<String?> dynamicTimeWindow = const Value.absent(),
                Value<bool> isDvr = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogCategoriesCompanion(
                sourceKey: sourceKey,
                kind: kind,
                categoryId: categoryId,
                name: name,
                parentId: parentId,
                sortIndex: sortIndex,
                dynamicSource: dynamicSource,
                dynamicTimeWindow: dynamicTimeWindow,
                isDvr: isDvr,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sourceKey,
                required String kind,
                required String categoryId,
                required String name,
                Value<int> parentId = const Value.absent(),
                required int sortIndex,
                Value<String?> dynamicSource = const Value.absent(),
                Value<String?> dynamicTimeWindow = const Value.absent(),
                Value<bool> isDvr = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogCategoriesCompanion.insert(
                sourceKey: sourceKey,
                kind: kind,
                categoryId: categoryId,
                name: name,
                parentId: parentId,
                sortIndex: sortIndex,
                dynamicSource: dynamicSource,
                dynamicTimeWindow: dynamicTimeWindow,
                isDvr: isDvr,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogCategoriesTable, CatalogCategoryRow>(
                    table,
                  ),
                  BaseReferences<
                    _$CatalogDatabase,
                    $CatalogCategoriesTable,
                    CatalogCategoryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogCategoriesTable,
      CatalogCategoryRow,
      $$CatalogCategoriesTableFilterComposer,
      $$CatalogCategoriesTableOrderingComposer,
      $$CatalogCategoriesTableAnnotationComposer,
      $$CatalogCategoriesTableCreateCompanionBuilder,
      $$CatalogCategoriesTableUpdateCompanionBuilder,
      (
        CatalogCategoryRow,
        BaseReferences<
          _$CatalogDatabase,
          $CatalogCategoriesTable,
          CatalogCategoryRow
        >,
      ),
      CatalogCategoryRow,
      PrefetchHooks Function()
    >;
typedef $$CatalogGenresTableCreateCompanionBuilder =
    CatalogGenresCompanion Function({
      required String sourceKey,
      required String kind,
      required String genre,
      Value<int> rowid,
    });
typedef $$CatalogGenresTableUpdateCompanionBuilder =
    CatalogGenresCompanion Function({
      Value<String> sourceKey,
      Value<String> kind,
      Value<String> genre,
      Value<int> rowid,
    });

class $$CatalogGenresTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogGenresTable> {
  $$CatalogGenresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genre => $composableBuilder(
    column: $table.genre,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatalogGenresTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogGenresTable> {
  $$CatalogGenresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genre => $composableBuilder(
    column: $table.genre,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogGenresTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogGenresTable> {
  $$CatalogGenresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sourceKey =>
      $composableBuilder(column: $table.sourceKey, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get genre =>
      $composableBuilder(column: $table.genre, builder: (column) => column);
}

class $$CatalogGenresTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogGenresTable,
          CatalogGenreRow,
          $$CatalogGenresTableFilterComposer,
          $$CatalogGenresTableOrderingComposer,
          $$CatalogGenresTableAnnotationComposer,
          $$CatalogGenresTableCreateCompanionBuilder,
          $$CatalogGenresTableUpdateCompanionBuilder,
          (
            CatalogGenreRow,
            BaseReferences<
              _$CatalogDatabase,
              $CatalogGenresTable,
              CatalogGenreRow
            >,
          ),
          CatalogGenreRow,
          PrefetchHooks Function()
        > {
  $$CatalogGenresTableTableManager(
    _$CatalogDatabase db,
    $CatalogGenresTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogGenresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogGenresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogGenresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sourceKey = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> genre = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogGenresCompanion(
                sourceKey: sourceKey,
                kind: kind,
                genre: genre,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sourceKey,
                required String kind,
                required String genre,
                Value<int> rowid = const Value.absent(),
              }) => CatalogGenresCompanion.insert(
                sourceKey: sourceKey,
                kind: kind,
                genre: genre,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogGenresTable, CatalogGenreRow>(table),
                  BaseReferences<
                    _$CatalogDatabase,
                    $CatalogGenresTable,
                    CatalogGenreRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogGenresTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogGenresTable,
      CatalogGenreRow,
      $$CatalogGenresTableFilterComposer,
      $$CatalogGenresTableOrderingComposer,
      $$CatalogGenresTableAnnotationComposer,
      $$CatalogGenresTableCreateCompanionBuilder,
      $$CatalogGenresTableUpdateCompanionBuilder,
      (
        CatalogGenreRow,
        BaseReferences<_$CatalogDatabase, $CatalogGenresTable, CatalogGenreRow>,
      ),
      CatalogGenreRow,
      PrefetchHooks Function()
    >;
typedef $$EpgProgrammesTableCreateCompanionBuilder =
    EpgProgrammesCompanion Function({
      required String sourceKey,
      required String channelId,
      required int startMs,
      required int endMs,
      Value<String> title,
      Value<String?> subtitle,
      Value<String> description,
      Value<String?> iconUrl,
      Value<String?> posterUrl,
      Value<String?> backdropUrl,
      Value<String?> category,
      Value<String?> rating,
      Value<int?> season,
      Value<int?> episode,
      Value<int?> year,
      Value<bool> isNew,
      Value<bool> isPremiere,
      Value<bool> isRepeat,
      Value<bool> isPlaceholder,
      Value<int> rowid,
    });
typedef $$EpgProgrammesTableUpdateCompanionBuilder =
    EpgProgrammesCompanion Function({
      Value<String> sourceKey,
      Value<String> channelId,
      Value<int> startMs,
      Value<int> endMs,
      Value<String> title,
      Value<String?> subtitle,
      Value<String> description,
      Value<String?> iconUrl,
      Value<String?> posterUrl,
      Value<String?> backdropUrl,
      Value<String?> category,
      Value<String?> rating,
      Value<int?> season,
      Value<int?> episode,
      Value<int?> year,
      Value<bool> isNew,
      Value<bool> isPremiere,
      Value<bool> isRepeat,
      Value<bool> isPlaceholder,
      Value<int> rowid,
    });

class $$EpgProgrammesTableFilterComposer
    extends Composer<_$CatalogDatabase, $EpgProgrammesTable> {
  $$EpgProgrammesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMs => $composableBuilder(
    column: $table.startMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMs => $composableBuilder(
    column: $table.endMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconUrl => $composableBuilder(
    column: $table.iconUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get posterUrl => $composableBuilder(
    column: $table.posterUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backdropUrl => $composableBuilder(
    column: $table.backdropUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get season => $composableBuilder(
    column: $table.season,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get episode => $composableBuilder(
    column: $table.episode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNew => $composableBuilder(
    column: $table.isNew,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPremiere => $composableBuilder(
    column: $table.isPremiere,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRepeat => $composableBuilder(
    column: $table.isRepeat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPlaceholder => $composableBuilder(
    column: $table.isPlaceholder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EpgProgrammesTableOrderingComposer
    extends Composer<_$CatalogDatabase, $EpgProgrammesTable> {
  $$EpgProgrammesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelId => $composableBuilder(
    column: $table.channelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMs => $composableBuilder(
    column: $table.startMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMs => $composableBuilder(
    column: $table.endMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconUrl => $composableBuilder(
    column: $table.iconUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get posterUrl => $composableBuilder(
    column: $table.posterUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backdropUrl => $composableBuilder(
    column: $table.backdropUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get season => $composableBuilder(
    column: $table.season,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get episode => $composableBuilder(
    column: $table.episode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNew => $composableBuilder(
    column: $table.isNew,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPremiere => $composableBuilder(
    column: $table.isPremiere,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRepeat => $composableBuilder(
    column: $table.isRepeat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPlaceholder => $composableBuilder(
    column: $table.isPlaceholder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EpgProgrammesTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $EpgProgrammesTable> {
  $$EpgProgrammesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sourceKey =>
      $composableBuilder(column: $table.sourceKey, builder: (column) => column);

  GeneratedColumn<String> get channelId =>
      $composableBuilder(column: $table.channelId, builder: (column) => column);

  GeneratedColumn<int> get startMs =>
      $composableBuilder(column: $table.startMs, builder: (column) => column);

  GeneratedColumn<int> get endMs =>
      $composableBuilder(column: $table.endMs, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get subtitle =>
      $composableBuilder(column: $table.subtitle, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconUrl =>
      $composableBuilder(column: $table.iconUrl, builder: (column) => column);

  GeneratedColumn<String> get posterUrl =>
      $composableBuilder(column: $table.posterUrl, builder: (column) => column);

  GeneratedColumn<String> get backdropUrl => $composableBuilder(
    column: $table.backdropUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<int> get season =>
      $composableBuilder(column: $table.season, builder: (column) => column);

  GeneratedColumn<int> get episode =>
      $composableBuilder(column: $table.episode, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<bool> get isNew =>
      $composableBuilder(column: $table.isNew, builder: (column) => column);

  GeneratedColumn<bool> get isPremiere => $composableBuilder(
    column: $table.isPremiere,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRepeat =>
      $composableBuilder(column: $table.isRepeat, builder: (column) => column);

  GeneratedColumn<bool> get isPlaceholder => $composableBuilder(
    column: $table.isPlaceholder,
    builder: (column) => column,
  );
}

class $$EpgProgrammesTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $EpgProgrammesTable,
          EpgProgrammeRow,
          $$EpgProgrammesTableFilterComposer,
          $$EpgProgrammesTableOrderingComposer,
          $$EpgProgrammesTableAnnotationComposer,
          $$EpgProgrammesTableCreateCompanionBuilder,
          $$EpgProgrammesTableUpdateCompanionBuilder,
          (
            EpgProgrammeRow,
            BaseReferences<
              _$CatalogDatabase,
              $EpgProgrammesTable,
              EpgProgrammeRow
            >,
          ),
          EpgProgrammeRow,
          PrefetchHooks Function()
        > {
  $$EpgProgrammesTableTableManager(
    _$CatalogDatabase db,
    $EpgProgrammesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EpgProgrammesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EpgProgrammesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EpgProgrammesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sourceKey = const Value.absent(),
                Value<String> channelId = const Value.absent(),
                Value<int> startMs = const Value.absent(),
                Value<int> endMs = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> subtitle = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> iconUrl = const Value.absent(),
                Value<String?> posterUrl = const Value.absent(),
                Value<String?> backdropUrl = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> rating = const Value.absent(),
                Value<int?> season = const Value.absent(),
                Value<int?> episode = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<bool> isNew = const Value.absent(),
                Value<bool> isPremiere = const Value.absent(),
                Value<bool> isRepeat = const Value.absent(),
                Value<bool> isPlaceholder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EpgProgrammesCompanion(
                sourceKey: sourceKey,
                channelId: channelId,
                startMs: startMs,
                endMs: endMs,
                title: title,
                subtitle: subtitle,
                description: description,
                iconUrl: iconUrl,
                posterUrl: posterUrl,
                backdropUrl: backdropUrl,
                category: category,
                rating: rating,
                season: season,
                episode: episode,
                year: year,
                isNew: isNew,
                isPremiere: isPremiere,
                isRepeat: isRepeat,
                isPlaceholder: isPlaceholder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sourceKey,
                required String channelId,
                required int startMs,
                required int endMs,
                Value<String> title = const Value.absent(),
                Value<String?> subtitle = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> iconUrl = const Value.absent(),
                Value<String?> posterUrl = const Value.absent(),
                Value<String?> backdropUrl = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> rating = const Value.absent(),
                Value<int?> season = const Value.absent(),
                Value<int?> episode = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<bool> isNew = const Value.absent(),
                Value<bool> isPremiere = const Value.absent(),
                Value<bool> isRepeat = const Value.absent(),
                Value<bool> isPlaceholder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EpgProgrammesCompanion.insert(
                sourceKey: sourceKey,
                channelId: channelId,
                startMs: startMs,
                endMs: endMs,
                title: title,
                subtitle: subtitle,
                description: description,
                iconUrl: iconUrl,
                posterUrl: posterUrl,
                backdropUrl: backdropUrl,
                category: category,
                rating: rating,
                season: season,
                episode: episode,
                year: year,
                isNew: isNew,
                isPremiere: isPremiere,
                isRepeat: isRepeat,
                isPlaceholder: isPlaceholder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EpgProgrammesTable, EpgProgrammeRow>(table),
                  BaseReferences<
                    _$CatalogDatabase,
                    $EpgProgrammesTable,
                    EpgProgrammeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EpgProgrammesTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $EpgProgrammesTable,
      EpgProgrammeRow,
      $$EpgProgrammesTableFilterComposer,
      $$EpgProgrammesTableOrderingComposer,
      $$EpgProgrammesTableAnnotationComposer,
      $$EpgProgrammesTableCreateCompanionBuilder,
      $$EpgProgrammesTableUpdateCompanionBuilder,
      (
        EpgProgrammeRow,
        BaseReferences<_$CatalogDatabase, $EpgProgrammesTable, EpgProgrammeRow>,
      ),
      EpgProgrammeRow,
      PrefetchHooks Function()
    >;
typedef $$KvCacheTableCreateCompanionBuilder =
    KvCacheCompanion Function({
      required String key,
      required String value,
      required int updatedAtMs,
      Value<int> rowid,
    });
typedef $$KvCacheTableUpdateCompanionBuilder =
    KvCacheCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> updatedAtMs,
      Value<int> rowid,
    });

class $$KvCacheTableFilterComposer
    extends Composer<_$CatalogDatabase, $KvCacheTable> {
  $$KvCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KvCacheTableOrderingComposer
    extends Composer<_$CatalogDatabase, $KvCacheTable> {
  $$KvCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KvCacheTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $KvCacheTable> {
  $$KvCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => column,
  );
}

class $$KvCacheTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $KvCacheTable,
          KvCacheRow,
          $$KvCacheTableFilterComposer,
          $$KvCacheTableOrderingComposer,
          $$KvCacheTableAnnotationComposer,
          $$KvCacheTableCreateCompanionBuilder,
          $$KvCacheTableUpdateCompanionBuilder,
          (
            KvCacheRow,
            BaseReferences<_$CatalogDatabase, $KvCacheTable, KvCacheRow>,
          ),
          KvCacheRow,
          PrefetchHooks Function()
        > {
  $$KvCacheTableTableManager(_$CatalogDatabase db, $KvCacheTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KvCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KvCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KvCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> updatedAtMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KvCacheCompanion(
                key: key,
                value: value,
                updatedAtMs: updatedAtMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                required int updatedAtMs,
                Value<int> rowid = const Value.absent(),
              }) => KvCacheCompanion.insert(
                key: key,
                value: value,
                updatedAtMs: updatedAtMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KvCacheTable, KvCacheRow>(table),
                  BaseReferences<_$CatalogDatabase, $KvCacheTable, KvCacheRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KvCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $KvCacheTable,
      KvCacheRow,
      $$KvCacheTableFilterComposer,
      $$KvCacheTableOrderingComposer,
      $$KvCacheTableAnnotationComposer,
      $$KvCacheTableCreateCompanionBuilder,
      $$KvCacheTableUpdateCompanionBuilder,
      (
        KvCacheRow,
        BaseReferences<_$CatalogDatabase, $KvCacheTable, KvCacheRow>,
      ),
      KvCacheRow,
      PrefetchHooks Function()
    >;

class $CatalogDatabaseManager {
  final _$CatalogDatabase _db;
  $CatalogDatabaseManager(this._db);
  $$CatalogItemsTableTableManager get catalogItems =>
      $$CatalogItemsTableTableManager(_db, _db.catalogItems);
  $$CatalogCategoriesTableTableManager get catalogCategories =>
      $$CatalogCategoriesTableTableManager(_db, _db.catalogCategories);
  $$CatalogGenresTableTableManager get catalogGenres =>
      $$CatalogGenresTableTableManager(_db, _db.catalogGenres);
  $$EpgProgrammesTableTableManager get epgProgrammes =>
      $$EpgProgrammesTableTableManager(_db, _db.epgProgrammes);
  $$KvCacheTableTableManager get kvCache =>
      $$KvCacheTableTableManager(_db, _db.kvCache);
}
