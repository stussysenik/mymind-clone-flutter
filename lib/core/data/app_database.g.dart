// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CardsTable extends Cards with TableInfo<$CardsTable, CardRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CardType, int> type =
      GeneratedColumn<int>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<CardType>($CardsTable.$convertertype);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> tags =
      GeneratedColumn<String>(
        'tags',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($CardsTable.$convertertags);
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SourceKind, int> sourceKind =
      GeneratedColumn<int>(
        'source_kind',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<SourceKind>($CardsTable.$convertersourceKind);
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enrichedAtMeta = const VerificationMeta(
    'enrichedAt',
  );
  @override
  late final GeneratedColumn<DateTime> enrichedAt = GeneratedColumn<DateTime>(
    'enriched_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EnrichmentStage, int>
  enrichmentStage = GeneratedColumn<int>(
    'enrichment_stage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  ).withConverter<EnrichmentStage>($CardsTable.$converterenrichmentStage);
  static const VerificationMeta _enrichmentErrorMeta = const VerificationMeta(
    'enrichmentError',
  );
  @override
  late final GeneratedColumn<String> enrichmentError = GeneratedColumn<String>(
    'enrichment_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleEditedAtMeta = const VerificationMeta(
    'titleEditedAt',
  );
  @override
  late final GeneratedColumn<DateTime> titleEditedAt =
      GeneratedColumn<DateTime>(
        'title_edited_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _noteUpdatedAtMeta = const VerificationMeta(
    'noteUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> noteUpdatedAt =
      GeneratedColumn<DateTime>(
        'note_updated_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    title,
    body,
    url,
    imagePath,
    tags,
    summary,
    sourceKind,
    sourceUrl,
    createdAt,
    updatedAt,
    enrichedAt,
    enrichmentStage,
    enrichmentError,
    titleEditedAt,
    noteUpdatedAt,
    archivedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<CardRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('enriched_at')) {
      context.handle(
        _enrichedAtMeta,
        enrichedAt.isAcceptableOrUnknown(data['enriched_at']!, _enrichedAtMeta),
      );
    }
    if (data.containsKey('enrichment_error')) {
      context.handle(
        _enrichmentErrorMeta,
        enrichmentError.isAcceptableOrUnknown(
          data['enrichment_error']!,
          _enrichmentErrorMeta,
        ),
      );
    }
    if (data.containsKey('title_edited_at')) {
      context.handle(
        _titleEditedAtMeta,
        titleEditedAt.isAcceptableOrUnknown(
          data['title_edited_at']!,
          _titleEditedAtMeta,
        ),
      );
    }
    if (data.containsKey('note_updated_at')) {
      context.handle(
        _noteUpdatedAtMeta,
        noteUpdatedAt.isAcceptableOrUnknown(
          data['note_updated_at']!,
          _noteUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CardRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: $CardsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}type'],
        )!,
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      ),
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      tags: $CardsTable.$convertertags.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tags'],
        )!,
      ),
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      sourceKind: $CardsTable.$convertersourceKind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}source_kind'],
        )!,
      ),
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      enrichedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}enriched_at'],
      ),
      enrichmentStage: $CardsTable.$converterenrichmentStage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}enrichment_stage'],
        )!,
      ),
      enrichmentError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}enrichment_error'],
      ),
      titleEditedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}title_edited_at'],
      ),
      noteUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}note_updated_at'],
      ),
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $CardsTable createAlias(String alias) {
    return $CardsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CardType, int, int> $convertertype =
      const EnumIndexConverter<CardType>(CardType.values);
  static TypeConverter<List<String>, String> $convertertags =
      const StringListConverter();
  static JsonTypeConverter2<SourceKind, int, int> $convertersourceKind =
      const EnumIndexConverter<SourceKind>(SourceKind.values);
  static JsonTypeConverter2<EnrichmentStage, int, int>
  $converterenrichmentStage = const EnumIndexConverter<EnrichmentStage>(
    EnrichmentStage.values,
  );
}

