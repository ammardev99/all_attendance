// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $WorkspacesTable extends Workspaces
    with TableInfo<$WorkspacesTable, Workspace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkspacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($WorkspacesTable.$convertermetaJson);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _logoPathMeta = const VerificationMeta(
    'logoPath',
  );
  @override
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
    'logo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyUnitMeta = const VerificationMeta(
    'currencyUnit',
  );
  @override
  late final GeneratedColumn<String> currencyUnit = GeneratedColumn<String>(
    'currency_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('USD'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    name,
    category,
    logoPath,
    currencyUnit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workspaces';
  @override
  VerificationContext validateIntegrity(
    Insertable<Workspace> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('logo_path')) {
      context.handle(
        _logoPathMeta,
        logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta),
      );
    }
    if (data.containsKey('currency_unit')) {
      context.handle(
        _currencyUnitMeta,
        currencyUnit.isAcceptableOrUnknown(
          data['currency_unit']!,
          _currencyUnitMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Workspace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Workspace(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $WorkspacesTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      logoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_path'],
      ),
      currencyUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_unit'],
      )!,
    );
  }

  @override
  $WorkspacesTable createAlias(String alias) {
    return $WorkspacesTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class Workspace extends DataClass implements Insertable<Workspace> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String name;
  final String category;
  final String? logoPath;
  final String currencyUnit;
  const Workspace({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.name,
    required this.category,
    this.logoPath,
    required this.currencyUnit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $WorkspacesTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    map['currency_unit'] = Variable<String>(currencyUnit);
    return map;
  }

  WorkspacesCompanion toCompanion(bool nullToAbsent) {
    return WorkspacesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      name: Value(name),
      category: Value(category),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
      currencyUnit: Value(currencyUnit),
    );
  }

  factory Workspace.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Workspace(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      logoPath: serializer.fromJson<String?>(json['logoPath']),
      currencyUnit: serializer.fromJson<String>(json['currencyUnit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'logoPath': serializer.toJson<String?>(logoPath),
      'currencyUnit': serializer.toJson<String>(currencyUnit),
    };
  }

  Workspace copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? name,
    String? category,
    Value<String?> logoPath = const Value.absent(),
    String? currencyUnit,
  }) => Workspace(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    name: name ?? this.name,
    category: category ?? this.category,
    logoPath: logoPath.present ? logoPath.value : this.logoPath,
    currencyUnit: currencyUnit ?? this.currencyUnit,
  );
  Workspace copyWithCompanion(WorkspacesCompanion data) {
    return Workspace(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
      currencyUnit: data.currencyUnit.present
          ? data.currencyUnit.value
          : this.currencyUnit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Workspace(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('logoPath: $logoPath, ')
          ..write('currencyUnit: $currencyUnit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    name,
    category,
    logoPath,
    currencyUnit,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Workspace &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.name == this.name &&
          other.category == this.category &&
          other.logoPath == this.logoPath &&
          other.currencyUnit == this.currencyUnit);
}

class WorkspacesCompanion extends UpdateCompanion<Workspace> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> name;
  final Value<String> category;
  final Value<String?> logoPath;
  final Value<String> currencyUnit;
  final Value<int> rowid;
  const WorkspacesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.currencyUnit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkspacesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String name,
    this.category = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.currencyUnit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name);
  static Insertable<Workspace> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? logoPath,
    Expression<String>? currencyUnit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (logoPath != null) 'logo_path': logoPath,
      if (currencyUnit != null) 'currency_unit': currencyUnit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkspacesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? name,
    Value<String>? category,
    Value<String?>? logoPath,
    Value<String>? currencyUnit,
    Value<int>? rowid,
  }) {
    return WorkspacesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      name: name ?? this.name,
      category: category ?? this.category,
      logoPath: logoPath ?? this.logoPath,
      currencyUnit: currencyUnit ?? this.currencyUnit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $WorkspacesTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    if (currencyUnit.present) {
      map['currency_unit'] = Variable<String>(currencyUnit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkspacesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('logoPath: $logoPath, ')
          ..write('currencyUnit: $currencyUnit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AdminProfilesTable extends AdminProfiles
    with TableInfo<$AdminProfilesTable, AdminProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdminProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($AdminProfilesTable.$convertermetaJson);
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta(
    'workspaceId',
  );
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workspaces (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Admin'),
  );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('owner'),
  );
  static const VerificationMeta _allowedGroupIdsJsonMeta =
      const VerificationMeta('allowedGroupIdsJson');
  @override
  late final GeneratedColumn<String> allowedGroupIdsJson =
      GeneratedColumn<String>(
        'allowed_group_ids_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    name,
    pinHash,
    role,
    allowedGroupIdsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'admin_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdminProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('workspace_id')) {
      context.handle(
        _workspaceIdMeta,
        workspaceId.isAcceptableOrUnknown(
          data['workspace_id']!,
          _workspaceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('allowed_group_ids_json')) {
      context.handle(
        _allowedGroupIdsJsonMeta,
        allowedGroupIdsJson.isAcceptableOrUnknown(
          data['allowed_group_ids_json']!,
          _allowedGroupIdsJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdminProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdminProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $AdminProfilesTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      workspaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workspace_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      allowedGroupIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allowed_group_ids_json'],
      ),
    );
  }

  @override
  $AdminProfilesTable createAlias(String alias) {
    return $AdminProfilesTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class AdminProfile extends DataClass implements Insertable<AdminProfile> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String workspaceId;
  final String name;
  final String? pinHash;
  final String role;
  final String? allowedGroupIdsJson;
  const AdminProfile({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.workspaceId,
    required this.name,
    this.pinHash,
    required this.role,
    this.allowedGroupIdsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $AdminProfilesTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['workspace_id'] = Variable<String>(workspaceId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    map['role'] = Variable<String>(role);
    if (!nullToAbsent || allowedGroupIdsJson != null) {
      map['allowed_group_ids_json'] = Variable<String>(allowedGroupIdsJson);
    }
    return map;
  }

  AdminProfilesCompanion toCompanion(bool nullToAbsent) {
    return AdminProfilesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      workspaceId: Value(workspaceId),
      name: Value(name),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      role: Value(role),
      allowedGroupIdsJson: allowedGroupIdsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(allowedGroupIdsJson),
    );
  }

  factory AdminProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AdminProfile(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      name: serializer.fromJson<String>(json['name']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      role: serializer.fromJson<String>(json['role']),
      allowedGroupIdsJson: serializer.fromJson<String?>(
        json['allowedGroupIdsJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'name': serializer.toJson<String>(name),
      'pinHash': serializer.toJson<String?>(pinHash),
      'role': serializer.toJson<String>(role),
      'allowedGroupIdsJson': serializer.toJson<String?>(allowedGroupIdsJson),
    };
  }

  AdminProfile copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? workspaceId,
    String? name,
    Value<String?> pinHash = const Value.absent(),
    String? role,
    Value<String?> allowedGroupIdsJson = const Value.absent(),
  }) => AdminProfile(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    workspaceId: workspaceId ?? this.workspaceId,
    name: name ?? this.name,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
    role: role ?? this.role,
    allowedGroupIdsJson: allowedGroupIdsJson.present
        ? allowedGroupIdsJson.value
        : this.allowedGroupIdsJson,
  );
  AdminProfile copyWithCompanion(AdminProfilesCompanion data) {
    return AdminProfile(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      workspaceId: data.workspaceId.present
          ? data.workspaceId.value
          : this.workspaceId,
      name: data.name.present ? data.name.value : this.name,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      role: data.role.present ? data.role.value : this.role,
      allowedGroupIdsJson: data.allowedGroupIdsJson.present
          ? data.allowedGroupIdsJson.value
          : this.allowedGroupIdsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AdminProfile(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('pinHash: $pinHash, ')
          ..write('role: $role, ')
          ..write('allowedGroupIdsJson: $allowedGroupIdsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    name,
    pinHash,
    role,
    allowedGroupIdsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AdminProfile &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.workspaceId == this.workspaceId &&
          other.name == this.name &&
          other.pinHash == this.pinHash &&
          other.role == this.role &&
          other.allowedGroupIdsJson == this.allowedGroupIdsJson);
}

class AdminProfilesCompanion extends UpdateCompanion<AdminProfile> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> workspaceId;
  final Value<String> name;
  final Value<String?> pinHash;
  final Value<String> role;
  final Value<String?> allowedGroupIdsJson;
  final Value<int> rowid;
  const AdminProfilesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.name = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.role = const Value.absent(),
    this.allowedGroupIdsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AdminProfilesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String workspaceId,
    this.name = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.role = const Value.absent(),
    this.allowedGroupIdsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       workspaceId = Value(workspaceId);
  static Insertable<AdminProfile> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? workspaceId,
    Expression<String>? name,
    Expression<String>? pinHash,
    Expression<String>? role,
    Expression<String>? allowedGroupIdsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (name != null) 'name': name,
      if (pinHash != null) 'pin_hash': pinHash,
      if (role != null) 'role': role,
      if (allowedGroupIdsJson != null)
        'allowed_group_ids_json': allowedGroupIdsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AdminProfilesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? workspaceId,
    Value<String>? name,
    Value<String?>? pinHash,
    Value<String>? role,
    Value<String?>? allowedGroupIdsJson,
    Value<int>? rowid,
  }) {
    return AdminProfilesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      workspaceId: workspaceId ?? this.workspaceId,
      name: name ?? this.name,
      pinHash: pinHash ?? this.pinHash,
      role: role ?? this.role,
      allowedGroupIdsJson: allowedGroupIdsJson ?? this.allowedGroupIdsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $AdminProfilesTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (allowedGroupIdsJson.present) {
      map['allowed_group_ids_json'] = Variable<String>(
        allowedGroupIdsJson.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdminProfilesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('pinHash: $pinHash, ')
          ..write('role: $role, ')
          ..write('allowedGroupIdsJson: $allowedGroupIdsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GroupsTable extends Groups with TableInfo<$GroupsTable, Group> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($GroupsTable.$convertermetaJson);
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta(
    'workspaceId',
  );
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workspaces (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelPresetMeta = const VerificationMeta(
    'labelPreset',
  );
  @override
  late final GeneratedColumn<String> labelPreset = GeneratedColumn<String>(
    'label_preset',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('group'),
  );
  static const VerificationMeta _memberIdPrefixMeta = const VerificationMeta(
    'memberIdPrefix',
  );
  @override
  late final GeneratedColumn<String> memberIdPrefix = GeneratedColumn<String>(
    'member_id_prefix',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<int> archivedAt = GeneratedColumn<int>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    name,
    labelPreset,
    memberIdPrefix,
    status,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<Group> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('workspace_id')) {
      context.handle(
        _workspaceIdMeta,
        workspaceId.isAcceptableOrUnknown(
          data['workspace_id']!,
          _workspaceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('label_preset')) {
      context.handle(
        _labelPresetMeta,
        labelPreset.isAcceptableOrUnknown(
          data['label_preset']!,
          _labelPresetMeta,
        ),
      );
    }
    if (data.containsKey('member_id_prefix')) {
      context.handle(
        _memberIdPrefixMeta,
        memberIdPrefix.isAcceptableOrUnknown(
          data['member_id_prefix']!,
          _memberIdPrefixMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_memberIdPrefixMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Group map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Group(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $GroupsTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      workspaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workspace_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      labelPreset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label_preset'],
      )!,
      memberIdPrefix: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id_prefix'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $GroupsTable createAlias(String alias) {
    return $GroupsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class Group extends DataClass implements Insertable<Group> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String workspaceId;
  final String name;
  final String labelPreset;
  final String memberIdPrefix;
  final String status;
  final int? archivedAt;
  const Group({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.workspaceId,
    required this.name,
    required this.labelPreset,
    required this.memberIdPrefix,
    required this.status,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $GroupsTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['workspace_id'] = Variable<String>(workspaceId);
    map['name'] = Variable<String>(name);
    map['label_preset'] = Variable<String>(labelPreset);
    map['member_id_prefix'] = Variable<String>(memberIdPrefix);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<int>(archivedAt);
    }
    return map;
  }

  GroupsCompanion toCompanion(bool nullToAbsent) {
    return GroupsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      workspaceId: Value(workspaceId),
      name: Value(name),
      labelPreset: Value(labelPreset),
      memberIdPrefix: Value(memberIdPrefix),
      status: Value(status),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory Group.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Group(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      name: serializer.fromJson<String>(json['name']),
      labelPreset: serializer.fromJson<String>(json['labelPreset']),
      memberIdPrefix: serializer.fromJson<String>(json['memberIdPrefix']),
      status: serializer.fromJson<String>(json['status']),
      archivedAt: serializer.fromJson<int?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'name': serializer.toJson<String>(name),
      'labelPreset': serializer.toJson<String>(labelPreset),
      'memberIdPrefix': serializer.toJson<String>(memberIdPrefix),
      'status': serializer.toJson<String>(status),
      'archivedAt': serializer.toJson<int?>(archivedAt),
    };
  }

  Group copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? workspaceId,
    String? name,
    String? labelPreset,
    String? memberIdPrefix,
    String? status,
    Value<int?> archivedAt = const Value.absent(),
  }) => Group(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    workspaceId: workspaceId ?? this.workspaceId,
    name: name ?? this.name,
    labelPreset: labelPreset ?? this.labelPreset,
    memberIdPrefix: memberIdPrefix ?? this.memberIdPrefix,
    status: status ?? this.status,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  Group copyWithCompanion(GroupsCompanion data) {
    return Group(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      workspaceId: data.workspaceId.present
          ? data.workspaceId.value
          : this.workspaceId,
      name: data.name.present ? data.name.value : this.name,
      labelPreset: data.labelPreset.present
          ? data.labelPreset.value
          : this.labelPreset,
      memberIdPrefix: data.memberIdPrefix.present
          ? data.memberIdPrefix.value
          : this.memberIdPrefix,
      status: data.status.present ? data.status.value : this.status,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Group(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('labelPreset: $labelPreset, ')
          ..write('memberIdPrefix: $memberIdPrefix, ')
          ..write('status: $status, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    name,
    labelPreset,
    memberIdPrefix,
    status,
    archivedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Group &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.workspaceId == this.workspaceId &&
          other.name == this.name &&
          other.labelPreset == this.labelPreset &&
          other.memberIdPrefix == this.memberIdPrefix &&
          other.status == this.status &&
          other.archivedAt == this.archivedAt);
}

class GroupsCompanion extends UpdateCompanion<Group> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> workspaceId;
  final Value<String> name;
  final Value<String> labelPreset;
  final Value<String> memberIdPrefix;
  final Value<String> status;
  final Value<int?> archivedAt;
  final Value<int> rowid;
  const GroupsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.name = const Value.absent(),
    this.labelPreset = const Value.absent(),
    this.memberIdPrefix = const Value.absent(),
    this.status = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GroupsCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String workspaceId,
    required String name,
    this.labelPreset = const Value.absent(),
    required String memberIdPrefix,
    this.status = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       workspaceId = Value(workspaceId),
       name = Value(name),
       memberIdPrefix = Value(memberIdPrefix);
  static Insertable<Group> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? workspaceId,
    Expression<String>? name,
    Expression<String>? labelPreset,
    Expression<String>? memberIdPrefix,
    Expression<String>? status,
    Expression<int>? archivedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (name != null) 'name': name,
      if (labelPreset != null) 'label_preset': labelPreset,
      if (memberIdPrefix != null) 'member_id_prefix': memberIdPrefix,
      if (status != null) 'status': status,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GroupsCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? workspaceId,
    Value<String>? name,
    Value<String>? labelPreset,
    Value<String>? memberIdPrefix,
    Value<String>? status,
    Value<int?>? archivedAt,
    Value<int>? rowid,
  }) {
    return GroupsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      workspaceId: workspaceId ?? this.workspaceId,
      name: name ?? this.name,
      labelPreset: labelPreset ?? this.labelPreset,
      memberIdPrefix: memberIdPrefix ?? this.memberIdPrefix,
      status: status ?? this.status,
      archivedAt: archivedAt ?? this.archivedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $GroupsTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (labelPreset.present) {
      map['label_preset'] = Variable<String>(labelPreset.value);
    }
    if (memberIdPrefix.present) {
      map['member_id_prefix'] = Variable<String>(memberIdPrefix.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<int>(archivedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GroupsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('labelPreset: $labelPreset, ')
          ..write('memberIdPrefix: $memberIdPrefix, ')
          ..write('status: $status, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MembersTable extends Members with TableInfo<$MembersTable, Member> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($MembersTable.$convertermetaJson);
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta(
    'workspaceId',
  );
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workspaces (id)',
    ),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id)',
    ),
  );
  static const VerificationMeta _memberCodeMeta = const VerificationMeta(
    'memberCode',
  );
  @override
  late final GeneratedColumn<String> memberCode = GeneratedColumn<String>(
    'member_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> tagsJson =
      GeneratedColumn<String>(
        'tags_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($MembersTable.$convertertagsJson);
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dobMeta = const VerificationMeta('dob');
  @override
  late final GeneratedColumn<String> dob = GeneratedColumn<String>(
    'dob',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emergencyContactMeta = const VerificationMeta(
    'emergencyContact',
  );
  @override
  late final GeneratedColumn<String> emergencyContact = GeneratedColumn<String>(
    'emergency_contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bloodGroupMeta = const VerificationMeta(
    'bloodGroup',
  );
  @override
  late final GeneratedColumn<String> bloodGroup = GeneratedColumn<String>(
    'blood_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payRateMeta = const VerificationMeta(
    'payRate',
  );
  @override
  late final GeneratedColumn<int> payRate = GeneratedColumn<int>(
    'pay_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _workPatternMeta = const VerificationMeta(
    'workPattern',
  );
  @override
  late final GeneratedColumn<String> workPattern = GeneratedColumn<String>(
    'work_pattern',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    groupId,
    memberCode,
    fullName,
    phone,
    tagsJson,
    isActive,
    gender,
    dob,
    address,
    emergencyContact,
    bloodGroup,
    payRate,
    workPattern,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'members';
  @override
  VerificationContext validateIntegrity(
    Insertable<Member> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('workspace_id')) {
      context.handle(
        _workspaceIdMeta,
        workspaceId.isAcceptableOrUnknown(
          data['workspace_id']!,
          _workspaceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('member_code')) {
      context.handle(
        _memberCodeMeta,
        memberCode.isAcceptableOrUnknown(data['member_code']!, _memberCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_memberCodeMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    context.handle(_tagsJsonMeta, const VerificationResult.success());
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('dob')) {
      context.handle(
        _dobMeta,
        dob.isAcceptableOrUnknown(data['dob']!, _dobMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('emergency_contact')) {
      context.handle(
        _emergencyContactMeta,
        emergencyContact.isAcceptableOrUnknown(
          data['emergency_contact']!,
          _emergencyContactMeta,
        ),
      );
    }
    if (data.containsKey('blood_group')) {
      context.handle(
        _bloodGroupMeta,
        bloodGroup.isAcceptableOrUnknown(data['blood_group']!, _bloodGroupMeta),
      );
    }
    if (data.containsKey('pay_rate')) {
      context.handle(
        _payRateMeta,
        payRate.isAcceptableOrUnknown(data['pay_rate']!, _payRateMeta),
      );
    }
    if (data.containsKey('work_pattern')) {
      context.handle(
        _workPatternMeta,
        workPattern.isAcceptableOrUnknown(
          data['work_pattern']!,
          _workPatternMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Member map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Member(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $MembersTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      workspaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workspace_id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      memberCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_code'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      tagsJson: $MembersTable.$convertertagsJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tags_json'],
        )!,
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      dob: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dob'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      emergencyContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact'],
      ),
      bloodGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blood_group'],
      ),
      payRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pay_rate'],
      ),
      workPattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_pattern'],
      ),
    );
  }

  @override
  $MembersTable createAlias(String alias) {
    return $MembersTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
  static TypeConverter<List<String>, String> $convertertagsJson =
      const TagsJsonConverter();
}

class Member extends DataClass implements Insertable<Member> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String workspaceId;
  final String groupId;
  final String memberCode;
  final String fullName;
  final String? phone;
  final List<String> tagsJson;
  final bool isActive;
  final String? gender;
  final String? dob;
  final String? address;
  final String? emergencyContact;
  final String? bloodGroup;
  final int? payRate;
  final String? workPattern;
  const Member({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.workspaceId,
    required this.groupId,
    required this.memberCode,
    required this.fullName,
    this.phone,
    required this.tagsJson,
    required this.isActive,
    this.gender,
    this.dob,
    this.address,
    this.emergencyContact,
    this.bloodGroup,
    this.payRate,
    this.workPattern,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $MembersTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['workspace_id'] = Variable<String>(workspaceId);
    map['group_id'] = Variable<String>(groupId);
    map['member_code'] = Variable<String>(memberCode);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    {
      map['tags_json'] = Variable<String>(
        $MembersTable.$convertertagsJson.toSql(tagsJson),
      );
    }
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || dob != null) {
      map['dob'] = Variable<String>(dob);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || emergencyContact != null) {
      map['emergency_contact'] = Variable<String>(emergencyContact);
    }
    if (!nullToAbsent || bloodGroup != null) {
      map['blood_group'] = Variable<String>(bloodGroup);
    }
    if (!nullToAbsent || payRate != null) {
      map['pay_rate'] = Variable<int>(payRate);
    }
    if (!nullToAbsent || workPattern != null) {
      map['work_pattern'] = Variable<String>(workPattern);
    }
    return map;
  }

  MembersCompanion toCompanion(bool nullToAbsent) {
    return MembersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      workspaceId: Value(workspaceId),
      groupId: Value(groupId),
      memberCode: Value(memberCode),
      fullName: Value(fullName),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      tagsJson: Value(tagsJson),
      isActive: Value(isActive),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      dob: dob == null && nullToAbsent ? const Value.absent() : Value(dob),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      emergencyContact: emergencyContact == null && nullToAbsent
          ? const Value.absent()
          : Value(emergencyContact),
      bloodGroup: bloodGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(bloodGroup),
      payRate: payRate == null && nullToAbsent
          ? const Value.absent()
          : Value(payRate),
      workPattern: workPattern == null && nullToAbsent
          ? const Value.absent()
          : Value(workPattern),
    );
  }

  factory Member.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Member(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      groupId: serializer.fromJson<String>(json['groupId']),
      memberCode: serializer.fromJson<String>(json['memberCode']),
      fullName: serializer.fromJson<String>(json['fullName']),
      phone: serializer.fromJson<String?>(json['phone']),
      tagsJson: serializer.fromJson<List<String>>(json['tagsJson']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      gender: serializer.fromJson<String?>(json['gender']),
      dob: serializer.fromJson<String?>(json['dob']),
      address: serializer.fromJson<String?>(json['address']),
      emergencyContact: serializer.fromJson<String?>(json['emergencyContact']),
      bloodGroup: serializer.fromJson<String?>(json['bloodGroup']),
      payRate: serializer.fromJson<int?>(json['payRate']),
      workPattern: serializer.fromJson<String?>(json['workPattern']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'groupId': serializer.toJson<String>(groupId),
      'memberCode': serializer.toJson<String>(memberCode),
      'fullName': serializer.toJson<String>(fullName),
      'phone': serializer.toJson<String?>(phone),
      'tagsJson': serializer.toJson<List<String>>(tagsJson),
      'isActive': serializer.toJson<bool>(isActive),
      'gender': serializer.toJson<String?>(gender),
      'dob': serializer.toJson<String?>(dob),
      'address': serializer.toJson<String?>(address),
      'emergencyContact': serializer.toJson<String?>(emergencyContact),
      'bloodGroup': serializer.toJson<String?>(bloodGroup),
      'payRate': serializer.toJson<int?>(payRate),
      'workPattern': serializer.toJson<String?>(workPattern),
    };
  }

  Member copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? workspaceId,
    String? groupId,
    String? memberCode,
    String? fullName,
    Value<String?> phone = const Value.absent(),
    List<String>? tagsJson,
    bool? isActive,
    Value<String?> gender = const Value.absent(),
    Value<String?> dob = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> emergencyContact = const Value.absent(),
    Value<String?> bloodGroup = const Value.absent(),
    Value<int?> payRate = const Value.absent(),
    Value<String?> workPattern = const Value.absent(),
  }) => Member(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    workspaceId: workspaceId ?? this.workspaceId,
    groupId: groupId ?? this.groupId,
    memberCode: memberCode ?? this.memberCode,
    fullName: fullName ?? this.fullName,
    phone: phone.present ? phone.value : this.phone,
    tagsJson: tagsJson ?? this.tagsJson,
    isActive: isActive ?? this.isActive,
    gender: gender.present ? gender.value : this.gender,
    dob: dob.present ? dob.value : this.dob,
    address: address.present ? address.value : this.address,
    emergencyContact: emergencyContact.present
        ? emergencyContact.value
        : this.emergencyContact,
    bloodGroup: bloodGroup.present ? bloodGroup.value : this.bloodGroup,
    payRate: payRate.present ? payRate.value : this.payRate,
    workPattern: workPattern.present ? workPattern.value : this.workPattern,
  );
  Member copyWithCompanion(MembersCompanion data) {
    return Member(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      workspaceId: data.workspaceId.present
          ? data.workspaceId.value
          : this.workspaceId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      memberCode: data.memberCode.present
          ? data.memberCode.value
          : this.memberCode,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      phone: data.phone.present ? data.phone.value : this.phone,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      gender: data.gender.present ? data.gender.value : this.gender,
      dob: data.dob.present ? data.dob.value : this.dob,
      address: data.address.present ? data.address.value : this.address,
      emergencyContact: data.emergencyContact.present
          ? data.emergencyContact.value
          : this.emergencyContact,
      bloodGroup: data.bloodGroup.present
          ? data.bloodGroup.value
          : this.bloodGroup,
      payRate: data.payRate.present ? data.payRate.value : this.payRate,
      workPattern: data.workPattern.present
          ? data.workPattern.value
          : this.workPattern,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Member(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('groupId: $groupId, ')
          ..write('memberCode: $memberCode, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('isActive: $isActive, ')
          ..write('gender: $gender, ')
          ..write('dob: $dob, ')
          ..write('address: $address, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('payRate: $payRate, ')
          ..write('workPattern: $workPattern')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    groupId,
    memberCode,
    fullName,
    phone,
    tagsJson,
    isActive,
    gender,
    dob,
    address,
    emergencyContact,
    bloodGroup,
    payRate,
    workPattern,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Member &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.workspaceId == this.workspaceId &&
          other.groupId == this.groupId &&
          other.memberCode == this.memberCode &&
          other.fullName == this.fullName &&
          other.phone == this.phone &&
          other.tagsJson == this.tagsJson &&
          other.isActive == this.isActive &&
          other.gender == this.gender &&
          other.dob == this.dob &&
          other.address == this.address &&
          other.emergencyContact == this.emergencyContact &&
          other.bloodGroup == this.bloodGroup &&
          other.payRate == this.payRate &&
          other.workPattern == this.workPattern);
}

class MembersCompanion extends UpdateCompanion<Member> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> workspaceId;
  final Value<String> groupId;
  final Value<String> memberCode;
  final Value<String> fullName;
  final Value<String?> phone;
  final Value<List<String>> tagsJson;
  final Value<bool> isActive;
  final Value<String?> gender;
  final Value<String?> dob;
  final Value<String?> address;
  final Value<String?> emergencyContact;
  final Value<String?> bloodGroup;
  final Value<int?> payRate;
  final Value<String?> workPattern;
  final Value<int> rowid;
  const MembersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.memberCode = const Value.absent(),
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.gender = const Value.absent(),
    this.dob = const Value.absent(),
    this.address = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.payRate = const Value.absent(),
    this.workPattern = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MembersCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String workspaceId,
    required String groupId,
    required String memberCode,
    required String fullName,
    this.phone = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.gender = const Value.absent(),
    this.dob = const Value.absent(),
    this.address = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.payRate = const Value.absent(),
    this.workPattern = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       workspaceId = Value(workspaceId),
       groupId = Value(groupId),
       memberCode = Value(memberCode),
       fullName = Value(fullName);
  static Insertable<Member> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? workspaceId,
    Expression<String>? groupId,
    Expression<String>? memberCode,
    Expression<String>? fullName,
    Expression<String>? phone,
    Expression<String>? tagsJson,
    Expression<bool>? isActive,
    Expression<String>? gender,
    Expression<String>? dob,
    Expression<String>? address,
    Expression<String>? emergencyContact,
    Expression<String>? bloodGroup,
    Expression<int>? payRate,
    Expression<String>? workPattern,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (groupId != null) 'group_id': groupId,
      if (memberCode != null) 'member_code': memberCode,
      if (fullName != null) 'full_name': fullName,
      if (phone != null) 'phone': phone,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (isActive != null) 'is_active': isActive,
      if (gender != null) 'gender': gender,
      if (dob != null) 'dob': dob,
      if (address != null) 'address': address,
      if (emergencyContact != null) 'emergency_contact': emergencyContact,
      if (bloodGroup != null) 'blood_group': bloodGroup,
      if (payRate != null) 'pay_rate': payRate,
      if (workPattern != null) 'work_pattern': workPattern,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MembersCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? workspaceId,
    Value<String>? groupId,
    Value<String>? memberCode,
    Value<String>? fullName,
    Value<String?>? phone,
    Value<List<String>>? tagsJson,
    Value<bool>? isActive,
    Value<String?>? gender,
    Value<String?>? dob,
    Value<String?>? address,
    Value<String?>? emergencyContact,
    Value<String?>? bloodGroup,
    Value<int?>? payRate,
    Value<String?>? workPattern,
    Value<int>? rowid,
  }) {
    return MembersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      workspaceId: workspaceId ?? this.workspaceId,
      groupId: groupId ?? this.groupId,
      memberCode: memberCode ?? this.memberCode,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      tagsJson: tagsJson ?? this.tagsJson,
      isActive: isActive ?? this.isActive,
      gender: gender ?? this.gender,
      dob: dob ?? this.dob,
      address: address ?? this.address,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      payRate: payRate ?? this.payRate,
      workPattern: workPattern ?? this.workPattern,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $MembersTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (memberCode.present) {
      map['member_code'] = Variable<String>(memberCode.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(
        $MembersTable.$convertertagsJson.toSql(tagsJson.value),
      );
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (dob.present) {
      map['dob'] = Variable<String>(dob.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (emergencyContact.present) {
      map['emergency_contact'] = Variable<String>(emergencyContact.value);
    }
    if (bloodGroup.present) {
      map['blood_group'] = Variable<String>(bloodGroup.value);
    }
    if (payRate.present) {
      map['pay_rate'] = Variable<int>(payRate.value);
    }
    if (workPattern.present) {
      map['work_pattern'] = Variable<String>(workPattern.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('groupId: $groupId, ')
          ..write('memberCode: $memberCode, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('isActive: $isActive, ')
          ..write('gender: $gender, ')
          ..write('dob: $dob, ')
          ..write('address: $address, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('payRate: $payRate, ')
          ..write('workPattern: $workPattern, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttendancesTable extends Attendances
    with TableInfo<$AttendancesTable, Attendance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($AttendancesTable.$convertermetaJson);
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta(
    'workspaceId',
  );
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workspaces (id)',
    ),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id)',
    ),
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES members (id)',
    ),
  );
  static const VerificationMeta _attendanceDateMeta = const VerificationMeta(
    'attendanceDate',
  );
  @override
  late final GeneratedColumn<String> attendanceDate = GeneratedColumn<String>(
    'attendance_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    groupId,
    memberId,
    attendanceDate,
    status,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendances';
  @override
  VerificationContext validateIntegrity(
    Insertable<Attendance> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('workspace_id')) {
      context.handle(
        _workspaceIdMeta,
        workspaceId.isAcceptableOrUnknown(
          data['workspace_id']!,
          _workspaceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('attendance_date')) {
      context.handle(
        _attendanceDateMeta,
        attendanceDate.isAcceptableOrUnknown(
          data['attendance_date']!,
          _attendanceDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attendanceDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {groupId, memberId, attendanceDate},
  ];
  @override
  Attendance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Attendance(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $AttendancesTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      workspaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workspace_id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      attendanceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attendance_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $AttendancesTable createAlias(String alias) {
    return $AttendancesTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class Attendance extends DataClass implements Insertable<Attendance> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String workspaceId;
  final String groupId;
  final String memberId;
  final String attendanceDate;
  final String status;
  final String? note;
  const Attendance({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.workspaceId,
    required this.groupId,
    required this.memberId,
    required this.attendanceDate,
    required this.status,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $AttendancesTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['workspace_id'] = Variable<String>(workspaceId);
    map['group_id'] = Variable<String>(groupId);
    map['member_id'] = Variable<String>(memberId);
    map['attendance_date'] = Variable<String>(attendanceDate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  AttendancesCompanion toCompanion(bool nullToAbsent) {
    return AttendancesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      workspaceId: Value(workspaceId),
      groupId: Value(groupId),
      memberId: Value(memberId),
      attendanceDate: Value(attendanceDate),
      status: Value(status),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory Attendance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Attendance(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      groupId: serializer.fromJson<String>(json['groupId']),
      memberId: serializer.fromJson<String>(json['memberId']),
      attendanceDate: serializer.fromJson<String>(json['attendanceDate']),
      status: serializer.fromJson<String>(json['status']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'groupId': serializer.toJson<String>(groupId),
      'memberId': serializer.toJson<String>(memberId),
      'attendanceDate': serializer.toJson<String>(attendanceDate),
      'status': serializer.toJson<String>(status),
      'note': serializer.toJson<String?>(note),
    };
  }

  Attendance copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? workspaceId,
    String? groupId,
    String? memberId,
    String? attendanceDate,
    String? status,
    Value<String?> note = const Value.absent(),
  }) => Attendance(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    workspaceId: workspaceId ?? this.workspaceId,
    groupId: groupId ?? this.groupId,
    memberId: memberId ?? this.memberId,
    attendanceDate: attendanceDate ?? this.attendanceDate,
    status: status ?? this.status,
    note: note.present ? note.value : this.note,
  );
  Attendance copyWithCompanion(AttendancesCompanion data) {
    return Attendance(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      workspaceId: data.workspaceId.present
          ? data.workspaceId.value
          : this.workspaceId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      attendanceDate: data.attendanceDate.present
          ? data.attendanceDate.value
          : this.attendanceDate,
      status: data.status.present ? data.status.value : this.status,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Attendance(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('groupId: $groupId, ')
          ..write('memberId: $memberId, ')
          ..write('attendanceDate: $attendanceDate, ')
          ..write('status: $status, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    groupId,
    memberId,
    attendanceDate,
    status,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Attendance &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.workspaceId == this.workspaceId &&
          other.groupId == this.groupId &&
          other.memberId == this.memberId &&
          other.attendanceDate == this.attendanceDate &&
          other.status == this.status &&
          other.note == this.note);
}

class AttendancesCompanion extends UpdateCompanion<Attendance> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> workspaceId;
  final Value<String> groupId;
  final Value<String> memberId;
  final Value<String> attendanceDate;
  final Value<String> status;
  final Value<String?> note;
  final Value<int> rowid;
  const AttendancesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.attendanceDate = const Value.absent(),
    this.status = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttendancesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String workspaceId,
    required String groupId,
    required String memberId,
    required String attendanceDate,
    required String status,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       workspaceId = Value(workspaceId),
       groupId = Value(groupId),
       memberId = Value(memberId),
       attendanceDate = Value(attendanceDate),
       status = Value(status);
  static Insertable<Attendance> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? workspaceId,
    Expression<String>? groupId,
    Expression<String>? memberId,
    Expression<String>? attendanceDate,
    Expression<String>? status,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (groupId != null) 'group_id': groupId,
      if (memberId != null) 'member_id': memberId,
      if (attendanceDate != null) 'attendance_date': attendanceDate,
      if (status != null) 'status': status,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttendancesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? workspaceId,
    Value<String>? groupId,
    Value<String>? memberId,
    Value<String>? attendanceDate,
    Value<String>? status,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return AttendancesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      workspaceId: workspaceId ?? this.workspaceId,
      groupId: groupId ?? this.groupId,
      memberId: memberId ?? this.memberId,
      attendanceDate: attendanceDate ?? this.attendanceDate,
      status: status ?? this.status,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $AttendancesTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (attendanceDate.present) {
      map['attendance_date'] = Variable<String>(attendanceDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendancesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('groupId: $groupId, ')
          ..write('memberId: $memberId, ')
          ..write('attendanceDate: $attendanceDate, ')
          ..write('status: $status, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TimeLogsTable extends TimeLogs with TableInfo<$TimeLogsTable, TimeLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimeLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($TimeLogsTable.$convertermetaJson);
  static const VerificationMeta _attendanceIdMeta = const VerificationMeta(
    'attendanceId',
  );
  @override
  late final GeneratedColumn<String> attendanceId = GeneratedColumn<String>(
    'attendance_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES attendances (id)',
    ),
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES members (id)',
    ),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id)',
    ),
  );
  static const VerificationMeta _workDateMeta = const VerificationMeta(
    'workDate',
  );
  @override
  late final GeneratedColumn<String> workDate = GeneratedColumn<String>(
    'work_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checkInMeta = const VerificationMeta(
    'checkIn',
  );
  @override
  late final GeneratedColumn<int> checkIn = GeneratedColumn<int>(
    'check_in',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkOutMeta = const VerificationMeta(
    'checkOut',
  );
  @override
  late final GeneratedColumn<int> checkOut = GeneratedColumn<int>(
    'check_out',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalMinutesMeta = const VerificationMeta(
    'totalMinutes',
  );
  @override
  late final GeneratedColumn<int> totalMinutes = GeneratedColumn<int>(
    'total_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    attendanceId,
    memberId,
    groupId,
    workDate,
    checkIn,
    checkOut,
    totalMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'time_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimeLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('attendance_id')) {
      context.handle(
        _attendanceIdMeta,
        attendanceId.isAcceptableOrUnknown(
          data['attendance_id']!,
          _attendanceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attendanceIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('work_date')) {
      context.handle(
        _workDateMeta,
        workDate.isAcceptableOrUnknown(data['work_date']!, _workDateMeta),
      );
    } else if (isInserting) {
      context.missing(_workDateMeta);
    }
    if (data.containsKey('check_in')) {
      context.handle(
        _checkInMeta,
        checkIn.isAcceptableOrUnknown(data['check_in']!, _checkInMeta),
      );
    }
    if (data.containsKey('check_out')) {
      context.handle(
        _checkOutMeta,
        checkOut.isAcceptableOrUnknown(data['check_out']!, _checkOutMeta),
      );
    }
    if (data.containsKey('total_minutes')) {
      context.handle(
        _totalMinutesMeta,
        totalMinutes.isAcceptableOrUnknown(
          data['total_minutes']!,
          _totalMinutesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TimeLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimeLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $TimeLogsTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      attendanceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attendance_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      workDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_date'],
      )!,
      checkIn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}check_in'],
      ),
      checkOut: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}check_out'],
      ),
      totalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_minutes'],
      )!,
    );
  }

  @override
  $TimeLogsTable createAlias(String alias) {
    return $TimeLogsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class TimeLog extends DataClass implements Insertable<TimeLog> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String attendanceId;
  final String memberId;
  final String groupId;
  final String workDate;
  final int? checkIn;
  final int? checkOut;
  final int totalMinutes;
  const TimeLog({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.attendanceId,
    required this.memberId,
    required this.groupId,
    required this.workDate,
    this.checkIn,
    this.checkOut,
    required this.totalMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $TimeLogsTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['attendance_id'] = Variable<String>(attendanceId);
    map['member_id'] = Variable<String>(memberId);
    map['group_id'] = Variable<String>(groupId);
    map['work_date'] = Variable<String>(workDate);
    if (!nullToAbsent || checkIn != null) {
      map['check_in'] = Variable<int>(checkIn);
    }
    if (!nullToAbsent || checkOut != null) {
      map['check_out'] = Variable<int>(checkOut);
    }
    map['total_minutes'] = Variable<int>(totalMinutes);
    return map;
  }

  TimeLogsCompanion toCompanion(bool nullToAbsent) {
    return TimeLogsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      attendanceId: Value(attendanceId),
      memberId: Value(memberId),
      groupId: Value(groupId),
      workDate: Value(workDate),
      checkIn: checkIn == null && nullToAbsent
          ? const Value.absent()
          : Value(checkIn),
      checkOut: checkOut == null && nullToAbsent
          ? const Value.absent()
          : Value(checkOut),
      totalMinutes: Value(totalMinutes),
    );
  }

  factory TimeLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimeLog(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      attendanceId: serializer.fromJson<String>(json['attendanceId']),
      memberId: serializer.fromJson<String>(json['memberId']),
      groupId: serializer.fromJson<String>(json['groupId']),
      workDate: serializer.fromJson<String>(json['workDate']),
      checkIn: serializer.fromJson<int?>(json['checkIn']),
      checkOut: serializer.fromJson<int?>(json['checkOut']),
      totalMinutes: serializer.fromJson<int>(json['totalMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'attendanceId': serializer.toJson<String>(attendanceId),
      'memberId': serializer.toJson<String>(memberId),
      'groupId': serializer.toJson<String>(groupId),
      'workDate': serializer.toJson<String>(workDate),
      'checkIn': serializer.toJson<int?>(checkIn),
      'checkOut': serializer.toJson<int?>(checkOut),
      'totalMinutes': serializer.toJson<int>(totalMinutes),
    };
  }

  TimeLog copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? attendanceId,
    String? memberId,
    String? groupId,
    String? workDate,
    Value<int?> checkIn = const Value.absent(),
    Value<int?> checkOut = const Value.absent(),
    int? totalMinutes,
  }) => TimeLog(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    attendanceId: attendanceId ?? this.attendanceId,
    memberId: memberId ?? this.memberId,
    groupId: groupId ?? this.groupId,
    workDate: workDate ?? this.workDate,
    checkIn: checkIn.present ? checkIn.value : this.checkIn,
    checkOut: checkOut.present ? checkOut.value : this.checkOut,
    totalMinutes: totalMinutes ?? this.totalMinutes,
  );
  TimeLog copyWithCompanion(TimeLogsCompanion data) {
    return TimeLog(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      attendanceId: data.attendanceId.present
          ? data.attendanceId.value
          : this.attendanceId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      workDate: data.workDate.present ? data.workDate.value : this.workDate,
      checkIn: data.checkIn.present ? data.checkIn.value : this.checkIn,
      checkOut: data.checkOut.present ? data.checkOut.value : this.checkOut,
      totalMinutes: data.totalMinutes.present
          ? data.totalMinutes.value
          : this.totalMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimeLog(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('attendanceId: $attendanceId, ')
          ..write('memberId: $memberId, ')
          ..write('groupId: $groupId, ')
          ..write('workDate: $workDate, ')
          ..write('checkIn: $checkIn, ')
          ..write('checkOut: $checkOut, ')
          ..write('totalMinutes: $totalMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    attendanceId,
    memberId,
    groupId,
    workDate,
    checkIn,
    checkOut,
    totalMinutes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimeLog &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.attendanceId == this.attendanceId &&
          other.memberId == this.memberId &&
          other.groupId == this.groupId &&
          other.workDate == this.workDate &&
          other.checkIn == this.checkIn &&
          other.checkOut == this.checkOut &&
          other.totalMinutes == this.totalMinutes);
}

class TimeLogsCompanion extends UpdateCompanion<TimeLog> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> attendanceId;
  final Value<String> memberId;
  final Value<String> groupId;
  final Value<String> workDate;
  final Value<int?> checkIn;
  final Value<int?> checkOut;
  final Value<int> totalMinutes;
  final Value<int> rowid;
  const TimeLogsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.attendanceId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.workDate = const Value.absent(),
    this.checkIn = const Value.absent(),
    this.checkOut = const Value.absent(),
    this.totalMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TimeLogsCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String attendanceId,
    required String memberId,
    required String groupId,
    required String workDate,
    this.checkIn = const Value.absent(),
    this.checkOut = const Value.absent(),
    this.totalMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       attendanceId = Value(attendanceId),
       memberId = Value(memberId),
       groupId = Value(groupId),
       workDate = Value(workDate);
  static Insertable<TimeLog> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? attendanceId,
    Expression<String>? memberId,
    Expression<String>? groupId,
    Expression<String>? workDate,
    Expression<int>? checkIn,
    Expression<int>? checkOut,
    Expression<int>? totalMinutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (attendanceId != null) 'attendance_id': attendanceId,
      if (memberId != null) 'member_id': memberId,
      if (groupId != null) 'group_id': groupId,
      if (workDate != null) 'work_date': workDate,
      if (checkIn != null) 'check_in': checkIn,
      if (checkOut != null) 'check_out': checkOut,
      if (totalMinutes != null) 'total_minutes': totalMinutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TimeLogsCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? attendanceId,
    Value<String>? memberId,
    Value<String>? groupId,
    Value<String>? workDate,
    Value<int?>? checkIn,
    Value<int?>? checkOut,
    Value<int>? totalMinutes,
    Value<int>? rowid,
  }) {
    return TimeLogsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      attendanceId: attendanceId ?? this.attendanceId,
      memberId: memberId ?? this.memberId,
      groupId: groupId ?? this.groupId,
      workDate: workDate ?? this.workDate,
      checkIn: checkIn ?? this.checkIn,
      checkOut: checkOut ?? this.checkOut,
      totalMinutes: totalMinutes ?? this.totalMinutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $TimeLogsTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (attendanceId.present) {
      map['attendance_id'] = Variable<String>(attendanceId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (workDate.present) {
      map['work_date'] = Variable<String>(workDate.value);
    }
    if (checkIn.present) {
      map['check_in'] = Variable<int>(checkIn.value);
    }
    if (checkOut.present) {
      map['check_out'] = Variable<int>(checkOut.value);
    }
    if (totalMinutes.present) {
      map['total_minutes'] = Variable<int>(totalMinutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimeLogsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('attendanceId: $attendanceId, ')
          ..write('memberId: $memberId, ')
          ..write('groupId: $groupId, ')
          ..write('workDate: $workDate, ')
          ..write('checkIn: $checkIn, ')
          ..write('checkOut: $checkOut, ')
          ..write('totalMinutes: $totalMinutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HolidaysTable extends Holidays with TableInfo<$HolidaysTable, Holiday> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HolidaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($HolidaysTable.$convertermetaJson);
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta(
    'workspaceId',
  );
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workspaces (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('holiday'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    date,
    name,
    type,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'holidays';
  @override
  VerificationContext validateIntegrity(
    Insertable<Holiday> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('workspace_id')) {
      context.handle(
        _workspaceIdMeta,
        workspaceId.isAcceptableOrUnknown(
          data['workspace_id']!,
          _workspaceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {workspaceId, date},
  ];
  @override
  Holiday map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Holiday(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $HolidaysTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      workspaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workspace_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
    );
  }

  @override
  $HolidaysTable createAlias(String alias) {
    return $HolidaysTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class Holiday extends DataClass implements Insertable<Holiday> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String workspaceId;
  final String date;
  final String name;
  final String type;
  const Holiday({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.workspaceId,
    required this.date,
    required this.name,
    required this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $HolidaysTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['workspace_id'] = Variable<String>(workspaceId);
    map['date'] = Variable<String>(date);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    return map;
  }

  HolidaysCompanion toCompanion(bool nullToAbsent) {
    return HolidaysCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      workspaceId: Value(workspaceId),
      date: Value(date),
      name: Value(name),
      type: Value(type),
    );
  }

  factory Holiday.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Holiday(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      date: serializer.fromJson<String>(json['date']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'date': serializer.toJson<String>(date),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
    };
  }

  Holiday copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? workspaceId,
    String? date,
    String? name,
    String? type,
  }) => Holiday(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    workspaceId: workspaceId ?? this.workspaceId,
    date: date ?? this.date,
    name: name ?? this.name,
    type: type ?? this.type,
  );
  Holiday copyWithCompanion(HolidaysCompanion data) {
    return Holiday(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      workspaceId: data.workspaceId.present
          ? data.workspaceId.value
          : this.workspaceId,
      date: data.date.present ? data.date.value : this.date,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Holiday(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('date: $date, ')
          ..write('name: $name, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    date,
    name,
    type,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Holiday &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.workspaceId == this.workspaceId &&
          other.date == this.date &&
          other.name == this.name &&
          other.type == this.type);
}

class HolidaysCompanion extends UpdateCompanion<Holiday> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> workspaceId;
  final Value<String> date;
  final Value<String> name;
  final Value<String> type;
  final Value<int> rowid;
  const HolidaysCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.date = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HolidaysCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String workspaceId,
    required String date,
    required String name,
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       workspaceId = Value(workspaceId),
       date = Value(date),
       name = Value(name);
  static Insertable<Holiday> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? workspaceId,
    Expression<String>? date,
    Expression<String>? name,
    Expression<String>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (date != null) 'date': date,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HolidaysCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? workspaceId,
    Value<String>? date,
    Value<String>? name,
    Value<String>? type,
    Value<int>? rowid,
  }) {
    return HolidaysCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      workspaceId: workspaceId ?? this.workspaceId,
      date: date ?? this.date,
      name: name ?? this.name,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $HolidaysTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HolidaysCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('date: $date, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomStatusesTable extends CustomStatuses
    with TableInfo<$CustomStatusesTable, CustomStatuse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomStatusesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson =
      GeneratedColumn<String>(
        'meta_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      ).withConverter<Map<String, dynamic>>(
        $CustomStatusesTable.$convertermetaJson,
      );
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta(
    'workspaceId',
  );
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workspaces (id)',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 6,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF6464FF),
  );
  static const VerificationMeta _countsAsPresentMeta = const VerificationMeta(
    'countsAsPresent',
  );
  @override
  late final GeneratedColumn<bool> countsAsPresent = GeneratedColumn<bool>(
    'counts_as_present',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("counts_as_present" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    code,
    label,
    color,
    countsAsPresent,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_statuses';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomStatuse> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('workspace_id')) {
      context.handle(
        _workspaceIdMeta,
        workspaceId.isAcceptableOrUnknown(
          data['workspace_id']!,
          _workspaceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('counts_as_present')) {
      context.handle(
        _countsAsPresentMeta,
        countsAsPresent.isAcceptableOrUnknown(
          data['counts_as_present']!,
          _countsAsPresentMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {workspaceId, code},
  ];
  @override
  CustomStatuse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomStatuse(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $CustomStatusesTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      workspaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workspace_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      countsAsPresent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}counts_as_present'],
      )!,
    );
  }

  @override
  $CustomStatusesTable createAlias(String alias) {
    return $CustomStatusesTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class CustomStatuse extends DataClass implements Insertable<CustomStatuse> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String workspaceId;
  final String code;
  final String label;
  final int color;
  final bool countsAsPresent;
  const CustomStatuse({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.workspaceId,
    required this.code,
    required this.label,
    required this.color,
    required this.countsAsPresent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $CustomStatusesTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['workspace_id'] = Variable<String>(workspaceId);
    map['code'] = Variable<String>(code);
    map['label'] = Variable<String>(label);
    map['color'] = Variable<int>(color);
    map['counts_as_present'] = Variable<bool>(countsAsPresent);
    return map;
  }

  CustomStatusesCompanion toCompanion(bool nullToAbsent) {
    return CustomStatusesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      workspaceId: Value(workspaceId),
      code: Value(code),
      label: Value(label),
      color: Value(color),
      countsAsPresent: Value(countsAsPresent),
    );
  }

  factory CustomStatuse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomStatuse(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      code: serializer.fromJson<String>(json['code']),
      label: serializer.fromJson<String>(json['label']),
      color: serializer.fromJson<int>(json['color']),
      countsAsPresent: serializer.fromJson<bool>(json['countsAsPresent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'code': serializer.toJson<String>(code),
      'label': serializer.toJson<String>(label),
      'color': serializer.toJson<int>(color),
      'countsAsPresent': serializer.toJson<bool>(countsAsPresent),
    };
  }

  CustomStatuse copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? workspaceId,
    String? code,
    String? label,
    int? color,
    bool? countsAsPresent,
  }) => CustomStatuse(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    workspaceId: workspaceId ?? this.workspaceId,
    code: code ?? this.code,
    label: label ?? this.label,
    color: color ?? this.color,
    countsAsPresent: countsAsPresent ?? this.countsAsPresent,
  );
  CustomStatuse copyWithCompanion(CustomStatusesCompanion data) {
    return CustomStatuse(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      workspaceId: data.workspaceId.present
          ? data.workspaceId.value
          : this.workspaceId,
      code: data.code.present ? data.code.value : this.code,
      label: data.label.present ? data.label.value : this.label,
      color: data.color.present ? data.color.value : this.color,
      countsAsPresent: data.countsAsPresent.present
          ? data.countsAsPresent.value
          : this.countsAsPresent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomStatuse(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('code: $code, ')
          ..write('label: $label, ')
          ..write('color: $color, ')
          ..write('countsAsPresent: $countsAsPresent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    workspaceId,
    code,
    label,
    color,
    countsAsPresent,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomStatuse &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.workspaceId == this.workspaceId &&
          other.code == this.code &&
          other.label == this.label &&
          other.color == this.color &&
          other.countsAsPresent == this.countsAsPresent);
}

class CustomStatusesCompanion extends UpdateCompanion<CustomStatuse> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> workspaceId;
  final Value<String> code;
  final Value<String> label;
  final Value<int> color;
  final Value<bool> countsAsPresent;
  final Value<int> rowid;
  const CustomStatusesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.code = const Value.absent(),
    this.label = const Value.absent(),
    this.color = const Value.absent(),
    this.countsAsPresent = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomStatusesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String workspaceId,
    required String code,
    required String label,
    this.color = const Value.absent(),
    this.countsAsPresent = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       workspaceId = Value(workspaceId),
       code = Value(code),
       label = Value(label);
  static Insertable<CustomStatuse> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? workspaceId,
    Expression<String>? code,
    Expression<String>? label,
    Expression<int>? color,
    Expression<bool>? countsAsPresent,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (code != null) 'code': code,
      if (label != null) 'label': label,
      if (color != null) 'color': color,
      if (countsAsPresent != null) 'counts_as_present': countsAsPresent,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomStatusesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? workspaceId,
    Value<String>? code,
    Value<String>? label,
    Value<int>? color,
    Value<bool>? countsAsPresent,
    Value<int>? rowid,
  }) {
    return CustomStatusesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      workspaceId: workspaceId ?? this.workspaceId,
      code: code ?? this.code,
      label: label ?? this.label,
      color: color ?? this.color,
      countsAsPresent: countsAsPresent ?? this.countsAsPresent,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $CustomStatusesTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (countsAsPresent.present) {
      map['counts_as_present'] = Variable<bool>(countsAsPresent.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomStatusesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('code: $code, ')
          ..write('label: $label, ')
          ..write('color: $color, ')
          ..write('countsAsPresent: $countsAsPresent, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($AuditLogsTable.$convertermetaJson);
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oldJsonMeta = const VerificationMeta(
    'oldJson',
  );
  @override
  late final GeneratedColumn<String> oldJson = GeneratedColumn<String>(
    'old_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newJsonMeta = const VerificationMeta(
    'newJson',
  );
  @override
  late final GeneratedColumn<String> newJson = GeneratedColumn<String>(
    'new_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changedByMeta = const VerificationMeta(
    'changedBy',
  );
  @override
  late final GeneratedColumn<String> changedBy = GeneratedColumn<String>(
    'changed_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    entity,
    entityId,
    action,
    oldJson,
    newJson,
    changedBy,
    changedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('entity')) {
      context.handle(
        _entityMeta,
        entity.isAcceptableOrUnknown(data['entity']!, _entityMeta),
      );
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('old_json')) {
      context.handle(
        _oldJsonMeta,
        oldJson.isAcceptableOrUnknown(data['old_json']!, _oldJsonMeta),
      );
    }
    if (data.containsKey('new_json')) {
      context.handle(
        _newJsonMeta,
        newJson.isAcceptableOrUnknown(data['new_json']!, _newJsonMeta),
      );
    }
    if (data.containsKey('changed_by')) {
      context.handle(
        _changedByMeta,
        changedBy.isAcceptableOrUnknown(data['changed_by']!, _changedByMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $AuditLogsTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      oldJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_json'],
      ),
      newJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_json'],
      ),
      changedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}changed_by'],
      ),
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String entity;
  final String entityId;
  final String action;
  final String? oldJson;
  final String? newJson;
  final String? changedBy;
  final int changedAt;
  const AuditLog({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.entity,
    required this.entityId,
    required this.action,
    this.oldJson,
    this.newJson,
    this.changedBy,
    required this.changedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $AuditLogsTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['entity'] = Variable<String>(entity);
    map['entity_id'] = Variable<String>(entityId);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || oldJson != null) {
      map['old_json'] = Variable<String>(oldJson);
    }
    if (!nullToAbsent || newJson != null) {
      map['new_json'] = Variable<String>(newJson);
    }
    if (!nullToAbsent || changedBy != null) {
      map['changed_by'] = Variable<String>(changedBy);
    }
    map['changed_at'] = Variable<int>(changedAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      entity: Value(entity),
      entityId: Value(entityId),
      action: Value(action),
      oldJson: oldJson == null && nullToAbsent
          ? const Value.absent()
          : Value(oldJson),
      newJson: newJson == null && nullToAbsent
          ? const Value.absent()
          : Value(newJson),
      changedBy: changedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(changedBy),
      changedAt: Value(changedAt),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      entity: serializer.fromJson<String>(json['entity']),
      entityId: serializer.fromJson<String>(json['entityId']),
      action: serializer.fromJson<String>(json['action']),
      oldJson: serializer.fromJson<String?>(json['oldJson']),
      newJson: serializer.fromJson<String?>(json['newJson']),
      changedBy: serializer.fromJson<String?>(json['changedBy']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'entity': serializer.toJson<String>(entity),
      'entityId': serializer.toJson<String>(entityId),
      'action': serializer.toJson<String>(action),
      'oldJson': serializer.toJson<String?>(oldJson),
      'newJson': serializer.toJson<String?>(newJson),
      'changedBy': serializer.toJson<String?>(changedBy),
      'changedAt': serializer.toJson<int>(changedAt),
    };
  }

  AuditLog copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? entity,
    String? entityId,
    String? action,
    Value<String?> oldJson = const Value.absent(),
    Value<String?> newJson = const Value.absent(),
    Value<String?> changedBy = const Value.absent(),
    int? changedAt,
  }) => AuditLog(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    entity: entity ?? this.entity,
    entityId: entityId ?? this.entityId,
    action: action ?? this.action,
    oldJson: oldJson.present ? oldJson.value : this.oldJson,
    newJson: newJson.present ? newJson.value : this.newJson,
    changedBy: changedBy.present ? changedBy.value : this.changedBy,
    changedAt: changedAt ?? this.changedAt,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      entity: data.entity.present ? data.entity.value : this.entity,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      oldJson: data.oldJson.present ? data.oldJson.value : this.oldJson,
      newJson: data.newJson.present ? data.newJson.value : this.newJson,
      changedBy: data.changedBy.present ? data.changedBy.value : this.changedBy,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('oldJson: $oldJson, ')
          ..write('newJson: $newJson, ')
          ..write('changedBy: $changedBy, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    entity,
    entityId,
    action,
    oldJson,
    newJson,
    changedBy,
    changedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.entity == this.entity &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.oldJson == this.oldJson &&
          other.newJson == this.newJson &&
          other.changedBy == this.changedBy &&
          other.changedAt == this.changedAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> entity;
  final Value<String> entityId;
  final Value<String> action;
  final Value<String?> oldJson;
  final Value<String?> newJson;
  final Value<String?> changedBy;
  final Value<int> changedAt;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.entity = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.oldJson = const Value.absent(),
    this.newJson = const Value.absent(),
    this.changedBy = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String entity,
    required String entityId,
    required String action,
    this.oldJson = const Value.absent(),
    this.newJson = const Value.absent(),
    this.changedBy = const Value.absent(),
    required int changedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       entity = Value(entity),
       entityId = Value(entityId),
       action = Value(action),
       changedAt = Value(changedAt);
  static Insertable<AuditLog> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? entity,
    Expression<String>? entityId,
    Expression<String>? action,
    Expression<String>? oldJson,
    Expression<String>? newJson,
    Expression<String>? changedBy,
    Expression<int>? changedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (entity != null) 'entity': entity,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (oldJson != null) 'old_json': oldJson,
      if (newJson != null) 'new_json': newJson,
      if (changedBy != null) 'changed_by': changedBy,
      if (changedAt != null) 'changed_at': changedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? entity,
    Value<String>? entityId,
    Value<String>? action,
    Value<String?>? oldJson,
    Value<String?>? newJson,
    Value<String?>? changedBy,
    Value<int>? changedAt,
    Value<int>? rowid,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      oldJson: oldJson ?? this.oldJson,
      newJson: newJson ?? this.newJson,
      changedBy: changedBy ?? this.changedBy,
      changedAt: changedAt ?? this.changedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $AuditLogsTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (oldJson.present) {
      map['old_json'] = Variable<String>(oldJson.value);
    }
    if (newJson.present) {
      map['new_json'] = Variable<String>(newJson.value);
    }
    if (changedBy.present) {
      map['changed_by'] = Variable<String>(changedBy.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('oldJson: $oldJson, ')
          ..write('newJson: $newJson, ')
          ..write('changedBy: $changedBy, ')
          ..write('changedAt: $changedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueuesTable extends SyncQueues
    with TableInfo<$SyncQueuesTable, SyncQueue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, dynamic>>($SyncQueuesTable.$convertermetaJson);
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    entity,
    entityId,
    operation,
    payloadJson,
    retryCount,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queues';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    context.handle(_metaJsonMeta, const VerificationResult.success());
    if (data.containsKey('entity')) {
      context.handle(
        _entityMeta,
        entity.isAcceptableOrUnknown(data['entity']!, _entityMeta),
      );
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueue(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      metaJson: $SyncQueuesTable.$convertermetaJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meta_json'],
        )!,
      ),
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $SyncQueuesTable createAlias(String alias) {
    return $SyncQueuesTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertermetaJson =
      const MetaJsonConverter();
}

class SyncQueue extends DataClass implements Insertable<SyncQueue> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final String syncState;
  final Map<String, dynamic> metaJson;
  final String entity;
  final String entityId;
  final String operation;
  final String payloadJson;
  final int retryCount;
  final String? lastError;
  const SyncQueue({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.syncState,
    required this.metaJson,
    required this.entity,
    required this.entityId,
    required this.operation,
    required this.payloadJson,
    required this.retryCount,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_state'] = Variable<String>(syncState);
    {
      map['meta_json'] = Variable<String>(
        $SyncQueuesTable.$convertermetaJson.toSql(metaJson),
      );
    }
    map['entity'] = Variable<String>(entity);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  SyncQueuesCompanion toCompanion(bool nullToAbsent) {
    return SyncQueuesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncState: Value(syncState),
      metaJson: Value(metaJson),
      entity: Value(entity),
      entityId: Value(entityId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory SyncQueue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueue(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncState: serializer.fromJson<String>(json['syncState']),
      metaJson: serializer.fromJson<Map<String, dynamic>>(json['metaJson']),
      entity: serializer.fromJson<String>(json['entity']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncState': serializer.toJson<String>(syncState),
      'metaJson': serializer.toJson<Map<String, dynamic>>(metaJson),
      'entity': serializer.toJson<String>(entity),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  SyncQueue copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? syncState,
    Map<String, dynamic>? metaJson,
    String? entity,
    String? entityId,
    String? operation,
    String? payloadJson,
    int? retryCount,
    Value<String?> lastError = const Value.absent(),
  }) => SyncQueue(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncState: syncState ?? this.syncState,
    metaJson: metaJson ?? this.metaJson,
    entity: entity ?? this.entity,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    retryCount: retryCount ?? this.retryCount,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  SyncQueue copyWithCompanion(SyncQueuesCompanion data) {
    return SyncQueue(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      entity: data.entity.present ? data.entity.value : this.entity,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueue(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    syncState,
    metaJson,
    entity,
    entityId,
    operation,
    payloadJson,
    retryCount,
    lastError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueue &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncState == this.syncState &&
          other.metaJson == this.metaJson &&
          other.entity == this.entity &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError);
}

class SyncQueuesCompanion extends UpdateCompanion<SyncQueue> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncState;
  final Value<Map<String, dynamic>> metaJson;
  final Value<String> entity;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<int> rowid;
  const SyncQueuesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.entity = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncQueuesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncState = const Value.absent(),
    this.metaJson = const Value.absent(),
    required String entity,
    required String entityId,
    required String operation,
    required String payloadJson,
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       entity = Value(entity),
       entityId = Value(entityId),
       operation = Value(operation),
       payloadJson = Value(payloadJson);
  static Insertable<SyncQueue> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncState,
    Expression<String>? metaJson,
    Expression<String>? entity,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncState != null) 'sync_state': syncState,
      if (metaJson != null) 'meta_json': metaJson,
      if (entity != null) 'entity': entity,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncQueuesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncState,
    Value<Map<String, dynamic>>? metaJson,
    Value<String>? entity,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<int>? retryCount,
    Value<String?>? lastError,
    Value<int>? rowid,
  }) {
    return SyncQueuesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncState: syncState ?? this.syncState,
      metaJson: metaJson ?? this.metaJson,
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(
        $SyncQueuesTable.$convertermetaJson.toSql(metaJson.value),
      );
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueuesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncState: $syncState, ')
          ..write('metaJson: $metaJson, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WorkspacesTable workspaces = $WorkspacesTable(this);
  late final $AdminProfilesTable adminProfiles = $AdminProfilesTable(this);
  late final $GroupsTable groups = $GroupsTable(this);
  late final $MembersTable members = $MembersTable(this);
  late final $AttendancesTable attendances = $AttendancesTable(this);
  late final $TimeLogsTable timeLogs = $TimeLogsTable(this);
  late final $HolidaysTable holidays = $HolidaysTable(this);
  late final $CustomStatusesTable customStatuses = $CustomStatusesTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $SyncQueuesTable syncQueues = $SyncQueuesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    workspaces,
    adminProfiles,
    groups,
    members,
    attendances,
    timeLogs,
    holidays,
    customStatuses,
    auditLogs,
    syncQueues,
  ];
}

typedef $$WorkspacesTableCreateCompanionBuilder = WorkspacesCompanion Function({
  required String id,
  required int createdAt,
  required int updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  required String name,
  Value<String> category,
  Value<String?> logoPath,
  Value<String> currencyUnit,
  Value<int> rowid,
});
typedef $$WorkspacesTableUpdateCompanionBuilder = WorkspacesCompanion Function({
  Value<String> id,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  Value<String> name,
  Value<String> category,
  Value<String?> logoPath,
  Value<String> currencyUnit,
  Value<int> rowid,
});

final class $$WorkspacesTableReferences
    extends BaseReferences<_$AppDatabase, $WorkspacesTable, Workspace> {
  $$WorkspacesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AdminProfilesTable, List<AdminProfile>>
  _adminProfilesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.adminProfiles,
    aliasName: $_aliasNameGenerator(
      db.workspaces.id,
      db.adminProfiles.workspaceId,
    ),
  );

  $$AdminProfilesTableProcessedTableManager get adminProfilesRefs {
    final manager = $$AdminProfilesTableTableManager(
      $_db,
      $_db.adminProfiles,
    ).filter((f) => f.workspaceId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_adminProfilesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GroupsTable, List<Group>> _groupsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.groups,
    aliasName: $_aliasNameGenerator(db.workspaces.id, db.groups.workspaceId),
  );

  $$GroupsTableProcessedTableManager get groupsRefs {
    final manager = $$GroupsTableTableManager(
      $_db,
      $_db.groups,
    ).filter((f) => f.workspaceId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_groupsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MembersTable, List<Member>> _membersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.members,
    aliasName: $_aliasNameGenerator(db.workspaces.id, db.members.workspaceId),
  );

  $$MembersTableProcessedTableManager get membersRefs {
    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.workspaceId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_membersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AttendancesTable, List<Attendance>>
  _attendancesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attendances,
    aliasName: $_aliasNameGenerator(
      db.workspaces.id,
      db.attendances.workspaceId,
    ),
  );

  $$AttendancesTableProcessedTableManager get attendancesRefs {
    final manager = $$AttendancesTableTableManager(
      $_db,
      $_db.attendances,
    ).filter((f) => f.workspaceId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_attendancesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HolidaysTable, List<Holiday>> _holidaysRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.holidays,
    aliasName: $_aliasNameGenerator(db.workspaces.id, db.holidays.workspaceId),
  );

  $$HolidaysTableProcessedTableManager get holidaysRefs {
    final manager = $$HolidaysTableTableManager(
      $_db,
      $_db.holidays,
    ).filter((f) => f.workspaceId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_holidaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CustomStatusesTable, List<CustomStatuse>>
  _customStatusesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.customStatuses,
    aliasName: $_aliasNameGenerator(
      db.workspaces.id,
      db.customStatuses.workspaceId,
    ),
  );

  $$CustomStatusesTableProcessedTableManager get customStatusesRefs {
    final manager = $$CustomStatusesTableTableManager(
      $_db,
      $_db.customStatuses,
    ).filter((f) => f.workspaceId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_customStatusesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkspacesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get name => $state.composableBuilder(
    column: $state.table.name,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get category => $state.composableBuilder(
    column: $state.table.category,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get logoPath => $state.composableBuilder(
    column: $state.table.logoPath,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get currencyUnit => $state.composableBuilder(
    column: $state.table.currencyUnit,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ComposableFilter adminProfilesRefs(
    ComposableFilter Function($$AdminProfilesTableFilterComposer f) f,
  ) {
    final $$AdminProfilesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.adminProfiles,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, parentComposers) =>
          $$AdminProfilesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.adminProfiles,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return f(composer);
  }

  ComposableFilter groupsRefs(
    ComposableFilter Function($$GroupsTableFilterComposer f) f,
  ) {
    final $$GroupsTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.groups,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, parentComposers) => $$GroupsTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.groups,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return f(composer);
  }

  ComposableFilter membersRefs(
    ComposableFilter Function($$MembersTableFilterComposer f) f,
  ) {
    final $$MembersTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.members,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, parentComposers) => $$MembersTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.members,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return f(composer);
  }

  ComposableFilter attendancesRefs(
    ComposableFilter Function($$AttendancesTableFilterComposer f) f,
  ) {
    final $$AttendancesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.attendances,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, parentComposers) =>
          $$AttendancesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.attendances,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return f(composer);
  }

  ComposableFilter holidaysRefs(
    ComposableFilter Function($$HolidaysTableFilterComposer f) f,
  ) {
    final $$HolidaysTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.holidays,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, parentComposers) => $$HolidaysTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.holidays,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return f(composer);
  }

  ComposableFilter customStatusesRefs(
    ComposableFilter Function($$CustomStatusesTableFilterComposer f) f,
  ) {
    final $$CustomStatusesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.customStatuses,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, parentComposers) =>
          $$CustomStatusesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.customStatuses,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return f(composer);
  }
}

class $$WorkspacesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get name => $state.composableBuilder(
    column: $state.table.name,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get category => $state.composableBuilder(
    column: $state.table.category,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get logoPath => $state.composableBuilder(
    column: $state.table.logoPath,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get currencyUnit => $state.composableBuilder(
    column: $state.table.currencyUnit,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );
}

class $$WorkspacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkspacesTable,
          Workspace,
          $$WorkspacesTableFilterComposer,
          $$WorkspacesTableOrderingComposer,
          $$WorkspacesTableCreateCompanionBuilder,
          $$WorkspacesTableUpdateCompanionBuilder,
          (Workspace, $$WorkspacesTableReferences),
          Workspace,
          PrefetchHooks Function({
            bool adminProfilesRefs,
            bool groupsRefs,
            bool membersRefs,
            bool attendancesRefs,
            bool holidaysRefs,
            bool customStatusesRefs,
          })
        > {
  $$WorkspacesTableTableManager(_$AppDatabase db, $WorkspacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$WorkspacesTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$WorkspacesTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<String> currencyUnit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkspacesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                name: name,
                category: category,
                logoPath: logoPath,
                currencyUnit: currencyUnit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String name,
                Value<String> category = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<String> currencyUnit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkspacesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                name: name,
                category: category,
                logoPath: logoPath,
                currencyUnit: currencyUnit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WorkspacesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                adminProfilesRefs = false,
                groupsRefs = false,
                membersRefs = false,
                attendancesRefs = false,
                holidaysRefs = false,
                customStatusesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (adminProfilesRefs) db.adminProfiles,
                    if (groupsRefs) db.groups,
                    if (membersRefs) db.members,
                    if (attendancesRefs) db.attendances,
                    if (holidaysRefs) db.holidays,
                    if (customStatusesRefs) db.customStatuses,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (adminProfilesRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$WorkspacesTableReferences
                              ._adminProfilesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkspacesTableReferences(
                                db,
                                table,
                                p0,
                              ).adminProfilesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workspaceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (groupsRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$WorkspacesTableReferences
                              ._groupsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkspacesTableReferences(
                                db,
                                table,
                                p0,
                              ).groupsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workspaceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (membersRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$WorkspacesTableReferences
                              ._membersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkspacesTableReferences(
                                db,
                                table,
                                p0,
                              ).membersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workspaceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (attendancesRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$WorkspacesTableReferences
                              ._attendancesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkspacesTableReferences(
                                db,
                                table,
                                p0,
                              ).attendancesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workspaceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (holidaysRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$WorkspacesTableReferences
                              ._holidaysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkspacesTableReferences(
                                db,
                                table,
                                p0,
                              ).holidaysRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workspaceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (customStatusesRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$WorkspacesTableReferences
                              ._customStatusesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkspacesTableReferences(
                                db,
                                table,
                                p0,
                              ).customStatusesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workspaceId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WorkspacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkspacesTable,
      Workspace,
      $$WorkspacesTableFilterComposer,
      $$WorkspacesTableOrderingComposer,
      $$WorkspacesTableCreateCompanionBuilder,
      $$WorkspacesTableUpdateCompanionBuilder,
      (Workspace, $$WorkspacesTableReferences),
      Workspace,
      PrefetchHooks Function({
        bool adminProfilesRefs,
        bool groupsRefs,
        bool membersRefs,
        bool attendancesRefs,
        bool holidaysRefs,
        bool customStatusesRefs,
      })
    >;
typedef $$AdminProfilesTableCreateCompanionBuilder =
    AdminProfilesCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int?> deletedAt,
      Value<String> syncState,
      Value<Map<String, dynamic>> metaJson,
      required String workspaceId,
      Value<String> name,
      Value<String?> pinHash,
      Value<String> role,
      Value<String?> allowedGroupIdsJson,
      Value<int> rowid,
    });
typedef $$AdminProfilesTableUpdateCompanionBuilder =
    AdminProfilesCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> syncState,
      Value<Map<String, dynamic>> metaJson,
      Value<String> workspaceId,
      Value<String> name,
      Value<String?> pinHash,
      Value<String> role,
      Value<String?> allowedGroupIdsJson,
      Value<int> rowid,
    });

final class $$AdminProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $AdminProfilesTable, AdminProfile> {
  $$AdminProfilesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias(
        $_aliasNameGenerator(db.adminProfiles.workspaceId, db.workspaces.id),
      );

  $$WorkspacesTableProcessedTableManager? get workspaceId {
    if ($_item.workspaceId == null) return null;
    final manager = $$WorkspacesTableTableManager(
      $_db,
      $_db.workspaces,
    ).filter((f) => f.id($_item.workspaceId!));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AdminProfilesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $AdminProfilesTable> {
  $$AdminProfilesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get name => $state.composableBuilder(
    column: $state.table.name,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get pinHash => $state.composableBuilder(
    column: $state.table.pinHash,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get role => $state.composableBuilder(
    column: $state.table.role,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get allowedGroupIdsJson => $state.composableBuilder(
    column: $state.table.allowedGroupIdsJson,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }
}

class $$AdminProfilesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $AdminProfilesTable> {
  $$AdminProfilesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get name => $state.composableBuilder(
    column: $state.table.name,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get pinHash => $state.composableBuilder(
    column: $state.table.pinHash,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get role => $state.composableBuilder(
    column: $state.table.role,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get allowedGroupIdsJson => $state.composableBuilder(
    column: $state.table.allowedGroupIdsJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableOrderingComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }
}

class $$AdminProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AdminProfilesTable,
          AdminProfile,
          $$AdminProfilesTableFilterComposer,
          $$AdminProfilesTableOrderingComposer,
          $$AdminProfilesTableCreateCompanionBuilder,
          $$AdminProfilesTableUpdateCompanionBuilder,
          (AdminProfile, $$AdminProfilesTableReferences),
          AdminProfile,
          PrefetchHooks Function({bool workspaceId})
        > {
  $$AdminProfilesTableTableManager(_$AppDatabase db, $AdminProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$AdminProfilesTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$AdminProfilesTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String?> allowedGroupIdsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AdminProfilesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                name: name,
                pinHash: pinHash,
                role: role,
                allowedGroupIdsJson: allowedGroupIdsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String workspaceId,
                Value<String> name = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String?> allowedGroupIdsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AdminProfilesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                name: name,
                pinHash: pinHash,
                role: role,
                allowedGroupIdsJson: allowedGroupIdsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AdminProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workspaceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workspaceId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.workspaceId,
                        referencedTable: $$AdminProfilesTableReferences
                            ._workspaceIdTable(db),
                        referencedColumn: $$AdminProfilesTableReferences
                            ._workspaceIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AdminProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AdminProfilesTable,
      AdminProfile,
      $$AdminProfilesTableFilterComposer,
      $$AdminProfilesTableOrderingComposer,
      $$AdminProfilesTableCreateCompanionBuilder,
      $$AdminProfilesTableUpdateCompanionBuilder,
      (AdminProfile, $$AdminProfilesTableReferences),
      AdminProfile,
      PrefetchHooks Function({bool workspaceId})
    >;
typedef $$GroupsTableCreateCompanionBuilder = GroupsCompanion Function({
  required String id,
  required int createdAt,
  required int updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  required String workspaceId,
  required String name,
  Value<String> labelPreset,
  required String memberIdPrefix,
  Value<String> status,
  Value<int?> archivedAt,
  Value<int> rowid,
});
typedef $$GroupsTableUpdateCompanionBuilder = GroupsCompanion Function({
  Value<String> id,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  Value<String> workspaceId,
  Value<String> name,
  Value<String> labelPreset,
  Value<String> memberIdPrefix,
  Value<String> status,
  Value<int?> archivedAt,
  Value<int> rowid,
});

final class $$GroupsTableReferences
    extends BaseReferences<_$AppDatabase, $GroupsTable, Group> {
  $$GroupsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias(
        $_aliasNameGenerator(db.groups.workspaceId, db.workspaces.id),
      );

  $$WorkspacesTableProcessedTableManager? get workspaceId {
    if ($_item.workspaceId == null) return null;
    final manager = $$WorkspacesTableTableManager(
      $_db,
      $_db.workspaces,
    ).filter((f) => f.id($_item.workspaceId!));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MembersTable, List<Member>> _membersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.members,
    aliasName: $_aliasNameGenerator(db.groups.id, db.members.groupId),
  );

  $$MembersTableProcessedTableManager get membersRefs {
    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.groupId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_membersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AttendancesTable, List<Attendance>>
  _attendancesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attendances,
    aliasName: $_aliasNameGenerator(db.groups.id, db.attendances.groupId),
  );

  $$AttendancesTableProcessedTableManager get attendancesRefs {
    final manager = $$AttendancesTableTableManager(
      $_db,
      $_db.attendances,
    ).filter((f) => f.groupId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_attendancesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimeLogsTable, List<TimeLog>> _timeLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.timeLogs,
    aliasName: $_aliasNameGenerator(db.groups.id, db.timeLogs.groupId),
  );

  $$TimeLogsTableProcessedTableManager get timeLogsRefs {
    final manager = $$TimeLogsTableTableManager(
      $_db,
      $_db.timeLogs,
    ).filter((f) => f.groupId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_timeLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GroupsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $GroupsTable> {
  $$GroupsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get name => $state.composableBuilder(
    column: $state.table.name,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get labelPreset => $state.composableBuilder(
    column: $state.table.labelPreset,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get memberIdPrefix => $state.composableBuilder(
    column: $state.table.memberIdPrefix,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get status => $state.composableBuilder(
    column: $state.table.status,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get archivedAt => $state.composableBuilder(
    column: $state.table.archivedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }

  ComposableFilter membersRefs(
    ComposableFilter Function($$MembersTableFilterComposer f) f,
  ) {
    final $$MembersTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.members,
      getReferencedColumn: (t) => t.groupId,
      builder: (joinBuilder, parentComposers) => $$MembersTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.members,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return f(composer);
  }

  ComposableFilter attendancesRefs(
    ComposableFilter Function($$AttendancesTableFilterComposer f) f,
  ) {
    final $$AttendancesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.attendances,
      getReferencedColumn: (t) => t.groupId,
      builder: (joinBuilder, parentComposers) =>
          $$AttendancesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.attendances,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return f(composer);
  }

  ComposableFilter timeLogsRefs(
    ComposableFilter Function($$TimeLogsTableFilterComposer f) f,
  ) {
    final $$TimeLogsTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.timeLogs,
      getReferencedColumn: (t) => t.groupId,
      builder: (joinBuilder, parentComposers) => $$TimeLogsTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.timeLogs,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return f(composer);
  }
}

class $$GroupsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $GroupsTable> {
  $$GroupsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get name => $state.composableBuilder(
    column: $state.table.name,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get labelPreset => $state.composableBuilder(
    column: $state.table.labelPreset,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get memberIdPrefix => $state.composableBuilder(
    column: $state.table.memberIdPrefix,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get status => $state.composableBuilder(
    column: $state.table.status,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get archivedAt => $state.composableBuilder(
    column: $state.table.archivedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableOrderingComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }
}

class $$GroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GroupsTable,
          Group,
          $$GroupsTableFilterComposer,
          $$GroupsTableOrderingComposer,
          $$GroupsTableCreateCompanionBuilder,
          $$GroupsTableUpdateCompanionBuilder,
          (Group, $$GroupsTableReferences),
          Group,
          PrefetchHooks Function({
            bool workspaceId,
            bool membersRefs,
            bool attendancesRefs,
            bool timeLogsRefs,
          })
        > {
  $$GroupsTableTableManager(_$AppDatabase db, $GroupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$GroupsTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$GroupsTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> labelPreset = const Value.absent(),
                Value<String> memberIdPrefix = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GroupsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                name: name,
                labelPreset: labelPreset,
                memberIdPrefix: memberIdPrefix,
                status: status,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String workspaceId,
                required String name,
                Value<String> labelPreset = const Value.absent(),
                required String memberIdPrefix,
                Value<String> status = const Value.absent(),
                Value<int?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GroupsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                name: name,
                labelPreset: labelPreset,
                memberIdPrefix: memberIdPrefix,
                status: status,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$GroupsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                workspaceId = false,
                membersRefs = false,
                attendancesRefs = false,
                timeLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (membersRefs) db.members,
                    if (attendancesRefs) db.attendances,
                    if (timeLogsRefs) db.timeLogs,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (workspaceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.workspaceId,
                            referencedTable: $$GroupsTableReferences
                                ._workspaceIdTable(db),
                            referencedColumn: $$GroupsTableReferences
                                ._workspaceIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (membersRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$GroupsTableReferences
                              ._membersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).membersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (attendancesRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$GroupsTableReferences
                              ._attendancesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).attendancesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (timeLogsRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$GroupsTableReferences
                              ._timeLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GroupsTableReferences(
                                db,
                                table,
                                p0,
                              ).timeLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.groupId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$GroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GroupsTable,
      Group,
      $$GroupsTableFilterComposer,
      $$GroupsTableOrderingComposer,
      $$GroupsTableCreateCompanionBuilder,
      $$GroupsTableUpdateCompanionBuilder,
      (Group, $$GroupsTableReferences),
      Group,
      PrefetchHooks Function({
        bool workspaceId,
        bool membersRefs,
        bool attendancesRefs,
        bool timeLogsRefs,
      })
    >;
typedef $$MembersTableCreateCompanionBuilder = MembersCompanion Function({
  required String id,
  required int createdAt,
  required int updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  required String workspaceId,
  required String groupId,
  required String memberCode,
  required String fullName,
  Value<String?> phone,
  Value<List<String>> tagsJson,
  Value<bool> isActive,
  Value<String?> gender,
  Value<String?> dob,
  Value<String?> address,
  Value<String?> emergencyContact,
  Value<String?> bloodGroup,
  Value<int?> payRate,
  Value<String?> workPattern,
  Value<int> rowid,
});
typedef $$MembersTableUpdateCompanionBuilder = MembersCompanion Function({
  Value<String> id,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  Value<String> workspaceId,
  Value<String> groupId,
  Value<String> memberCode,
  Value<String> fullName,
  Value<String?> phone,
  Value<List<String>> tagsJson,
  Value<bool> isActive,
  Value<String?> gender,
  Value<String?> dob,
  Value<String?> address,
  Value<String?> emergencyContact,
  Value<String?> bloodGroup,
  Value<int?> payRate,
  Value<String?> workPattern,
  Value<int> rowid,
});

final class $$MembersTableReferences
    extends BaseReferences<_$AppDatabase, $MembersTable, Member> {
  $$MembersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias(
        $_aliasNameGenerator(db.members.workspaceId, db.workspaces.id),
      );

  $$WorkspacesTableProcessedTableManager? get workspaceId {
    if ($_item.workspaceId == null) return null;
    final manager = $$WorkspacesTableTableManager(
      $_db,
      $_db.workspaces,
    ).filter((f) => f.id($_item.workspaceId!));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $GroupsTable _groupIdTable(_$AppDatabase db) => db.groups.createAlias(
    $_aliasNameGenerator(db.members.groupId, db.groups.id),
  );

  $$GroupsTableProcessedTableManager? get groupId {
    if ($_item.groupId == null) return null;
    final manager = $$GroupsTableTableManager(
      $_db,
      $_db.groups,
    ).filter((f) => f.id($_item.groupId!));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AttendancesTable, List<Attendance>>
  _attendancesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attendances,
    aliasName: $_aliasNameGenerator(db.members.id, db.attendances.memberId),
  );

  $$AttendancesTableProcessedTableManager get attendancesRefs {
    final manager = $$AttendancesTableTableManager(
      $_db,
      $_db.attendances,
    ).filter((f) => f.memberId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_attendancesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimeLogsTable, List<TimeLog>> _timeLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.timeLogs,
    aliasName: $_aliasNameGenerator(db.members.id, db.timeLogs.memberId),
  );

  $$TimeLogsTableProcessedTableManager get timeLogsRefs {
    final manager = $$TimeLogsTableTableManager(
      $_db,
      $_db.timeLogs,
    ).filter((f) => f.memberId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_timeLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MembersTableFilterComposer
    extends FilterComposer<_$AppDatabase, $MembersTable> {
  $$MembersTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get memberCode => $state.composableBuilder(
    column: $state.table.memberCode,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get fullName => $state.composableBuilder(
    column: $state.table.fullName,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get phone => $state.composableBuilder(
    column: $state.table.phone,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get tagsJson => $state.composableBuilder(
    column: $state.table.tagsJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<bool> get isActive => $state.composableBuilder(
    column: $state.table.isActive,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get gender => $state.composableBuilder(
    column: $state.table.gender,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get dob => $state.composableBuilder(
    column: $state.table.dob,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get address => $state.composableBuilder(
    column: $state.table.address,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get emergencyContact => $state.composableBuilder(
    column: $state.table.emergencyContact,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get bloodGroup => $state.composableBuilder(
    column: $state.table.bloodGroup,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get payRate => $state.composableBuilder(
    column: $state.table.payRate,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get workPattern => $state.composableBuilder(
    column: $state.table.workPattern,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }

  $$GroupsTableFilterComposer get groupId {
    final $$GroupsTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $state.db.groups,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$GroupsTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.groups,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }

  ComposableFilter attendancesRefs(
    ComposableFilter Function($$AttendancesTableFilterComposer f) f,
  ) {
    final $$AttendancesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.attendances,
      getReferencedColumn: (t) => t.memberId,
      builder: (joinBuilder, parentComposers) =>
          $$AttendancesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.attendances,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return f(composer);
  }

  ComposableFilter timeLogsRefs(
    ComposableFilter Function($$TimeLogsTableFilterComposer f) f,
  ) {
    final $$TimeLogsTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.timeLogs,
      getReferencedColumn: (t) => t.memberId,
      builder: (joinBuilder, parentComposers) => $$TimeLogsTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.timeLogs,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return f(composer);
  }
}

class $$MembersTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $MembersTable> {
  $$MembersTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get memberCode => $state.composableBuilder(
    column: $state.table.memberCode,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get fullName => $state.composableBuilder(
    column: $state.table.fullName,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get phone => $state.composableBuilder(
    column: $state.table.phone,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get tagsJson => $state.composableBuilder(
    column: $state.table.tagsJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<bool> get isActive => $state.composableBuilder(
    column: $state.table.isActive,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get gender => $state.composableBuilder(
    column: $state.table.gender,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get dob => $state.composableBuilder(
    column: $state.table.dob,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get address => $state.composableBuilder(
    column: $state.table.address,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get emergencyContact => $state.composableBuilder(
    column: $state.table.emergencyContact,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get bloodGroup => $state.composableBuilder(
    column: $state.table.bloodGroup,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get payRate => $state.composableBuilder(
    column: $state.table.payRate,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get workPattern => $state.composableBuilder(
    column: $state.table.workPattern,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableOrderingComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }

  $$GroupsTableOrderingComposer get groupId {
    final $$GroupsTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $state.db.groups,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$GroupsTableOrderingComposer(
        ComposerState(
          $state.db,
          $state.db.groups,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }
}

class $$MembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MembersTable,
          Member,
          $$MembersTableFilterComposer,
          $$MembersTableOrderingComposer,
          $$MembersTableCreateCompanionBuilder,
          $$MembersTableUpdateCompanionBuilder,
          (Member, $$MembersTableReferences),
          Member,
          PrefetchHooks Function({
            bool workspaceId,
            bool groupId,
            bool attendancesRefs,
            bool timeLogsRefs,
          })
        > {
  $$MembersTableTableManager(_$AppDatabase db, $MembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$MembersTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$MembersTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> memberCode = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<List<String>> tagsJson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> dob = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> emergencyContact = const Value.absent(),
                Value<String?> bloodGroup = const Value.absent(),
                Value<int?> payRate = const Value.absent(),
                Value<String?> workPattern = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembersCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                groupId: groupId,
                memberCode: memberCode,
                fullName: fullName,
                phone: phone,
                tagsJson: tagsJson,
                isActive: isActive,
                gender: gender,
                dob: dob,
                address: address,
                emergencyContact: emergencyContact,
                bloodGroup: bloodGroup,
                payRate: payRate,
                workPattern: workPattern,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String workspaceId,
                required String groupId,
                required String memberCode,
                required String fullName,
                Value<String?> phone = const Value.absent(),
                Value<List<String>> tagsJson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> dob = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> emergencyContact = const Value.absent(),
                Value<String?> bloodGroup = const Value.absent(),
                Value<int?> payRate = const Value.absent(),
                Value<String?> workPattern = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembersCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                groupId: groupId,
                memberCode: memberCode,
                fullName: fullName,
                phone: phone,
                tagsJson: tagsJson,
                isActive: isActive,
                gender: gender,
                dob: dob,
                address: address,
                emergencyContact: emergencyContact,
                bloodGroup: bloodGroup,
                payRate: payRate,
                workPattern: workPattern,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MembersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                workspaceId = false,
                groupId = false,
                attendancesRefs = false,
                timeLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (attendancesRefs) db.attendances,
                    if (timeLogsRefs) db.timeLogs,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (workspaceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.workspaceId,
                            referencedTable: $$MembersTableReferences
                                ._workspaceIdTable(db),
                            referencedColumn: $$MembersTableReferences
                                ._workspaceIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (groupId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.groupId,
                            referencedTable: $$MembersTableReferences
                                ._groupIdTable(db),
                            referencedColumn: $$MembersTableReferences
                                ._groupIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (attendancesRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$MembersTableReferences
                              ._attendancesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembersTableReferences(
                                db,
                                table,
                                p0,
                              ).attendancesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.memberId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (timeLogsRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$MembersTableReferences
                              ._timeLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembersTableReferences(
                                db,
                                table,
                                p0,
                              ).timeLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.memberId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MembersTable,
      Member,
      $$MembersTableFilterComposer,
      $$MembersTableOrderingComposer,
      $$MembersTableCreateCompanionBuilder,
      $$MembersTableUpdateCompanionBuilder,
      (Member, $$MembersTableReferences),
      Member,
      PrefetchHooks Function({
        bool workspaceId,
        bool groupId,
        bool attendancesRefs,
        bool timeLogsRefs,
      })
    >;
typedef $$AttendancesTableCreateCompanionBuilder =
    AttendancesCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int?> deletedAt,
      Value<String> syncState,
      Value<Map<String, dynamic>> metaJson,
      required String workspaceId,
      required String groupId,
      required String memberId,
      required String attendanceDate,
      required String status,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$AttendancesTableUpdateCompanionBuilder =
    AttendancesCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> syncState,
      Value<Map<String, dynamic>> metaJson,
      Value<String> workspaceId,
      Value<String> groupId,
      Value<String> memberId,
      Value<String> attendanceDate,
      Value<String> status,
      Value<String?> note,
      Value<int> rowid,
    });

final class $$AttendancesTableReferences
    extends BaseReferences<_$AppDatabase, $AttendancesTable, Attendance> {
  $$AttendancesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias(
        $_aliasNameGenerator(db.attendances.workspaceId, db.workspaces.id),
      );

  $$WorkspacesTableProcessedTableManager? get workspaceId {
    if ($_item.workspaceId == null) return null;
    final manager = $$WorkspacesTableTableManager(
      $_db,
      $_db.workspaces,
    ).filter((f) => f.id($_item.workspaceId!));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $GroupsTable _groupIdTable(_$AppDatabase db) => db.groups.createAlias(
    $_aliasNameGenerator(db.attendances.groupId, db.groups.id),
  );

  $$GroupsTableProcessedTableManager? get groupId {
    if ($_item.groupId == null) return null;
    final manager = $$GroupsTableTableManager(
      $_db,
      $_db.groups,
    ).filter((f) => f.id($_item.groupId!));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MembersTable _memberIdTable(_$AppDatabase db) =>
      db.members.createAlias(
        $_aliasNameGenerator(db.attendances.memberId, db.members.id),
      );

  $$MembersTableProcessedTableManager? get memberId {
    if ($_item.memberId == null) return null;
    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.id($_item.memberId!));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TimeLogsTable, List<TimeLog>> _timeLogsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.timeLogs,
    aliasName: $_aliasNameGenerator(
      db.attendances.id,
      db.timeLogs.attendanceId,
    ),
  );

  $$TimeLogsTableProcessedTableManager get timeLogsRefs {
    final manager = $$TimeLogsTableTableManager(
      $_db,
      $_db.timeLogs,
    ).filter((f) => f.attendanceId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_timeLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AttendancesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $AttendancesTable> {
  $$AttendancesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get attendanceDate => $state.composableBuilder(
    column: $state.table.attendanceDate,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get status => $state.composableBuilder(
    column: $state.table.status,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get note => $state.composableBuilder(
    column: $state.table.note,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }

  $$GroupsTableFilterComposer get groupId {
    final $$GroupsTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $state.db.groups,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$GroupsTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.groups,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }

  $$MembersTableFilterComposer get memberId {
    final $$MembersTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $state.db.members,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$MembersTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.members,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }

  ComposableFilter timeLogsRefs(
    ComposableFilter Function($$TimeLogsTableFilterComposer f) f,
  ) {
    final $$TimeLogsTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $state.db.timeLogs,
      getReferencedColumn: (t) => t.attendanceId,
      builder: (joinBuilder, parentComposers) => $$TimeLogsTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.timeLogs,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return f(composer);
  }
}

class $$AttendancesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $AttendancesTable> {
  $$AttendancesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get attendanceDate => $state.composableBuilder(
    column: $state.table.attendanceDate,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get status => $state.composableBuilder(
    column: $state.table.status,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get note => $state.composableBuilder(
    column: $state.table.note,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableOrderingComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }

  $$GroupsTableOrderingComposer get groupId {
    final $$GroupsTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $state.db.groups,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$GroupsTableOrderingComposer(
        ComposerState(
          $state.db,
          $state.db.groups,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }

  $$MembersTableOrderingComposer get memberId {
    final $$MembersTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $state.db.members,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$MembersTableOrderingComposer(
        ComposerState(
          $state.db,
          $state.db.members,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }
}

class $$AttendancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttendancesTable,
          Attendance,
          $$AttendancesTableFilterComposer,
          $$AttendancesTableOrderingComposer,
          $$AttendancesTableCreateCompanionBuilder,
          $$AttendancesTableUpdateCompanionBuilder,
          (Attendance, $$AttendancesTableReferences),
          Attendance,
          PrefetchHooks Function({
            bool workspaceId,
            bool groupId,
            bool memberId,
            bool timeLogsRefs,
          })
        > {
  $$AttendancesTableTableManager(_$AppDatabase db, $AttendancesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$AttendancesTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$AttendancesTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<String> attendanceDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttendancesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                groupId: groupId,
                memberId: memberId,
                attendanceDate: attendanceDate,
                status: status,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String workspaceId,
                required String groupId,
                required String memberId,
                required String attendanceDate,
                required String status,
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttendancesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                groupId: groupId,
                memberId: memberId,
                attendanceDate: attendanceDate,
                status: status,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AttendancesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                workspaceId = false,
                groupId = false,
                memberId = false,
                timeLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (timeLogsRefs) db.timeLogs],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (workspaceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.workspaceId,
                            referencedTable: $$AttendancesTableReferences
                                ._workspaceIdTable(db),
                            referencedColumn: $$AttendancesTableReferences
                                ._workspaceIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (groupId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.groupId,
                            referencedTable: $$AttendancesTableReferences
                                ._groupIdTable(db),
                            referencedColumn: $$AttendancesTableReferences
                                ._groupIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (memberId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.memberId,
                            referencedTable: $$AttendancesTableReferences
                                ._memberIdTable(db),
                            referencedColumn: $$AttendancesTableReferences
                                ._memberIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (timeLogsRefs)
                        await $_getPrefetchedData(
                          currentTable: table,
                          referencedTable: $$AttendancesTableReferences
                              ._timeLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AttendancesTableReferences(
                                db,
                                table,
                                p0,
                              ).timeLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.attendanceId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AttendancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttendancesTable,
      Attendance,
      $$AttendancesTableFilterComposer,
      $$AttendancesTableOrderingComposer,
      $$AttendancesTableCreateCompanionBuilder,
      $$AttendancesTableUpdateCompanionBuilder,
      (Attendance, $$AttendancesTableReferences),
      Attendance,
      PrefetchHooks Function({
        bool workspaceId,
        bool groupId,
        bool memberId,
        bool timeLogsRefs,
      })
    >;
typedef $$TimeLogsTableCreateCompanionBuilder = TimeLogsCompanion Function({
  required String id,
  required int createdAt,
  required int updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  required String attendanceId,
  required String memberId,
  required String groupId,
  required String workDate,
  Value<int?> checkIn,
  Value<int?> checkOut,
  Value<int> totalMinutes,
  Value<int> rowid,
});
typedef $$TimeLogsTableUpdateCompanionBuilder = TimeLogsCompanion Function({
  Value<String> id,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  Value<String> attendanceId,
  Value<String> memberId,
  Value<String> groupId,
  Value<String> workDate,
  Value<int?> checkIn,
  Value<int?> checkOut,
  Value<int> totalMinutes,
  Value<int> rowid,
});

final class $$TimeLogsTableReferences
    extends BaseReferences<_$AppDatabase, $TimeLogsTable, TimeLog> {
  $$TimeLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AttendancesTable _attendanceIdTable(_$AppDatabase db) =>
      db.attendances.createAlias(
        $_aliasNameGenerator(db.timeLogs.attendanceId, db.attendances.id),
      );

  $$AttendancesTableProcessedTableManager? get attendanceId {
    if ($_item.attendanceId == null) return null;
    final manager = $$AttendancesTableTableManager(
      $_db,
      $_db.attendances,
    ).filter((f) => f.id($_item.attendanceId!));
    final item = $_typedResult.readTableOrNull(_attendanceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MembersTable _memberIdTable(_$AppDatabase db) => db.members
      .createAlias($_aliasNameGenerator(db.timeLogs.memberId, db.members.id));

  $$MembersTableProcessedTableManager? get memberId {
    if ($_item.memberId == null) return null;
    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.id($_item.memberId!));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $GroupsTable _groupIdTable(_$AppDatabase db) => db.groups.createAlias(
    $_aliasNameGenerator(db.timeLogs.groupId, db.groups.id),
  );

  $$GroupsTableProcessedTableManager? get groupId {
    if ($_item.groupId == null) return null;
    final manager = $$GroupsTableTableManager(
      $_db,
      $_db.groups,
    ).filter((f) => f.id($_item.groupId!));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TimeLogsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $TimeLogsTable> {
  $$TimeLogsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get workDate => $state.composableBuilder(
    column: $state.table.workDate,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get checkIn => $state.composableBuilder(
    column: $state.table.checkIn,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get checkOut => $state.composableBuilder(
    column: $state.table.checkOut,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get totalMinutes => $state.composableBuilder(
    column: $state.table.totalMinutes,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  $$AttendancesTableFilterComposer get attendanceId {
    final $$AttendancesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.attendanceId,
      referencedTable: $state.db.attendances,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$AttendancesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.attendances,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }

  $$MembersTableFilterComposer get memberId {
    final $$MembersTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $state.db.members,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$MembersTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.members,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }

  $$GroupsTableFilterComposer get groupId {
    final $$GroupsTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $state.db.groups,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$GroupsTableFilterComposer(
        ComposerState(
          $state.db,
          $state.db.groups,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }
}

class $$TimeLogsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $TimeLogsTable> {
  $$TimeLogsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get workDate => $state.composableBuilder(
    column: $state.table.workDate,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get checkIn => $state.composableBuilder(
    column: $state.table.checkIn,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get checkOut => $state.composableBuilder(
    column: $state.table.checkOut,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get totalMinutes => $state.composableBuilder(
    column: $state.table.totalMinutes,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  $$AttendancesTableOrderingComposer get attendanceId {
    final $$AttendancesTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.attendanceId,
      referencedTable: $state.db.attendances,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$AttendancesTableOrderingComposer(
            ComposerState(
              $state.db,
              $state.db.attendances,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }

  $$MembersTableOrderingComposer get memberId {
    final $$MembersTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $state.db.members,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$MembersTableOrderingComposer(
        ComposerState(
          $state.db,
          $state.db.members,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }

  $$GroupsTableOrderingComposer get groupId {
    final $$GroupsTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $state.db.groups,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) => $$GroupsTableOrderingComposer(
        ComposerState(
          $state.db,
          $state.db.groups,
          joinBuilder,
          parentComposers,
        ),
      ),
    );
    return composer;
  }
}

class $$TimeLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimeLogsTable,
          TimeLog,
          $$TimeLogsTableFilterComposer,
          $$TimeLogsTableOrderingComposer,
          $$TimeLogsTableCreateCompanionBuilder,
          $$TimeLogsTableUpdateCompanionBuilder,
          (TimeLog, $$TimeLogsTableReferences),
          TimeLog,
          PrefetchHooks Function({
            bool attendanceId,
            bool memberId,
            bool groupId,
          })
        > {
  $$TimeLogsTableTableManager(_$AppDatabase db, $TimeLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$TimeLogsTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$TimeLogsTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> attendanceId = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> workDate = const Value.absent(),
                Value<int?> checkIn = const Value.absent(),
                Value<int?> checkOut = const Value.absent(),
                Value<int> totalMinutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeLogsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                attendanceId: attendanceId,
                memberId: memberId,
                groupId: groupId,
                workDate: workDate,
                checkIn: checkIn,
                checkOut: checkOut,
                totalMinutes: totalMinutes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String attendanceId,
                required String memberId,
                required String groupId,
                required String workDate,
                Value<int?> checkIn = const Value.absent(),
                Value<int?> checkOut = const Value.absent(),
                Value<int> totalMinutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeLogsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                attendanceId: attendanceId,
                memberId: memberId,
                groupId: groupId,
                workDate: workDate,
                checkIn: checkIn,
                checkOut: checkOut,
                totalMinutes: totalMinutes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TimeLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({attendanceId = false, memberId = false, groupId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (attendanceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.attendanceId,
                            referencedTable: $$TimeLogsTableReferences
                                ._attendanceIdTable(db),
                            referencedColumn: $$TimeLogsTableReferences
                                ._attendanceIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (memberId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.memberId,
                            referencedTable: $$TimeLogsTableReferences
                                ._memberIdTable(db),
                            referencedColumn: $$TimeLogsTableReferences
                                ._memberIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (groupId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.groupId,
                            referencedTable: $$TimeLogsTableReferences
                                ._groupIdTable(db),
                            referencedColumn: $$TimeLogsTableReferences
                                ._groupIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$TimeLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimeLogsTable,
      TimeLog,
      $$TimeLogsTableFilterComposer,
      $$TimeLogsTableOrderingComposer,
      $$TimeLogsTableCreateCompanionBuilder,
      $$TimeLogsTableUpdateCompanionBuilder,
      (TimeLog, $$TimeLogsTableReferences),
      TimeLog,
      PrefetchHooks Function({bool attendanceId, bool memberId, bool groupId})
    >;
typedef $$HolidaysTableCreateCompanionBuilder = HolidaysCompanion Function({
  required String id,
  required int createdAt,
  required int updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  required String workspaceId,
  required String date,
  required String name,
  Value<String> type,
  Value<int> rowid,
});
typedef $$HolidaysTableUpdateCompanionBuilder = HolidaysCompanion Function({
  Value<String> id,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  Value<String> workspaceId,
  Value<String> date,
  Value<String> name,
  Value<String> type,
  Value<int> rowid,
});

final class $$HolidaysTableReferences
    extends BaseReferences<_$AppDatabase, $HolidaysTable, Holiday> {
  $$HolidaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias(
        $_aliasNameGenerator(db.holidays.workspaceId, db.workspaces.id),
      );

  $$WorkspacesTableProcessedTableManager? get workspaceId {
    if ($_item.workspaceId == null) return null;
    final manager = $$WorkspacesTableTableManager(
      $_db,
      $_db.workspaces,
    ).filter((f) => f.id($_item.workspaceId!));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HolidaysTableFilterComposer
    extends FilterComposer<_$AppDatabase, $HolidaysTable> {
  $$HolidaysTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get date => $state.composableBuilder(
    column: $state.table.date,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get name => $state.composableBuilder(
    column: $state.table.name,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get type => $state.composableBuilder(
    column: $state.table.type,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }
}

class $$HolidaysTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $HolidaysTable> {
  $$HolidaysTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get date => $state.composableBuilder(
    column: $state.table.date,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get name => $state.composableBuilder(
    column: $state.table.name,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get type => $state.composableBuilder(
    column: $state.table.type,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableOrderingComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }
}

class $$HolidaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HolidaysTable,
          Holiday,
          $$HolidaysTableFilterComposer,
          $$HolidaysTableOrderingComposer,
          $$HolidaysTableCreateCompanionBuilder,
          $$HolidaysTableUpdateCompanionBuilder,
          (Holiday, $$HolidaysTableReferences),
          Holiday,
          PrefetchHooks Function({bool workspaceId})
        > {
  $$HolidaysTableTableManager(_$AppDatabase db, $HolidaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$HolidaysTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$HolidaysTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HolidaysCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                date: date,
                name: name,
                type: type,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String workspaceId,
                required String date,
                required String name,
                Value<String> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HolidaysCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                date: date,
                name: name,
                type: type,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HolidaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workspaceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workspaceId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.workspaceId,
                        referencedTable: $$HolidaysTableReferences
                            ._workspaceIdTable(db),
                        referencedColumn: $$HolidaysTableReferences
                            ._workspaceIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$HolidaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HolidaysTable,
      Holiday,
      $$HolidaysTableFilterComposer,
      $$HolidaysTableOrderingComposer,
      $$HolidaysTableCreateCompanionBuilder,
      $$HolidaysTableUpdateCompanionBuilder,
      (Holiday, $$HolidaysTableReferences),
      Holiday,
      PrefetchHooks Function({bool workspaceId})
    >;
typedef $$CustomStatusesTableCreateCompanionBuilder =
    CustomStatusesCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int?> deletedAt,
      Value<String> syncState,
      Value<Map<String, dynamic>> metaJson,
      required String workspaceId,
      required String code,
      required String label,
      Value<int> color,
      Value<bool> countsAsPresent,
      Value<int> rowid,
    });
typedef $$CustomStatusesTableUpdateCompanionBuilder =
    CustomStatusesCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> syncState,
      Value<Map<String, dynamic>> metaJson,
      Value<String> workspaceId,
      Value<String> code,
      Value<String> label,
      Value<int> color,
      Value<bool> countsAsPresent,
      Value<int> rowid,
    });

final class $$CustomStatusesTableReferences
    extends BaseReferences<_$AppDatabase, $CustomStatusesTable, CustomStatuse> {
  $$CustomStatusesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias(
        $_aliasNameGenerator(db.customStatuses.workspaceId, db.workspaces.id),
      );

  $$WorkspacesTableProcessedTableManager? get workspaceId {
    if ($_item.workspaceId == null) return null;
    final manager = $$WorkspacesTableTableManager(
      $_db,
      $_db.workspaces,
    ).filter((f) => f.id($_item.workspaceId!));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomStatusesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $CustomStatusesTable> {
  $$CustomStatusesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get code => $state.composableBuilder(
    column: $state.table.code,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get label => $state.composableBuilder(
    column: $state.table.label,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get color => $state.composableBuilder(
    column: $state.table.color,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<bool> get countsAsPresent => $state.composableBuilder(
    column: $state.table.countsAsPresent,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableFilterComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }
}

class $$CustomStatusesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $CustomStatusesTable> {
  $$CustomStatusesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get code => $state.composableBuilder(
    column: $state.table.code,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get label => $state.composableBuilder(
    column: $state.table.label,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get color => $state.composableBuilder(
    column: $state.table.color,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<bool> get countsAsPresent => $state.composableBuilder(
    column: $state.table.countsAsPresent,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $state.composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $state.db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, parentComposers) =>
          $$WorkspacesTableOrderingComposer(
            ComposerState(
              $state.db,
              $state.db.workspaces,
              joinBuilder,
              parentComposers,
            ),
          ),
    );
    return composer;
  }
}

class $$CustomStatusesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomStatusesTable,
          CustomStatuse,
          $$CustomStatusesTableFilterComposer,
          $$CustomStatusesTableOrderingComposer,
          $$CustomStatusesTableCreateCompanionBuilder,
          $$CustomStatusesTableUpdateCompanionBuilder,
          (CustomStatuse, $$CustomStatusesTableReferences),
          CustomStatuse,
          PrefetchHooks Function({bool workspaceId})
        > {
  $$CustomStatusesTableTableManager(
    _$AppDatabase db,
    $CustomStatusesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$CustomStatusesTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$CustomStatusesTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<bool> countsAsPresent = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomStatusesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                code: code,
                label: label,
                color: color,
                countsAsPresent: countsAsPresent,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String workspaceId,
                required String code,
                required String label,
                Value<int> color = const Value.absent(),
                Value<bool> countsAsPresent = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomStatusesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                workspaceId: workspaceId,
                code: code,
                label: label,
                color: color,
                countsAsPresent: countsAsPresent,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CustomStatusesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workspaceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workspaceId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.workspaceId,
                        referencedTable: $$CustomStatusesTableReferences
                            ._workspaceIdTable(db),
                        referencedColumn: $$CustomStatusesTableReferences
                            ._workspaceIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CustomStatusesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomStatusesTable,
      CustomStatuse,
      $$CustomStatusesTableFilterComposer,
      $$CustomStatusesTableOrderingComposer,
      $$CustomStatusesTableCreateCompanionBuilder,
      $$CustomStatusesTableUpdateCompanionBuilder,
      (CustomStatuse, $$CustomStatusesTableReferences),
      CustomStatuse,
      PrefetchHooks Function({bool workspaceId})
    >;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  required String id,
  required int createdAt,
  required int updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  required String entity,
  required String entityId,
  required String action,
  Value<String?> oldJson,
  Value<String?> newJson,
  Value<String?> changedBy,
  required int changedAt,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> id,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  Value<String> entity,
  Value<String> entityId,
  Value<String> action,
  Value<String?> oldJson,
  Value<String?> newJson,
  Value<String?> changedBy,
  Value<int> changedAt,
  Value<int> rowid,
});

class $$AuditLogsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get entity => $state.composableBuilder(
    column: $state.table.entity,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get entityId => $state.composableBuilder(
    column: $state.table.entityId,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get action => $state.composableBuilder(
    column: $state.table.action,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get oldJson => $state.composableBuilder(
    column: $state.table.oldJson,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get newJson => $state.composableBuilder(
    column: $state.table.newJson,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get changedBy => $state.composableBuilder(
    column: $state.table.changedBy,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get changedAt => $state.composableBuilder(
    column: $state.table.changedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );
}

class $$AuditLogsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get entity => $state.composableBuilder(
    column: $state.table.entity,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get entityId => $state.composableBuilder(
    column: $state.table.entityId,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get action => $state.composableBuilder(
    column: $state.table.action,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get oldJson => $state.composableBuilder(
    column: $state.table.oldJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get newJson => $state.composableBuilder(
    column: $state.table.newJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get changedBy => $state.composableBuilder(
    column: $state.table.changedBy,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get changedAt => $state.composableBuilder(
    column: $state.table.changedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
          AuditLog,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$AuditLogsTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$AuditLogsTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String?> oldJson = const Value.absent(),
                Value<String?> newJson = const Value.absent(),
                Value<String?> changedBy = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                entity: entity,
                entityId: entityId,
                action: action,
                oldJson: oldJson,
                newJson: newJson,
                changedBy: changedBy,
                changedAt: changedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String entity,
                required String entityId,
                required String action,
                Value<String?> oldJson = const Value.absent(),
                Value<String?> newJson = const Value.absent(),
                Value<String?> changedBy = const Value.absent(),
                required int changedAt,
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                entity: entity,
                entityId: entityId,
                action: action,
                oldJson: oldJson,
                newJson: newJson,
                changedBy: changedBy,
                changedAt: changedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
      AuditLog,
      PrefetchHooks Function()
    >;
typedef $$SyncQueuesTableCreateCompanionBuilder = SyncQueuesCompanion Function({
  required String id,
  required int createdAt,
  required int updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  required String entity,
  required String entityId,
  required String operation,
  required String payloadJson,
  Value<int> retryCount,
  Value<String?> lastError,
  Value<int> rowid,
});
typedef $$SyncQueuesTableUpdateCompanionBuilder = SyncQueuesCompanion Function({
  Value<String> id,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> syncState,
  Value<Map<String, dynamic>> metaJson,
  Value<String> entity,
  Value<String> entityId,
  Value<String> operation,
  Value<String> payloadJson,
  Value<int> retryCount,
  Value<String?> lastError,
  Value<int> rowid,
});

class $$SyncQueuesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SyncQueuesTable> {
  $$SyncQueuesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnWithTypeConverterFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get entity => $state.composableBuilder(
    column: $state.table.entity,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get entityId => $state.composableBuilder(
    column: $state.table.entityId,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get operation => $state.composableBuilder(
    column: $state.table.operation,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get payloadJson => $state.composableBuilder(
    column: $state.table.payloadJson,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<int> get retryCount => $state.composableBuilder(
    column: $state.table.retryCount,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );

  ColumnFilters<String> get lastError => $state.composableBuilder(
    column: $state.table.lastError,
    builder: (column, joinBuilders) =>
        ColumnFilters(column, joinBuilders: joinBuilders),
  );
}

class $$SyncQueuesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SyncQueuesTable> {
  $$SyncQueuesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
    column: $state.table.id,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get createdAt => $state.composableBuilder(
    column: $state.table.createdAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get updatedAt => $state.composableBuilder(
    column: $state.table.updatedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get deletedAt => $state.composableBuilder(
    column: $state.table.deletedAt,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get syncState => $state.composableBuilder(
    column: $state.table.syncState,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get metaJson => $state.composableBuilder(
    column: $state.table.metaJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get entity => $state.composableBuilder(
    column: $state.table.entity,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get entityId => $state.composableBuilder(
    column: $state.table.entityId,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get operation => $state.composableBuilder(
    column: $state.table.operation,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get payloadJson => $state.composableBuilder(
    column: $state.table.payloadJson,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<int> get retryCount => $state.composableBuilder(
    column: $state.table.retryCount,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );

  ColumnOrderings<String> get lastError => $state.composableBuilder(
    column: $state.table.lastError,
    builder: (column, joinBuilders) =>
        ColumnOrderings(column, joinBuilders: joinBuilders),
  );
}

class $$SyncQueuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueuesTable,
          SyncQueue,
          $$SyncQueuesTableFilterComposer,
          $$SyncQueuesTableOrderingComposer,
          $$SyncQueuesTableCreateCompanionBuilder,
          $$SyncQueuesTableUpdateCompanionBuilder,
          (
            SyncQueue,
            BaseReferences<_$AppDatabase, $SyncQueuesTable, SyncQueue>,
          ),
          SyncQueue,
          PrefetchHooks Function()
        > {
  $$SyncQueuesTableTableManager(_$AppDatabase db, $SyncQueuesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$SyncQueuesTableFilterComposer(
            ComposerState(db, table),
          ),
          orderingComposer: $$SyncQueuesTableOrderingComposer(
            ComposerState(db, table),
          ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncQueuesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                entity: entity,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                retryCount: retryCount,
                lastError: lastError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<Map<String, dynamic>> metaJson = const Value.absent(),
                required String entity,
                required String entityId,
                required String operation,
                required String payloadJson,
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncQueuesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncState: syncState,
                metaJson: metaJson,
                entity: entity,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                retryCount: retryCount,
                lastError: lastError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueuesTable,
      SyncQueue,
      $$SyncQueuesTableFilterComposer,
      $$SyncQueuesTableOrderingComposer,
      $$SyncQueuesTableCreateCompanionBuilder,
      $$SyncQueuesTableUpdateCompanionBuilder,
      (SyncQueue, BaseReferences<_$AppDatabase, $SyncQueuesTable, SyncQueue>),
      SyncQueue,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WorkspacesTableTableManager get workspaces =>
      $$WorkspacesTableTableManager(_db, _db.workspaces);
  $$AdminProfilesTableTableManager get adminProfiles =>
      $$AdminProfilesTableTableManager(_db, _db.adminProfiles);
  $$GroupsTableTableManager get groups =>
      $$GroupsTableTableManager(_db, _db.groups);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db, _db.members);
  $$AttendancesTableTableManager get attendances =>
      $$AttendancesTableTableManager(_db, _db.attendances);
  $$TimeLogsTableTableManager get timeLogs =>
      $$TimeLogsTableTableManager(_db, _db.timeLogs);
  $$HolidaysTableTableManager get holidays =>
      $$HolidaysTableTableManager(_db, _db.holidays);
  $$CustomStatusesTableTableManager get customStatuses =>
      $$CustomStatusesTableTableManager(_db, _db.customStatuses);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$SyncQueuesTableTableManager get syncQueues =>
      $$SyncQueuesTableTableManager(_db, _db.syncQueues);
}