class CardRow extends DataClass implements Insertable<CardRow> {
  final String id;
  final CardType type;
  final String title;
  final String body;
  final String? url;
  final String? imagePath;
  final List<String> tags;
  final String summary;
  final SourceKind sourceKind;
  final String? sourceUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? enrichedAt;
  final EnrichmentStage enrichmentStage;
  final String? enrichmentError;
  final DateTime? titleEditedAt;
  final DateTime? noteUpdatedAt;
  final DateTime? archivedAt;
  final DateTime? deletedAt;
  const CardRow({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.url,
    this.imagePath,
    required this.tags,
    required this.summary,
    required this.sourceKind,
    this.sourceUrl,
    required this.createdAt,
    required this.updatedAt,
    this.enrichedAt,
    required this.enrichmentStage,
    this.enrichmentError,
    this.titleEditedAt,
    this.noteUpdatedAt,
    this.archivedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['type'] = Variable<int>($CardsTable.$convertertype.toSql(type));
    }
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    if (!nullToAbsent || url != null) {
      map['url'] = Variable<String>(url);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    {
      map['tags'] = Variable<String>($CardsTable.$convertertags.toSql(tags));
    }
    map['summary'] = Variable<String>(summary);
    {
      map['source_kind'] = Variable<int>(
        $CardsTable.$convertersourceKind.toSql(sourceKind),
      );
    }
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || enrichedAt != null) {
      map['enriched_at'] = Variable<DateTime>(enrichedAt);
    }
    {
      map['enrichment_stage'] = Variable<int>(
        $CardsTable.$converterenrichmentStage.toSql(enrichmentStage),
      );
    }
    if (!nullToAbsent || enrichmentError != null) {
      map['enrichment_error'] = Variable<String>(enrichmentError);
    }
    if (!nullToAbsent || titleEditedAt != null) {
      map['title_edited_at'] = Variable<DateTime>(titleEditedAt);
    }
    if (!nullToAbsent || noteUpdatedAt != null) {
      map['note_updated_at'] = Variable<DateTime>(noteUpdatedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  CardsCompanion toCompanion(bool nullToAbsent) {
    return CardsCompanion(
      id: Value(id),
      type: Value(type),
      title: Value(title),
      body: Value(body),
      url: url == null && nullToAbsent ? const Value.absent() : Value(url),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      tags: Value(tags),
      summary: Value(summary),
      sourceKind: Value(sourceKind),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      enrichedAt: enrichedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(enrichedAt),
      enrichmentStage: Value(enrichmentStage),
      enrichmentError: enrichmentError == null && nullToAbsent
          ? const Value.absent()
          : Value(enrichmentError),
      titleEditedAt: titleEditedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(titleEditedAt),
      noteUpdatedAt: noteUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(noteUpdatedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory CardRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardRow(
      id: serializer.fromJson<String>(json['id']),
      type: $CardsTable.$convertertype.fromJson(
        serializer.fromJson<int>(json['type']),
      ),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      url: serializer.fromJson<String?>(json['url']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      tags: serializer.fromJson<List<String>>(json['tags']),
      summary: serializer.fromJson<String>(json['summary']),
      sourceKind: $CardsTable.$convertersourceKind.fromJson(
        serializer.fromJson<int>(json['sourceKind']),
      ),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      enrichedAt: serializer.fromJson<DateTime?>(json['enrichedAt']),
      enrichmentStage: $CardsTable.$converterenrichmentStage.fromJson(
        serializer.fromJson<int>(json['enrichmentStage']),
      ),
      enrichmentError: serializer.fromJson<String?>(json['enrichmentError']),
      titleEditedAt: serializer.fromJson<DateTime?>(json['titleEditedAt']),
      noteUpdatedAt: serializer.fromJson<DateTime?>(json['noteUpdatedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<int>($CardsTable.$convertertype.toJson(type)),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'url': serializer.toJson<String?>(url),
      'imagePath': serializer.toJson<String?>(imagePath),
      'tags': serializer.toJson<List<String>>(tags),
      'summary': serializer.toJson<String>(summary),
      'sourceKind': serializer.toJson<int>(
        $CardsTable.$convertersourceKind.toJson(sourceKind),
      ),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'enrichedAt': serializer.toJson<DateTime?>(enrichedAt),
      'enrichmentStage': serializer.toJson<int>(
        $CardsTable.$converterenrichmentStage.toJson(enrichmentStage),
      ),
      'enrichmentError': serializer.toJson<String?>(enrichmentError),
      'titleEditedAt': serializer.toJson<DateTime?>(titleEditedAt),
      'noteUpdatedAt': serializer.toJson<DateTime?>(noteUpdatedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  CardRow copyWith({
    String? id,
    CardType? type,
    String? title,
    String? body,
    Value<String?> url = const Value.absent(),
    Value<String?> imagePath = const Value.absent(),
    List<String>? tags,
    String? summary,
    SourceKind? sourceKind,
    Value<String?> sourceUrl = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> enrichedAt = const Value.absent(),
    EnrichmentStage? enrichmentStage,
    Value<String?> enrichmentError = const Value.absent(),
    Value<DateTime?> titleEditedAt = const Value.absent(),
    Value<DateTime?> noteUpdatedAt = const Value.absent(),
    Value<DateTime?> archivedAt = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => CardRow(
    id: id ?? this.id,
    type: type ?? this.type,
    title: title ?? this.title,
    body: body ?? this.body,
    url: url.present ? url.value : this.url,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    tags: tags ?? this.tags,
    summary: summary ?? this.summary,
    sourceKind: sourceKind ?? this.sourceKind,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    enrichedAt: enrichedAt.present ? enrichedAt.value : this.enrichedAt,
    enrichmentStage: enrichmentStage ?? this.enrichmentStage,
    enrichmentError: enrichmentError.present
        ? enrichmentError.value
        : this.enrichmentError,
    titleEditedAt: titleEditedAt.present
        ? titleEditedAt.value
        : this.titleEditedAt,
    noteUpdatedAt: noteUpdatedAt.present
        ? noteUpdatedAt.value
        : this.noteUpdatedAt,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  CardRow copyWithCompanion(CardsCompanion data) {
    return CardRow(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      url: data.url.present ? data.url.value : this.url,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      tags: data.tags.present ? data.tags.value : this.tags,
      summary: data.summary.present ? data.summary.value : this.summary,
      sourceKind: data.sourceKind.present
          ? data.sourceKind.value
          : this.sourceKind,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      enrichedAt: data.enrichedAt.present
          ? data.enrichedAt.value
          : this.enrichedAt,
      enrichmentStage: data.enrichmentStage.present
          ? data.enrichmentStage.value
          : this.enrichmentStage,
      enrichmentError: data.enrichmentError.present
          ? data.enrichmentError.value
          : this.enrichmentError,
      titleEditedAt: data.titleEditedAt.present
          ? data.titleEditedAt.value
          : this.titleEditedAt,
      noteUpdatedAt: data.noteUpdatedAt.present
          ? data.noteUpdatedAt.value
          : this.noteUpdatedAt,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardRow(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('url: $url, ')
          ..write('imagePath: $imagePath, ')
          ..write('tags: $tags, ')
          ..write('summary: $summary, ')
          ..write('sourceKind: $sourceKind, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('enrichedAt: $enrichedAt, ')
          ..write('enrichmentStage: $enrichmentStage, ')
          ..write('enrichmentError: $enrichmentError, ')
          ..write('titleEditedAt: $titleEditedAt, ')
          ..write('noteUpdatedAt: $noteUpdatedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    title,
    body,
    url,
    imagePath,
    tags,
    summary,
    sourceKind,
    sourceUrl,
    createdAt,
    updatedAt,
    enrichedAt,
    enrichmentStage,
    enrichmentError,
    titleEditedAt,
    noteUpdatedAt,
    archivedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardRow &&
          other.id == this.id &&
          other.type == this.type &&
          other.title == this.title &&
          other.body == this.body &&
          other.url == this.url &&
          other.imagePath == this.imagePath &&
          other.tags == this.tags &&
          other.summary == this.summary &&
          other.sourceKind == this.sourceKind &&
          other.sourceUrl == this.sourceUrl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.enrichedAt == this.enrichedAt &&
          other.enrichmentStage == this.enrichmentStage &&
          other.enrichmentError == this.enrichmentError &&
          other.titleEditedAt == this.titleEditedAt &&
          other.noteUpdatedAt == this.noteUpdatedAt &&
          other.archivedAt == this.archivedAt &&
          other.deletedAt == this.deletedAt);
}

class CardsCompanion extends UpdateCompanion<CardRow> {
  final Value<String> id;
  final Value<CardType> type;
  final Value<String> title;
  final Value<String> body;
  final Value<String?> url;
  final Value<String?> imagePath;
  final Value<List<String>> tags;
  final Value<String> summary;
  final Value<SourceKind> sourceKind;
  final Value<String?> sourceUrl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> enrichedAt;
  final Value<EnrichmentStage> enrichmentStage;
  final Value<String?> enrichmentError;
  final Value<DateTime?> titleEditedAt;
  final Value<DateTime?> noteUpdatedAt;
  final Value<DateTime?> archivedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const CardsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.url = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.tags = const Value.absent(),
    this.summary = const Value.absent(),
    this.sourceKind = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.enrichedAt = const Value.absent(),
    this.enrichmentStage = const Value.absent(),
    this.enrichmentError = const Value.absent(),
    this.titleEditedAt = const Value.absent(),
    this.noteUpdatedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CardsCompanion.insert({
    required String id,
    required CardType type,
    required String title,
    required String body,
    this.url = const Value.absent(),
    this.imagePath = const Value.absent(),
    required List<String> tags,
    required String summary,
    required SourceKind sourceKind,
    this.sourceUrl = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.enrichedAt = const Value.absent(),
    required EnrichmentStage enrichmentStage,
    this.enrichmentError = const Value.absent(),
    this.titleEditedAt = const Value.absent(),
    this.noteUpdatedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       title = Value(title),
       body = Value(body),
       tags = Value(tags),
       summary = Value(summary),
       sourceKind = Value(sourceKind),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       enrichmentStage = Value(enrichmentStage);
  static Insertable<CardRow> custom({
    Expression<String>? id,
    Expression<int>? type,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? url,
    Expression<String>? imagePath,
    Expression<String>? tags,
    Expression<String>? summary,
    Expression<int>? sourceKind,
    Expression<String>? sourceUrl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? enrichedAt,
    Expression<int>? enrichmentStage,
    Expression<String>? enrichmentError,
    Expression<DateTime>? titleEditedAt,
    Expression<DateTime>? noteUpdatedAt,
    Expression<DateTime>? archivedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (url != null) 'url': url,
      if (imagePath != null) 'image_path': imagePath,
      if (tags != null) 'tags': tags,
      if (summary != null) 'summary': summary,
      if (sourceKind != null) 'source_kind': sourceKind,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (enrichedAt != null) 'enriched_at': enrichedAt,
      if (enrichmentStage != null) 'enrichment_stage': enrichmentStage,
      if (enrichmentError != null) 'enrichment_error': enrichmentError,
      if (titleEditedAt != null) 'title_edited_at': titleEditedAt,
      if (noteUpdatedAt != null) 'note_updated_at': noteUpdatedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CardsCompanion copyWith({
    Value<String>? id,
    Value<CardType>? type,
    Value<String>? title,
    Value<String>? body,
    Value<String?>? url,
    Value<String?>? imagePath,
    Value<List<String>>? tags,
    Value<String>? summary,
    Value<SourceKind>? sourceKind,
    Value<String?>? sourceUrl,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? enrichedAt,
    Value<EnrichmentStage>? enrichmentStage,
    Value<String?>? enrichmentError,
    Value<DateTime?>? titleEditedAt,
    Value<DateTime?>? noteUpdatedAt,
    Value<DateTime?>? archivedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return CardsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      url: url ?? this.url,
      imagePath: imagePath ?? this.imagePath,
      tags: tags ?? this.tags,
      summary: summary ?? this.summary,
      sourceKind: sourceKind ?? this.sourceKind,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      enrichedAt: enrichedAt ?? this.enrichedAt,
      enrichmentStage: enrichmentStage ?? this.enrichmentStage,
      enrichmentError: enrichmentError ?? this.enrichmentError,
      titleEditedAt: titleEditedAt ?? this.titleEditedAt,
      noteUpdatedAt: noteUpdatedAt ?? this.noteUpdatedAt,
      archivedAt: archivedAt ?? this.archivedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<int>($CardsTable.$convertertype.toSql(type.value));
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(
        $CardsTable.$convertertags.toSql(tags.value),
      );
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (sourceKind.present) {
      map['source_kind'] = Variable<int>(
        $CardsTable.$convertersourceKind.toSql(sourceKind.value),
      );
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (enrichedAt.present) {
      map['enriched_at'] = Variable<DateTime>(enrichedAt.value);
    }
    if (enrichmentStage.present) {
      map['enrichment_stage'] = Variable<int>(
        $CardsTable.$converterenrichmentStage.toSql(enrichmentStage.value),
      );
    }
    if (enrichmentError.present) {
      map['enrichment_error'] = Variable<String>(enrichmentError.value);
    }
    if (titleEditedAt.present) {
      map['title_edited_at'] = Variable<DateTime>(titleEditedAt.value);
    }
    if (noteUpdatedAt.present) {
      map['note_updated_at'] = Variable<DateTime>(noteUpdatedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('url: $url, ')
          ..write('imagePath: $imagePath, ')
          ..write('tags: $tags, ')
          ..write('summary: $summary, ')
          ..write('sourceKind: $sourceKind, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('enrichedAt: $enrichedAt, ')
          ..write('enrichmentStage: $enrichmentStage, ')
          ..write('enrichmentError: $enrichmentError, ')
          ..write('titleEditedAt: $titleEditedAt, ')
          ..write('noteUpdatedAt: $noteUpdatedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CardsTable cards = $CardsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cards];
}

typedef $$CardsTableCreateCompanionBuilder =
    CardsCompanion Function({
      required String id,
      required CardType type,
      required String title,
      required String body,
      Value<String?> url,
      Value<String?> imagePath,
      required List<String> tags,
      required String summary,
      required SourceKind sourceKind,
      Value<String?> sourceUrl,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> enrichedAt,
      required EnrichmentStage enrichmentStage,
      Value<String?> enrichmentError,
      Value<DateTime?> titleEditedAt,
      Value<DateTime?> noteUpdatedAt,
      Value<DateTime?> archivedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$CardsTableUpdateCompanionBuilder =
    CardsCompanion Function({
      Value<String> id,
      Value<CardType> type,
      Value<String> title,
      Value<String> body,
      Value<String?> url,
      Value<String?> imagePath,
      Value<List<String>> tags,
      Value<String> summary,
      Value<SourceKind> sourceKind,
      Value<String?> sourceUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> enrichedAt,
      Value<EnrichmentStage> enrichmentStage,
      Value<String?> enrichmentError,
      Value<DateTime?> titleEditedAt,
      Value<DateTime?> noteUpdatedAt,
      Value<DateTime?> archivedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$CardsTableFilterComposer extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CardType, CardType, int> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get tags =>
      $composableBuilder(
        column: $table.tags,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SourceKind, SourceKind, int> get sourceKind =>
      $composableBuilder(
        column: $table.sourceKind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get enrichedAt => $composableBuilder(
    column: $table.enrichedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EnrichmentStage, EnrichmentStage, int>
  get enrichmentStage => $composableBuilder(
    column: $table.enrichmentStage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get enrichmentError => $composableBuilder(
    column: $table.enrichmentError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get titleEditedAt => $composableBuilder(
    column: $table.titleEditedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get noteUpdatedAt => $composableBuilder(
    column: $table.noteUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CardsTableOrderingComposer
    extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceKind => $composableBuilder(
    column: $table.sourceKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get enrichedAt => $composableBuilder(
    column: $table.enrichedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get enrichmentStage => $composableBuilder(
    column: $table.enrichmentStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enrichmentError => $composableBuilder(
    column: $table.enrichmentError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get titleEditedAt => $composableBuilder(
    column: $table.titleEditedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get noteUpdatedAt => $composableBuilder(
    column: $table.noteUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CardType, int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SourceKind, int> get sourceKind =>
      $composableBuilder(
        column: $table.sourceKind,
        builder: (column) => column,
      );

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get enrichedAt => $composableBuilder(
    column: $table.enrichedAt,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<EnrichmentStage, int> get enrichmentStage =>
      $composableBuilder(
        column: $table.enrichmentStage,
        builder: (column) => column,
      );

  GeneratedColumn<String> get enrichmentError => $composableBuilder(
    column: $table.enrichmentError,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get titleEditedAt => $composableBuilder(
    column: $table.titleEditedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get noteUpdatedAt => $composableBuilder(
    column: $table.noteUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$CardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CardsTable,
          CardRow,
          $$CardsTableFilterComposer,
          $$CardsTableOrderingComposer,
          $$CardsTableAnnotationComposer,
          $$CardsTableCreateCompanionBuilder,
          $$CardsTableUpdateCompanionBuilder,
          (CardRow, BaseReferences<_$AppDatabase, $CardsTable, CardRow>),
          CardRow,
          PrefetchHooks Function()
        > {
  $$CardsTableTableManager(_$AppDatabase db, $CardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<CardType> type = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String?> url = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<List<String>> tags = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<SourceKind> sourceKind = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> enrichedAt = const Value.absent(),
                Value<EnrichmentStage> enrichmentStage = const Value.absent(),
                Value<String?> enrichmentError = const Value.absent(),
                Value<DateTime?> titleEditedAt = const Value.absent(),
                Value<DateTime?> noteUpdatedAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CardsCompanion(
                id: id,
                type: type,
                title: title,
                body: body,
                url: url,
                imagePath: imagePath,
                tags: tags,
                summary: summary,
                sourceKind: sourceKind,
                sourceUrl: sourceUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                enrichedAt: enrichedAt,
                enrichmentStage: enrichmentStage,
                enrichmentError: enrichmentError,
                titleEditedAt: titleEditedAt,
                noteUpdatedAt: noteUpdatedAt,
                archivedAt: archivedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required CardType type,
                required String title,
                required String body,
                Value<String?> url = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                required List<String> tags,
                required String summary,
                required SourceKind sourceKind,
                Value<String?> sourceUrl = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> enrichedAt = const Value.absent(),
                required EnrichmentStage enrichmentStage,
                Value<String?> enrichmentError = const Value.absent(),
                Value<DateTime?> titleEditedAt = const Value.absent(),
                Value<DateTime?> noteUpdatedAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CardsCompanion.insert(
                id: id,
                type: type,
                title: title,
                body: body,
                url: url,
                imagePath: imagePath,
                tags: tags,
                summary: summary,
                sourceKind: sourceKind,
                sourceUrl: sourceUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                enrichedAt: enrichedAt,
                enrichmentStage: enrichmentStage,
                enrichmentError: enrichmentError,
                titleEditedAt: titleEditedAt,
                noteUpdatedAt: noteUpdatedAt,
                archivedAt: archivedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CardsTable,
      CardRow,
      $$CardsTableFilterComposer,
      $$CardsTableOrderingComposer,
      $$CardsTableAnnotationComposer,
      $$CardsTableCreateCompanionBuilder,
      $$CardsTableUpdateCompanionBuilder,
      (CardRow, BaseReferences<_$AppDatabase, $CardsTable, CardRow>),
      CardRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CardsTableTableManager get cards =>
      $$CardsTableTableManager(_db, _db.cards);
}
