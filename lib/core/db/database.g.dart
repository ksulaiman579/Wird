// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _avatarEmojiMeta = const VerificationMeta(
    'avatarEmoji',
  );
  @override
  late final GeneratedColumn<String> avatarEmoji = GeneratedColumn<String>(
    'avatar_emoji',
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
  @override
  List<GeneratedColumn> get $columns => [id, name, avatarEmoji, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('avatar_emoji')) {
      context.handle(
        _avatarEmojiMeta,
        avatarEmoji.isAcceptableOrUnknown(
          data['avatar_emoji']!,
          _avatarEmojiMeta,
        ),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      avatarEmoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_emoji'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final int id;
  final String name;
  final String? avatarEmoji;
  final DateTime createdAt;
  const UserProfile({
    required this.id,
    required this.name,
    this.avatarEmoji,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || avatarEmoji != null) {
      map['avatar_emoji'] = Variable<String>(avatarEmoji);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      name: Value(name),
      avatarEmoji: avatarEmoji == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarEmoji),
      createdAt: Value(createdAt),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      avatarEmoji: serializer.fromJson<String?>(json['avatarEmoji']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'avatarEmoji': serializer.toJson<String?>(avatarEmoji),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UserProfile copyWith({
    int? id,
    String? name,
    Value<String?> avatarEmoji = const Value.absent(),
    DateTime? createdAt,
  }) => UserProfile(
    id: id ?? this.id,
    name: name ?? this.name,
    avatarEmoji: avatarEmoji.present ? avatarEmoji.value : this.avatarEmoji,
    createdAt: createdAt ?? this.createdAt,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      avatarEmoji: data.avatarEmoji.present
          ? data.avatarEmoji.value
          : this.avatarEmoji,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('avatarEmoji: $avatarEmoji, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, avatarEmoji, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.avatarEmoji == this.avatarEmoji &&
          other.createdAt == this.createdAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> avatarEmoji;
  final Value<DateTime> createdAt;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.avatarEmoji = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.avatarEmoji = const Value.absent(),
    required DateTime createdAt,
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<UserProfile> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? avatarEmoji,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (avatarEmoji != null) 'avatar_emoji': avatarEmoji,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? avatarEmoji,
    Value<DateTime>? createdAt,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (avatarEmoji.present) {
      map['avatar_emoji'] = Variable<String>(avatarEmoji.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('avatarEmoji: $avatarEmoji, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $UserPlansTable extends UserPlans
    with TableInfo<$UserPlansTable, UserPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quranSelectionTypeMeta =
      const VerificationMeta('quranSelectionType');
  @override
  late final GeneratedColumn<String> quranSelectionType =
      GeneratedColumn<String>(
        'quran_selection_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _quranSelectionJsonMeta =
      const VerificationMeta('quranSelectionJson');
  @override
  late final GeneratedColumn<String> quranSelectionJson =
      GeneratedColumn<String>(
        'quran_selection_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('normal'),
  );
  static const VerificationMeta _dailyMinutesMeta = const VerificationMeta(
    'dailyMinutes',
  );
  @override
  late final GeneratedColumn<int> dailyMinutes = GeneratedColumn<int>(
    'daily_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reciterMeta = const VerificationMeta(
    'reciter',
  );
  @override
  late final GeneratedColumn<String> reciter = GeneratedColumn<String>(
    'reciter',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Husary_128kbps'),
  );
  static const VerificationMeta _weeklyGoalMeta = const VerificationMeta(
    'weeklyGoal',
  );
  @override
  late final GeneratedColumn<int> weeklyGoal = GeneratedColumn<int>(
    'weekly_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scope,
    quranSelectionType,
    quranSelectionJson,
    direction,
    dailyMinutes,
    reciter,
    weeklyGoal,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('quran_selection_type')) {
      context.handle(
        _quranSelectionTypeMeta,
        quranSelectionType.isAcceptableOrUnknown(
          data['quran_selection_type']!,
          _quranSelectionTypeMeta,
        ),
      );
    }
    if (data.containsKey('quran_selection_json')) {
      context.handle(
        _quranSelectionJsonMeta,
        quranSelectionJson.isAcceptableOrUnknown(
          data['quran_selection_json']!,
          _quranSelectionJsonMeta,
        ),
      );
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    }
    if (data.containsKey('daily_minutes')) {
      context.handle(
        _dailyMinutesMeta,
        dailyMinutes.isAcceptableOrUnknown(
          data['daily_minutes']!,
          _dailyMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dailyMinutesMeta);
    }
    if (data.containsKey('reciter')) {
      context.handle(
        _reciterMeta,
        reciter.isAcceptableOrUnknown(data['reciter']!, _reciterMeta),
      );
    }
    if (data.containsKey('weekly_goal')) {
      context.handle(
        _weeklyGoalMeta,
        weeklyGoal.isAcceptableOrUnknown(data['weekly_goal']!, _weeklyGoalMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      quranSelectionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quran_selection_type'],
      ),
      quranSelectionJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quran_selection_json'],
      ),
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
      dailyMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_minutes'],
      )!,
      reciter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reciter'],
      )!,
      weeklyGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_goal'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $UserPlansTable createAlias(String alias) {
    return $UserPlansTable(attachedDatabase, alias);
  }
}

class UserPlan extends DataClass implements Insertable<UserPlan> {
  final int id;
  final String scope;
  final String? quranSelectionType;
  final String? quranSelectionJson;
  final String direction;
  final int dailyMinutes;
  final String reciter;
  final int weeklyGoal;
  final DateTime createdAt;
  const UserPlan({
    required this.id,
    required this.scope,
    this.quranSelectionType,
    this.quranSelectionJson,
    required this.direction,
    required this.dailyMinutes,
    required this.reciter,
    required this.weeklyGoal,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['scope'] = Variable<String>(scope);
    if (!nullToAbsent || quranSelectionType != null) {
      map['quran_selection_type'] = Variable<String>(quranSelectionType);
    }
    if (!nullToAbsent || quranSelectionJson != null) {
      map['quran_selection_json'] = Variable<String>(quranSelectionJson);
    }
    map['direction'] = Variable<String>(direction);
    map['daily_minutes'] = Variable<int>(dailyMinutes);
    map['reciter'] = Variable<String>(reciter);
    map['weekly_goal'] = Variable<int>(weeklyGoal);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UserPlansCompanion toCompanion(bool nullToAbsent) {
    return UserPlansCompanion(
      id: Value(id),
      scope: Value(scope),
      quranSelectionType: quranSelectionType == null && nullToAbsent
          ? const Value.absent()
          : Value(quranSelectionType),
      quranSelectionJson: quranSelectionJson == null && nullToAbsent
          ? const Value.absent()
          : Value(quranSelectionJson),
      direction: Value(direction),
      dailyMinutes: Value(dailyMinutes),
      reciter: Value(reciter),
      weeklyGoal: Value(weeklyGoal),
      createdAt: Value(createdAt),
    );
  }

  factory UserPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPlan(
      id: serializer.fromJson<int>(json['id']),
      scope: serializer.fromJson<String>(json['scope']),
      quranSelectionType: serializer.fromJson<String?>(
        json['quranSelectionType'],
      ),
      quranSelectionJson: serializer.fromJson<String?>(
        json['quranSelectionJson'],
      ),
      direction: serializer.fromJson<String>(json['direction']),
      dailyMinutes: serializer.fromJson<int>(json['dailyMinutes']),
      reciter: serializer.fromJson<String>(json['reciter']),
      weeklyGoal: serializer.fromJson<int>(json['weeklyGoal']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scope': serializer.toJson<String>(scope),
      'quranSelectionType': serializer.toJson<String?>(quranSelectionType),
      'quranSelectionJson': serializer.toJson<String?>(quranSelectionJson),
      'direction': serializer.toJson<String>(direction),
      'dailyMinutes': serializer.toJson<int>(dailyMinutes),
      'reciter': serializer.toJson<String>(reciter),
      'weeklyGoal': serializer.toJson<int>(weeklyGoal),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UserPlan copyWith({
    int? id,
    String? scope,
    Value<String?> quranSelectionType = const Value.absent(),
    Value<String?> quranSelectionJson = const Value.absent(),
    String? direction,
    int? dailyMinutes,
    String? reciter,
    int? weeklyGoal,
    DateTime? createdAt,
  }) => UserPlan(
    id: id ?? this.id,
    scope: scope ?? this.scope,
    quranSelectionType: quranSelectionType.present
        ? quranSelectionType.value
        : this.quranSelectionType,
    quranSelectionJson: quranSelectionJson.present
        ? quranSelectionJson.value
        : this.quranSelectionJson,
    direction: direction ?? this.direction,
    dailyMinutes: dailyMinutes ?? this.dailyMinutes,
    reciter: reciter ?? this.reciter,
    weeklyGoal: weeklyGoal ?? this.weeklyGoal,
    createdAt: createdAt ?? this.createdAt,
  );
  UserPlan copyWithCompanion(UserPlansCompanion data) {
    return UserPlan(
      id: data.id.present ? data.id.value : this.id,
      scope: data.scope.present ? data.scope.value : this.scope,
      quranSelectionType: data.quranSelectionType.present
          ? data.quranSelectionType.value
          : this.quranSelectionType,
      quranSelectionJson: data.quranSelectionJson.present
          ? data.quranSelectionJson.value
          : this.quranSelectionJson,
      direction: data.direction.present ? data.direction.value : this.direction,
      dailyMinutes: data.dailyMinutes.present
          ? data.dailyMinutes.value
          : this.dailyMinutes,
      reciter: data.reciter.present ? data.reciter.value : this.reciter,
      weeklyGoal: data.weeklyGoal.present
          ? data.weeklyGoal.value
          : this.weeklyGoal,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPlan(')
          ..write('id: $id, ')
          ..write('scope: $scope, ')
          ..write('quranSelectionType: $quranSelectionType, ')
          ..write('quranSelectionJson: $quranSelectionJson, ')
          ..write('direction: $direction, ')
          ..write('dailyMinutes: $dailyMinutes, ')
          ..write('reciter: $reciter, ')
          ..write('weeklyGoal: $weeklyGoal, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scope,
    quranSelectionType,
    quranSelectionJson,
    direction,
    dailyMinutes,
    reciter,
    weeklyGoal,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPlan &&
          other.id == this.id &&
          other.scope == this.scope &&
          other.quranSelectionType == this.quranSelectionType &&
          other.quranSelectionJson == this.quranSelectionJson &&
          other.direction == this.direction &&
          other.dailyMinutes == this.dailyMinutes &&
          other.reciter == this.reciter &&
          other.weeklyGoal == this.weeklyGoal &&
          other.createdAt == this.createdAt);
}

class UserPlansCompanion extends UpdateCompanion<UserPlan> {
  final Value<int> id;
  final Value<String> scope;
  final Value<String?> quranSelectionType;
  final Value<String?> quranSelectionJson;
  final Value<String> direction;
  final Value<int> dailyMinutes;
  final Value<String> reciter;
  final Value<int> weeklyGoal;
  final Value<DateTime> createdAt;
  const UserPlansCompanion({
    this.id = const Value.absent(),
    this.scope = const Value.absent(),
    this.quranSelectionType = const Value.absent(),
    this.quranSelectionJson = const Value.absent(),
    this.direction = const Value.absent(),
    this.dailyMinutes = const Value.absent(),
    this.reciter = const Value.absent(),
    this.weeklyGoal = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UserPlansCompanion.insert({
    this.id = const Value.absent(),
    required String scope,
    this.quranSelectionType = const Value.absent(),
    this.quranSelectionJson = const Value.absent(),
    this.direction = const Value.absent(),
    required int dailyMinutes,
    this.reciter = const Value.absent(),
    this.weeklyGoal = const Value.absent(),
    required DateTime createdAt,
  }) : scope = Value(scope),
       dailyMinutes = Value(dailyMinutes),
       createdAt = Value(createdAt);
  static Insertable<UserPlan> custom({
    Expression<int>? id,
    Expression<String>? scope,
    Expression<String>? quranSelectionType,
    Expression<String>? quranSelectionJson,
    Expression<String>? direction,
    Expression<int>? dailyMinutes,
    Expression<String>? reciter,
    Expression<int>? weeklyGoal,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scope != null) 'scope': scope,
      if (quranSelectionType != null)
        'quran_selection_type': quranSelectionType,
      if (quranSelectionJson != null)
        'quran_selection_json': quranSelectionJson,
      if (direction != null) 'direction': direction,
      if (dailyMinutes != null) 'daily_minutes': dailyMinutes,
      if (reciter != null) 'reciter': reciter,
      if (weeklyGoal != null) 'weekly_goal': weeklyGoal,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UserPlansCompanion copyWith({
    Value<int>? id,
    Value<String>? scope,
    Value<String?>? quranSelectionType,
    Value<String?>? quranSelectionJson,
    Value<String>? direction,
    Value<int>? dailyMinutes,
    Value<String>? reciter,
    Value<int>? weeklyGoal,
    Value<DateTime>? createdAt,
  }) {
    return UserPlansCompanion(
      id: id ?? this.id,
      scope: scope ?? this.scope,
      quranSelectionType: quranSelectionType ?? this.quranSelectionType,
      quranSelectionJson: quranSelectionJson ?? this.quranSelectionJson,
      direction: direction ?? this.direction,
      dailyMinutes: dailyMinutes ?? this.dailyMinutes,
      reciter: reciter ?? this.reciter,
      weeklyGoal: weeklyGoal ?? this.weeklyGoal,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (quranSelectionType.present) {
      map['quran_selection_type'] = Variable<String>(quranSelectionType.value);
    }
    if (quranSelectionJson.present) {
      map['quran_selection_json'] = Variable<String>(quranSelectionJson.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (dailyMinutes.present) {
      map['daily_minutes'] = Variable<int>(dailyMinutes.value);
    }
    if (reciter.present) {
      map['reciter'] = Variable<String>(reciter.value);
    }
    if (weeklyGoal.present) {
      map['weekly_goal'] = Variable<int>(weeklyGoal.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPlansCompanion(')
          ..write('id: $id, ')
          ..write('scope: $scope, ')
          ..write('quranSelectionType: $quranSelectionType, ')
          ..write('quranSelectionJson: $quranSelectionJson, ')
          ..write('direction: $direction, ')
          ..write('dailyMinutes: $dailyMinutes, ')
          ..write('reciter: $reciter, ')
          ..write('weeklyGoal: $weeklyGoal, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SrsItemsTable extends SrsItems with TableInfo<$SrsItemsTable, SrsItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SrsItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _contentTypeMeta = const VerificationMeta(
    'contentType',
  );
  @override
  late final GeneratedColumn<String> contentType = GeneratedColumn<String>(
    'content_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentKeyMeta = const VerificationMeta(
    'contentKey',
  );
  @override
  late final GeneratedColumn<String> contentKey = GeneratedColumn<String>(
    'content_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wordCountMeta = const VerificationMeta(
    'wordCount',
  );
  @override
  late final GeneratedColumn<int> wordCount = GeneratedColumn<int>(
    'word_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    defaultValue: const Constant('new'),
  );
  static const VerificationMeta _easeFactorMeta = const VerificationMeta(
    'easeFactor',
  );
  @override
  late final GeneratedColumn<double> easeFactor = GeneratedColumn<double>(
    'ease_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2.5),
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _repetitionsMeta = const VerificationMeta(
    'repetitions',
  );
  @override
  late final GeneratedColumn<int> repetitions = GeneratedColumn<int>(
    'repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _learningStepMeta = const VerificationMeta(
    'learningStep',
  );
  @override
  late final GeneratedColumn<int> learningStep = GeneratedColumn<int>(
    'learning_step',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _introducedAtMeta = const VerificationMeta(
    'introducedAt',
  );
  @override
  late final GeneratedColumn<DateTime> introducedAt = GeneratedColumn<DateTime>(
    'introduced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contentType,
    contentKey,
    orderIndex,
    wordCount,
    status,
    easeFactor,
    intervalDays,
    repetitions,
    learningStep,
    dueDate,
    introducedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'srs_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<SrsItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content_type')) {
      context.handle(
        _contentTypeMeta,
        contentType.isAcceptableOrUnknown(
          data['content_type']!,
          _contentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentTypeMeta);
    }
    if (data.containsKey('content_key')) {
      context.handle(
        _contentKeyMeta,
        contentKey.isAcceptableOrUnknown(data['content_key']!, _contentKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_contentKeyMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    if (data.containsKey('word_count')) {
      context.handle(
        _wordCountMeta,
        wordCount.isAcceptableOrUnknown(data['word_count']!, _wordCountMeta),
      );
    } else if (isInserting) {
      context.missing(_wordCountMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('ease_factor')) {
      context.handle(
        _easeFactorMeta,
        easeFactor.isAcceptableOrUnknown(data['ease_factor']!, _easeFactorMeta),
      );
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('repetitions')) {
      context.handle(
        _repetitionsMeta,
        repetitions.isAcceptableOrUnknown(
          data['repetitions']!,
          _repetitionsMeta,
        ),
      );
    }
    if (data.containsKey('learning_step')) {
      context.handle(
        _learningStepMeta,
        learningStep.isAcceptableOrUnknown(
          data['learning_step']!,
          _learningStepMeta,
        ),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('introduced_at')) {
      context.handle(
        _introducedAtMeta,
        introducedAt.isAcceptableOrUnknown(
          data['introduced_at']!,
          _introducedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SrsItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SrsItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_type'],
      )!,
      contentKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_key'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
      wordCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}word_count'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      easeFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ease_factor'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
      learningStep: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}learning_step'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date'],
      ),
      introducedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}introduced_at'],
      ),
    );
  }

  @override
  $SrsItemsTable createAlias(String alias) {
    return $SrsItemsTable(attachedDatabase, alias);
  }
}

class SrsItem extends DataClass implements Insertable<SrsItem> {
  final int id;
  final String contentType;
  final String contentKey;
  final int orderIndex;
  final int wordCount;
  final String status;
  final double easeFactor;
  final int intervalDays;
  final int repetitions;
  final int learningStep;
  final DateTime? dueDate;
  final DateTime? introducedAt;
  const SrsItem({
    required this.id,
    required this.contentType,
    required this.contentKey,
    required this.orderIndex,
    required this.wordCount,
    required this.status,
    required this.easeFactor,
    required this.intervalDays,
    required this.repetitions,
    required this.learningStep,
    this.dueDate,
    this.introducedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content_type'] = Variable<String>(contentType);
    map['content_key'] = Variable<String>(contentKey);
    map['order_index'] = Variable<int>(orderIndex);
    map['word_count'] = Variable<int>(wordCount);
    map['status'] = Variable<String>(status);
    map['ease_factor'] = Variable<double>(easeFactor);
    map['interval_days'] = Variable<int>(intervalDays);
    map['repetitions'] = Variable<int>(repetitions);
    map['learning_step'] = Variable<int>(learningStep);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    if (!nullToAbsent || introducedAt != null) {
      map['introduced_at'] = Variable<DateTime>(introducedAt);
    }
    return map;
  }

  SrsItemsCompanion toCompanion(bool nullToAbsent) {
    return SrsItemsCompanion(
      id: Value(id),
      contentType: Value(contentType),
      contentKey: Value(contentKey),
      orderIndex: Value(orderIndex),
      wordCount: Value(wordCount),
      status: Value(status),
      easeFactor: Value(easeFactor),
      intervalDays: Value(intervalDays),
      repetitions: Value(repetitions),
      learningStep: Value(learningStep),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      introducedAt: introducedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(introducedAt),
    );
  }

  factory SrsItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SrsItem(
      id: serializer.fromJson<int>(json['id']),
      contentType: serializer.fromJson<String>(json['contentType']),
      contentKey: serializer.fromJson<String>(json['contentKey']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
      wordCount: serializer.fromJson<int>(json['wordCount']),
      status: serializer.fromJson<String>(json['status']),
      easeFactor: serializer.fromJson<double>(json['easeFactor']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
      learningStep: serializer.fromJson<int>(json['learningStep']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      introducedAt: serializer.fromJson<DateTime?>(json['introducedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contentType': serializer.toJson<String>(contentType),
      'contentKey': serializer.toJson<String>(contentKey),
      'orderIndex': serializer.toJson<int>(orderIndex),
      'wordCount': serializer.toJson<int>(wordCount),
      'status': serializer.toJson<String>(status),
      'easeFactor': serializer.toJson<double>(easeFactor),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'repetitions': serializer.toJson<int>(repetitions),
      'learningStep': serializer.toJson<int>(learningStep),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'introducedAt': serializer.toJson<DateTime?>(introducedAt),
    };
  }

  SrsItem copyWith({
    int? id,
    String? contentType,
    String? contentKey,
    int? orderIndex,
    int? wordCount,
    String? status,
    double? easeFactor,
    int? intervalDays,
    int? repetitions,
    int? learningStep,
    Value<DateTime?> dueDate = const Value.absent(),
    Value<DateTime?> introducedAt = const Value.absent(),
  }) => SrsItem(
    id: id ?? this.id,
    contentType: contentType ?? this.contentType,
    contentKey: contentKey ?? this.contentKey,
    orderIndex: orderIndex ?? this.orderIndex,
    wordCount: wordCount ?? this.wordCount,
    status: status ?? this.status,
    easeFactor: easeFactor ?? this.easeFactor,
    intervalDays: intervalDays ?? this.intervalDays,
    repetitions: repetitions ?? this.repetitions,
    learningStep: learningStep ?? this.learningStep,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    introducedAt: introducedAt.present ? introducedAt.value : this.introducedAt,
  );
  SrsItem copyWithCompanion(SrsItemsCompanion data) {
    return SrsItem(
      id: data.id.present ? data.id.value : this.id,
      contentType: data.contentType.present
          ? data.contentType.value
          : this.contentType,
      contentKey: data.contentKey.present
          ? data.contentKey.value
          : this.contentKey,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
      wordCount: data.wordCount.present ? data.wordCount.value : this.wordCount,
      status: data.status.present ? data.status.value : this.status,
      easeFactor: data.easeFactor.present
          ? data.easeFactor.value
          : this.easeFactor,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
      learningStep: data.learningStep.present
          ? data.learningStep.value
          : this.learningStep,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      introducedAt: data.introducedAt.present
          ? data.introducedAt.value
          : this.introducedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SrsItem(')
          ..write('id: $id, ')
          ..write('contentType: $contentType, ')
          ..write('contentKey: $contentKey, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('wordCount: $wordCount, ')
          ..write('status: $status, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('learningStep: $learningStep, ')
          ..write('dueDate: $dueDate, ')
          ..write('introducedAt: $introducedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    contentType,
    contentKey,
    orderIndex,
    wordCount,
    status,
    easeFactor,
    intervalDays,
    repetitions,
    learningStep,
    dueDate,
    introducedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SrsItem &&
          other.id == this.id &&
          other.contentType == this.contentType &&
          other.contentKey == this.contentKey &&
          other.orderIndex == this.orderIndex &&
          other.wordCount == this.wordCount &&
          other.status == this.status &&
          other.easeFactor == this.easeFactor &&
          other.intervalDays == this.intervalDays &&
          other.repetitions == this.repetitions &&
          other.learningStep == this.learningStep &&
          other.dueDate == this.dueDate &&
          other.introducedAt == this.introducedAt);
}

class SrsItemsCompanion extends UpdateCompanion<SrsItem> {
  final Value<int> id;
  final Value<String> contentType;
  final Value<String> contentKey;
  final Value<int> orderIndex;
  final Value<int> wordCount;
  final Value<String> status;
  final Value<double> easeFactor;
  final Value<int> intervalDays;
  final Value<int> repetitions;
  final Value<int> learningStep;
  final Value<DateTime?> dueDate;
  final Value<DateTime?> introducedAt;
  const SrsItemsCompanion({
    this.id = const Value.absent(),
    this.contentType = const Value.absent(),
    this.contentKey = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.wordCount = const Value.absent(),
    this.status = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.learningStep = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.introducedAt = const Value.absent(),
  });
  SrsItemsCompanion.insert({
    this.id = const Value.absent(),
    required String contentType,
    required String contentKey,
    required int orderIndex,
    required int wordCount,
    this.status = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.learningStep = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.introducedAt = const Value.absent(),
  }) : contentType = Value(contentType),
       contentKey = Value(contentKey),
       orderIndex = Value(orderIndex),
       wordCount = Value(wordCount);
  static Insertable<SrsItem> custom({
    Expression<int>? id,
    Expression<String>? contentType,
    Expression<String>? contentKey,
    Expression<int>? orderIndex,
    Expression<int>? wordCount,
    Expression<String>? status,
    Expression<double>? easeFactor,
    Expression<int>? intervalDays,
    Expression<int>? repetitions,
    Expression<int>? learningStep,
    Expression<DateTime>? dueDate,
    Expression<DateTime>? introducedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contentType != null) 'content_type': contentType,
      if (contentKey != null) 'content_key': contentKey,
      if (orderIndex != null) 'order_index': orderIndex,
      if (wordCount != null) 'word_count': wordCount,
      if (status != null) 'status': status,
      if (easeFactor != null) 'ease_factor': easeFactor,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (repetitions != null) 'repetitions': repetitions,
      if (learningStep != null) 'learning_step': learningStep,
      if (dueDate != null) 'due_date': dueDate,
      if (introducedAt != null) 'introduced_at': introducedAt,
    });
  }

  SrsItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? contentType,
    Value<String>? contentKey,
    Value<int>? orderIndex,
    Value<int>? wordCount,
    Value<String>? status,
    Value<double>? easeFactor,
    Value<int>? intervalDays,
    Value<int>? repetitions,
    Value<int>? learningStep,
    Value<DateTime?>? dueDate,
    Value<DateTime?>? introducedAt,
  }) {
    return SrsItemsCompanion(
      id: id ?? this.id,
      contentType: contentType ?? this.contentType,
      contentKey: contentKey ?? this.contentKey,
      orderIndex: orderIndex ?? this.orderIndex,
      wordCount: wordCount ?? this.wordCount,
      status: status ?? this.status,
      easeFactor: easeFactor ?? this.easeFactor,
      intervalDays: intervalDays ?? this.intervalDays,
      repetitions: repetitions ?? this.repetitions,
      learningStep: learningStep ?? this.learningStep,
      dueDate: dueDate ?? this.dueDate,
      introducedAt: introducedAt ?? this.introducedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contentType.present) {
      map['content_type'] = Variable<String>(contentType.value);
    }
    if (contentKey.present) {
      map['content_key'] = Variable<String>(contentKey.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (wordCount.present) {
      map['word_count'] = Variable<int>(wordCount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (easeFactor.present) {
      map['ease_factor'] = Variable<double>(easeFactor.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    if (learningStep.present) {
      map['learning_step'] = Variable<int>(learningStep.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (introducedAt.present) {
      map['introduced_at'] = Variable<DateTime>(introducedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SrsItemsCompanion(')
          ..write('id: $id, ')
          ..write('contentType: $contentType, ')
          ..write('contentKey: $contentKey, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('wordCount: $wordCount, ')
          ..write('status: $status, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('learningStep: $learningStep, ')
          ..write('dueDate: $dueDate, ')
          ..write('introducedAt: $introducedAt')
          ..write(')'))
        .toString();
  }
}

class $ReviewLogsTable extends ReviewLogs
    with TableInfo<$ReviewLogsTable, ReviewLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES srs_items (id)',
    ),
  );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> reviewedAt = GeneratedColumn<DateTime>(
    'reviewed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<int> grade = GeneratedColumn<int>(
    'grade',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalBeforeMeta = const VerificationMeta(
    'intervalBefore',
  );
  @override
  late final GeneratedColumn<int> intervalBefore = GeneratedColumn<int>(
    'interval_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalAfterMeta = const VerificationMeta(
    'intervalAfter',
  );
  @override
  late final GeneratedColumn<int> intervalAfter = GeneratedColumn<int>(
    'interval_after',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    reviewedAt,
    grade,
    intervalBefore,
    intervalAfter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
        _gradeMeta,
        grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta),
      );
    } else if (isInserting) {
      context.missing(_gradeMeta);
    }
    if (data.containsKey('interval_before')) {
      context.handle(
        _intervalBeforeMeta,
        intervalBefore.isAcceptableOrUnknown(
          data['interval_before']!,
          _intervalBeforeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalBeforeMeta);
    }
    if (data.containsKey('interval_after')) {
      context.handle(
        _intervalAfterMeta,
        intervalAfter.isAcceptableOrUnknown(
          data['interval_after']!,
          _intervalAfterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalAfterMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReviewLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      )!,
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reviewed_at'],
      )!,
      grade: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grade'],
      )!,
      intervalBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_before'],
      )!,
      intervalAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_after'],
      )!,
    );
  }

  @override
  $ReviewLogsTable createAlias(String alias) {
    return $ReviewLogsTable(attachedDatabase, alias);
  }
}

class ReviewLog extends DataClass implements Insertable<ReviewLog> {
  final int id;
  final int itemId;
  final DateTime reviewedAt;
  final int grade;
  final int intervalBefore;
  final int intervalAfter;
  const ReviewLog({
    required this.id,
    required this.itemId,
    required this.reviewedAt,
    required this.grade,
    required this.intervalBefore,
    required this.intervalAfter,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['reviewed_at'] = Variable<DateTime>(reviewedAt);
    map['grade'] = Variable<int>(grade);
    map['interval_before'] = Variable<int>(intervalBefore);
    map['interval_after'] = Variable<int>(intervalAfter);
    return map;
  }

  ReviewLogsCompanion toCompanion(bool nullToAbsent) {
    return ReviewLogsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      reviewedAt: Value(reviewedAt),
      grade: Value(grade),
      intervalBefore: Value(intervalBefore),
      intervalAfter: Value(intervalAfter),
    );
  }

  factory ReviewLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewLog(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      reviewedAt: serializer.fromJson<DateTime>(json['reviewedAt']),
      grade: serializer.fromJson<int>(json['grade']),
      intervalBefore: serializer.fromJson<int>(json['intervalBefore']),
      intervalAfter: serializer.fromJson<int>(json['intervalAfter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'reviewedAt': serializer.toJson<DateTime>(reviewedAt),
      'grade': serializer.toJson<int>(grade),
      'intervalBefore': serializer.toJson<int>(intervalBefore),
      'intervalAfter': serializer.toJson<int>(intervalAfter),
    };
  }

  ReviewLog copyWith({
    int? id,
    int? itemId,
    DateTime? reviewedAt,
    int? grade,
    int? intervalBefore,
    int? intervalAfter,
  }) => ReviewLog(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    reviewedAt: reviewedAt ?? this.reviewedAt,
    grade: grade ?? this.grade,
    intervalBefore: intervalBefore ?? this.intervalBefore,
    intervalAfter: intervalAfter ?? this.intervalAfter,
  );
  ReviewLog copyWithCompanion(ReviewLogsCompanion data) {
    return ReviewLog(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
      grade: data.grade.present ? data.grade.value : this.grade,
      intervalBefore: data.intervalBefore.present
          ? data.intervalBefore.value
          : this.intervalBefore,
      intervalAfter: data.intervalAfter.present
          ? data.intervalAfter.value
          : this.intervalAfter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewLog(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('grade: $grade, ')
          ..write('intervalBefore: $intervalBefore, ')
          ..write('intervalAfter: $intervalAfter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, itemId, reviewedAt, grade, intervalBefore, intervalAfter);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewLog &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.reviewedAt == this.reviewedAt &&
          other.grade == this.grade &&
          other.intervalBefore == this.intervalBefore &&
          other.intervalAfter == this.intervalAfter);
}

class ReviewLogsCompanion extends UpdateCompanion<ReviewLog> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<DateTime> reviewedAt;
  final Value<int> grade;
  final Value<int> intervalBefore;
  final Value<int> intervalAfter;
  const ReviewLogsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.grade = const Value.absent(),
    this.intervalBefore = const Value.absent(),
    this.intervalAfter = const Value.absent(),
  });
  ReviewLogsCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required DateTime reviewedAt,
    required int grade,
    required int intervalBefore,
    required int intervalAfter,
  }) : itemId = Value(itemId),
       reviewedAt = Value(reviewedAt),
       grade = Value(grade),
       intervalBefore = Value(intervalBefore),
       intervalAfter = Value(intervalAfter);
  static Insertable<ReviewLog> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<DateTime>? reviewedAt,
    Expression<int>? grade,
    Expression<int>? intervalBefore,
    Expression<int>? intervalAfter,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (grade != null) 'grade': grade,
      if (intervalBefore != null) 'interval_before': intervalBefore,
      if (intervalAfter != null) 'interval_after': intervalAfter,
    });
  }

  ReviewLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<DateTime>? reviewedAt,
    Value<int>? grade,
    Value<int>? intervalBefore,
    Value<int>? intervalAfter,
  }) {
    return ReviewLogsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      grade: grade ?? this.grade,
      intervalBefore: intervalBefore ?? this.intervalBefore,
      intervalAfter: intervalAfter ?? this.intervalAfter,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<DateTime>(reviewedAt.value);
    }
    if (grade.present) {
      map['grade'] = Variable<int>(grade.value);
    }
    if (intervalBefore.present) {
      map['interval_before'] = Variable<int>(intervalBefore.value);
    }
    if (intervalAfter.present) {
      map['interval_after'] = Variable<int>(intervalAfter.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewLogsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('grade: $grade, ')
          ..write('intervalBefore: $intervalBefore, ')
          ..write('intervalAfter: $intervalAfter')
          ..write(')'))
        .toString();
  }
}

class $DailySessionsTable extends DailySessions
    with TableInfo<$DailySessionsTable, DailySession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailySessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newItemsPlannedMeta = const VerificationMeta(
    'newItemsPlanned',
  );
  @override
  late final GeneratedColumn<int> newItemsPlanned = GeneratedColumn<int>(
    'new_items_planned',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newItemsDoneMeta = const VerificationMeta(
    'newItemsDone',
  );
  @override
  late final GeneratedColumn<int> newItemsDone = GeneratedColumn<int>(
    'new_items_done',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _reviewsPlannedMeta = const VerificationMeta(
    'reviewsPlanned',
  );
  @override
  late final GeneratedColumn<int> reviewsPlanned = GeneratedColumn<int>(
    'reviews_planned',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewsDoneMeta = const VerificationMeta(
    'reviewsDone',
  );
  @override
  late final GeneratedColumn<int> reviewsDone = GeneratedColumn<int>(
    'reviews_done',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    day,
    newItemsPlanned,
    newItemsDone,
    reviewsPlanned,
    reviewsDone,
    completed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailySession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('new_items_planned')) {
      context.handle(
        _newItemsPlannedMeta,
        newItemsPlanned.isAcceptableOrUnknown(
          data['new_items_planned']!,
          _newItemsPlannedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_newItemsPlannedMeta);
    }
    if (data.containsKey('new_items_done')) {
      context.handle(
        _newItemsDoneMeta,
        newItemsDone.isAcceptableOrUnknown(
          data['new_items_done']!,
          _newItemsDoneMeta,
        ),
      );
    }
    if (data.containsKey('reviews_planned')) {
      context.handle(
        _reviewsPlannedMeta,
        reviewsPlanned.isAcceptableOrUnknown(
          data['reviews_planned']!,
          _reviewsPlannedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reviewsPlannedMeta);
    }
    if (data.containsKey('reviews_done')) {
      context.handle(
        _reviewsDoneMeta,
        reviewsDone.isAcceptableOrUnknown(
          data['reviews_done']!,
          _reviewsDoneMeta,
        ),
      );
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  DailySession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailySession(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      newItemsPlanned: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}new_items_planned'],
      )!,
      newItemsDone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}new_items_done'],
      )!,
      reviewsPlanned: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reviews_planned'],
      )!,
      reviewsDone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reviews_done'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
    );
  }

  @override
  $DailySessionsTable createAlias(String alias) {
    return $DailySessionsTable(attachedDatabase, alias);
  }
}

class DailySession extends DataClass implements Insertable<DailySession> {
  final String day;
  final int newItemsPlanned;
  final int newItemsDone;
  final int reviewsPlanned;
  final int reviewsDone;
  final bool completed;
  const DailySession({
    required this.day,
    required this.newItemsPlanned,
    required this.newItemsDone,
    required this.reviewsPlanned,
    required this.reviewsDone,
    required this.completed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    map['new_items_planned'] = Variable<int>(newItemsPlanned);
    map['new_items_done'] = Variable<int>(newItemsDone);
    map['reviews_planned'] = Variable<int>(reviewsPlanned);
    map['reviews_done'] = Variable<int>(reviewsDone);
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  DailySessionsCompanion toCompanion(bool nullToAbsent) {
    return DailySessionsCompanion(
      day: Value(day),
      newItemsPlanned: Value(newItemsPlanned),
      newItemsDone: Value(newItemsDone),
      reviewsPlanned: Value(reviewsPlanned),
      reviewsDone: Value(reviewsDone),
      completed: Value(completed),
    );
  }

  factory DailySession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailySession(
      day: serializer.fromJson<String>(json['day']),
      newItemsPlanned: serializer.fromJson<int>(json['newItemsPlanned']),
      newItemsDone: serializer.fromJson<int>(json['newItemsDone']),
      reviewsPlanned: serializer.fromJson<int>(json['reviewsPlanned']),
      reviewsDone: serializer.fromJson<int>(json['reviewsDone']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'newItemsPlanned': serializer.toJson<int>(newItemsPlanned),
      'newItemsDone': serializer.toJson<int>(newItemsDone),
      'reviewsPlanned': serializer.toJson<int>(reviewsPlanned),
      'reviewsDone': serializer.toJson<int>(reviewsDone),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  DailySession copyWith({
    String? day,
    int? newItemsPlanned,
    int? newItemsDone,
    int? reviewsPlanned,
    int? reviewsDone,
    bool? completed,
  }) => DailySession(
    day: day ?? this.day,
    newItemsPlanned: newItemsPlanned ?? this.newItemsPlanned,
    newItemsDone: newItemsDone ?? this.newItemsDone,
    reviewsPlanned: reviewsPlanned ?? this.reviewsPlanned,
    reviewsDone: reviewsDone ?? this.reviewsDone,
    completed: completed ?? this.completed,
  );
  DailySession copyWithCompanion(DailySessionsCompanion data) {
    return DailySession(
      day: data.day.present ? data.day.value : this.day,
      newItemsPlanned: data.newItemsPlanned.present
          ? data.newItemsPlanned.value
          : this.newItemsPlanned,
      newItemsDone: data.newItemsDone.present
          ? data.newItemsDone.value
          : this.newItemsDone,
      reviewsPlanned: data.reviewsPlanned.present
          ? data.reviewsPlanned.value
          : this.reviewsPlanned,
      reviewsDone: data.reviewsDone.present
          ? data.reviewsDone.value
          : this.reviewsDone,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailySession(')
          ..write('day: $day, ')
          ..write('newItemsPlanned: $newItemsPlanned, ')
          ..write('newItemsDone: $newItemsDone, ')
          ..write('reviewsPlanned: $reviewsPlanned, ')
          ..write('reviewsDone: $reviewsDone, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    day,
    newItemsPlanned,
    newItemsDone,
    reviewsPlanned,
    reviewsDone,
    completed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailySession &&
          other.day == this.day &&
          other.newItemsPlanned == this.newItemsPlanned &&
          other.newItemsDone == this.newItemsDone &&
          other.reviewsPlanned == this.reviewsPlanned &&
          other.reviewsDone == this.reviewsDone &&
          other.completed == this.completed);
}

class DailySessionsCompanion extends UpdateCompanion<DailySession> {
  final Value<String> day;
  final Value<int> newItemsPlanned;
  final Value<int> newItemsDone;
  final Value<int> reviewsPlanned;
  final Value<int> reviewsDone;
  final Value<bool> completed;
  final Value<int> rowid;
  const DailySessionsCompanion({
    this.day = const Value.absent(),
    this.newItemsPlanned = const Value.absent(),
    this.newItemsDone = const Value.absent(),
    this.reviewsPlanned = const Value.absent(),
    this.reviewsDone = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailySessionsCompanion.insert({
    required String day,
    required int newItemsPlanned,
    this.newItemsDone = const Value.absent(),
    required int reviewsPlanned,
    this.reviewsDone = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day),
       newItemsPlanned = Value(newItemsPlanned),
       reviewsPlanned = Value(reviewsPlanned);
  static Insertable<DailySession> custom({
    Expression<String>? day,
    Expression<int>? newItemsPlanned,
    Expression<int>? newItemsDone,
    Expression<int>? reviewsPlanned,
    Expression<int>? reviewsDone,
    Expression<bool>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (newItemsPlanned != null) 'new_items_planned': newItemsPlanned,
      if (newItemsDone != null) 'new_items_done': newItemsDone,
      if (reviewsPlanned != null) 'reviews_planned': reviewsPlanned,
      if (reviewsDone != null) 'reviews_done': reviewsDone,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailySessionsCompanion copyWith({
    Value<String>? day,
    Value<int>? newItemsPlanned,
    Value<int>? newItemsDone,
    Value<int>? reviewsPlanned,
    Value<int>? reviewsDone,
    Value<bool>? completed,
    Value<int>? rowid,
  }) {
    return DailySessionsCompanion(
      day: day ?? this.day,
      newItemsPlanned: newItemsPlanned ?? this.newItemsPlanned,
      newItemsDone: newItemsDone ?? this.newItemsDone,
      reviewsPlanned: reviewsPlanned ?? this.reviewsPlanned,
      reviewsDone: reviewsDone ?? this.reviewsDone,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (newItemsPlanned.present) {
      map['new_items_planned'] = Variable<int>(newItemsPlanned.value);
    }
    if (newItemsDone.present) {
      map['new_items_done'] = Variable<int>(newItemsDone.value);
    }
    if (reviewsPlanned.present) {
      map['reviews_planned'] = Variable<int>(reviewsPlanned.value);
    }
    if (reviewsDone.present) {
      map['reviews_done'] = Variable<int>(reviewsDone.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailySessionsCompanion(')
          ..write('day: $day, ')
          ..write('newItemsPlanned: $newItemsPlanned, ')
          ..write('newItemsDone: $newItemsDone, ')
          ..write('reviewsPlanned: $reviewsPlanned, ')
          ..write('reviewsDone: $reviewsDone, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AchievementsTable extends Achievements
    with TableInfo<$AchievementsTable, Achievement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AchievementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _achievementIdMeta = const VerificationMeta(
    'achievementId',
  );
  @override
  late final GeneratedColumn<String> achievementId = GeneratedColumn<String>(
    'achievement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
    'unlocked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [achievementId, unlockedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'achievements';
  @override
  VerificationContext validateIntegrity(
    Insertable<Achievement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('achievement_id')) {
      context.handle(
        _achievementIdMeta,
        achievementId.isAcceptableOrUnknown(
          data['achievement_id']!,
          _achievementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_achievementIdMeta);
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_unlockedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {achievementId};
  @override
  Achievement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Achievement(
      achievementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achievement_id'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}unlocked_at'],
      )!,
    );
  }

  @override
  $AchievementsTable createAlias(String alias) {
    return $AchievementsTable(attachedDatabase, alias);
  }
}

class Achievement extends DataClass implements Insertable<Achievement> {
  final String achievementId;
  final DateTime unlockedAt;
  const Achievement({required this.achievementId, required this.unlockedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['achievement_id'] = Variable<String>(achievementId);
    map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    return map;
  }

  AchievementsCompanion toCompanion(bool nullToAbsent) {
    return AchievementsCompanion(
      achievementId: Value(achievementId),
      unlockedAt: Value(unlockedAt),
    );
  }

  factory Achievement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Achievement(
      achievementId: serializer.fromJson<String>(json['achievementId']),
      unlockedAt: serializer.fromJson<DateTime>(json['unlockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'achievementId': serializer.toJson<String>(achievementId),
      'unlockedAt': serializer.toJson<DateTime>(unlockedAt),
    };
  }

  Achievement copyWith({String? achievementId, DateTime? unlockedAt}) =>
      Achievement(
        achievementId: achievementId ?? this.achievementId,
        unlockedAt: unlockedAt ?? this.unlockedAt,
      );
  Achievement copyWithCompanion(AchievementsCompanion data) {
    return Achievement(
      achievementId: data.achievementId.present
          ? data.achievementId.value
          : this.achievementId,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Achievement(')
          ..write('achievementId: $achievementId, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(achievementId, unlockedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Achievement &&
          other.achievementId == this.achievementId &&
          other.unlockedAt == this.unlockedAt);
}

class AchievementsCompanion extends UpdateCompanion<Achievement> {
  final Value<String> achievementId;
  final Value<DateTime> unlockedAt;
  final Value<int> rowid;
  const AchievementsCompanion({
    this.achievementId = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AchievementsCompanion.insert({
    required String achievementId,
    required DateTime unlockedAt,
    this.rowid = const Value.absent(),
  }) : achievementId = Value(achievementId),
       unlockedAt = Value(unlockedAt);
  static Insertable<Achievement> custom({
    Expression<String>? achievementId,
    Expression<DateTime>? unlockedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (achievementId != null) 'achievement_id': achievementId,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AchievementsCompanion copyWith({
    Value<String>? achievementId,
    Value<DateTime>? unlockedAt,
    Value<int>? rowid,
  }) {
    return AchievementsCompanion(
      achievementId: achievementId ?? this.achievementId,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (achievementId.present) {
      map['achievement_id'] = Variable<String>(achievementId.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AchievementsCompanion(')
          ..write('achievementId: $achievementId, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StreakStateTable extends StreakState
    with TableInfo<$StreakStateTable, StreakStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreakStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentStreakMeta = const VerificationMeta(
    'currentStreak',
  );
  @override
  late final GeneratedColumn<int> currentStreak = GeneratedColumn<int>(
    'current_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _longestStreakMeta = const VerificationMeta(
    'longestStreak',
  );
  @override
  late final GeneratedColumn<int> longestStreak = GeneratedColumn<int>(
    'longest_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _freezeTokensMeta = const VerificationMeta(
    'freezeTokens',
  );
  @override
  late final GeneratedColumn<int> freezeTokens = GeneratedColumn<int>(
    'freeze_tokens',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastCompletedDayMeta = const VerificationMeta(
    'lastCompletedDay',
  );
  @override
  late final GeneratedColumn<DateTime> lastCompletedDay =
      GeneratedColumn<DateTime>(
        'last_completed_day',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    currentStreak,
    longestStreak,
    freezeTokens,
    lastCompletedDay,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'streak_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<StreakStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('current_streak')) {
      context.handle(
        _currentStreakMeta,
        currentStreak.isAcceptableOrUnknown(
          data['current_streak']!,
          _currentStreakMeta,
        ),
      );
    }
    if (data.containsKey('longest_streak')) {
      context.handle(
        _longestStreakMeta,
        longestStreak.isAcceptableOrUnknown(
          data['longest_streak']!,
          _longestStreakMeta,
        ),
      );
    }
    if (data.containsKey('freeze_tokens')) {
      context.handle(
        _freezeTokensMeta,
        freezeTokens.isAcceptableOrUnknown(
          data['freeze_tokens']!,
          _freezeTokensMeta,
        ),
      );
    }
    if (data.containsKey('last_completed_day')) {
      context.handle(
        _lastCompletedDayMeta,
        lastCompletedDay.isAcceptableOrUnknown(
          data['last_completed_day']!,
          _lastCompletedDayMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StreakStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StreakStateData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      currentStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_streak'],
      )!,
      longestStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}longest_streak'],
      )!,
      freezeTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}freeze_tokens'],
      )!,
      lastCompletedDay: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_completed_day'],
      ),
    );
  }

  @override
  $StreakStateTable createAlias(String alias) {
    return $StreakStateTable(attachedDatabase, alias);
  }
}

class StreakStateData extends DataClass implements Insertable<StreakStateData> {
  final int id;
  final int currentStreak;
  final int longestStreak;
  final int freezeTokens;
  final DateTime? lastCompletedDay;
  const StreakStateData({
    required this.id,
    required this.currentStreak,
    required this.longestStreak,
    required this.freezeTokens,
    this.lastCompletedDay,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['current_streak'] = Variable<int>(currentStreak);
    map['longest_streak'] = Variable<int>(longestStreak);
    map['freeze_tokens'] = Variable<int>(freezeTokens);
    if (!nullToAbsent || lastCompletedDay != null) {
      map['last_completed_day'] = Variable<DateTime>(lastCompletedDay);
    }
    return map;
  }

  StreakStateCompanion toCompanion(bool nullToAbsent) {
    return StreakStateCompanion(
      id: Value(id),
      currentStreak: Value(currentStreak),
      longestStreak: Value(longestStreak),
      freezeTokens: Value(freezeTokens),
      lastCompletedDay: lastCompletedDay == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCompletedDay),
    );
  }

  factory StreakStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StreakStateData(
      id: serializer.fromJson<int>(json['id']),
      currentStreak: serializer.fromJson<int>(json['currentStreak']),
      longestStreak: serializer.fromJson<int>(json['longestStreak']),
      freezeTokens: serializer.fromJson<int>(json['freezeTokens']),
      lastCompletedDay: serializer.fromJson<DateTime?>(
        json['lastCompletedDay'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'currentStreak': serializer.toJson<int>(currentStreak),
      'longestStreak': serializer.toJson<int>(longestStreak),
      'freezeTokens': serializer.toJson<int>(freezeTokens),
      'lastCompletedDay': serializer.toJson<DateTime?>(lastCompletedDay),
    };
  }

  StreakStateData copyWith({
    int? id,
    int? currentStreak,
    int? longestStreak,
    int? freezeTokens,
    Value<DateTime?> lastCompletedDay = const Value.absent(),
  }) => StreakStateData(
    id: id ?? this.id,
    currentStreak: currentStreak ?? this.currentStreak,
    longestStreak: longestStreak ?? this.longestStreak,
    freezeTokens: freezeTokens ?? this.freezeTokens,
    lastCompletedDay: lastCompletedDay.present
        ? lastCompletedDay.value
        : this.lastCompletedDay,
  );
  StreakStateData copyWithCompanion(StreakStateCompanion data) {
    return StreakStateData(
      id: data.id.present ? data.id.value : this.id,
      currentStreak: data.currentStreak.present
          ? data.currentStreak.value
          : this.currentStreak,
      longestStreak: data.longestStreak.present
          ? data.longestStreak.value
          : this.longestStreak,
      freezeTokens: data.freezeTokens.present
          ? data.freezeTokens.value
          : this.freezeTokens,
      lastCompletedDay: data.lastCompletedDay.present
          ? data.lastCompletedDay.value
          : this.lastCompletedDay,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StreakStateData(')
          ..write('id: $id, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('longestStreak: $longestStreak, ')
          ..write('freezeTokens: $freezeTokens, ')
          ..write('lastCompletedDay: $lastCompletedDay')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    currentStreak,
    longestStreak,
    freezeTokens,
    lastCompletedDay,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StreakStateData &&
          other.id == this.id &&
          other.currentStreak == this.currentStreak &&
          other.longestStreak == this.longestStreak &&
          other.freezeTokens == this.freezeTokens &&
          other.lastCompletedDay == this.lastCompletedDay);
}

class StreakStateCompanion extends UpdateCompanion<StreakStateData> {
  final Value<int> id;
  final Value<int> currentStreak;
  final Value<int> longestStreak;
  final Value<int> freezeTokens;
  final Value<DateTime?> lastCompletedDay;
  const StreakStateCompanion({
    this.id = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.longestStreak = const Value.absent(),
    this.freezeTokens = const Value.absent(),
    this.lastCompletedDay = const Value.absent(),
  });
  StreakStateCompanion.insert({
    this.id = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.longestStreak = const Value.absent(),
    this.freezeTokens = const Value.absent(),
    this.lastCompletedDay = const Value.absent(),
  });
  static Insertable<StreakStateData> custom({
    Expression<int>? id,
    Expression<int>? currentStreak,
    Expression<int>? longestStreak,
    Expression<int>? freezeTokens,
    Expression<DateTime>? lastCompletedDay,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (currentStreak != null) 'current_streak': currentStreak,
      if (longestStreak != null) 'longest_streak': longestStreak,
      if (freezeTokens != null) 'freeze_tokens': freezeTokens,
      if (lastCompletedDay != null) 'last_completed_day': lastCompletedDay,
    });
  }

  StreakStateCompanion copyWith({
    Value<int>? id,
    Value<int>? currentStreak,
    Value<int>? longestStreak,
    Value<int>? freezeTokens,
    Value<DateTime?>? lastCompletedDay,
  }) {
    return StreakStateCompanion(
      id: id ?? this.id,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      freezeTokens: freezeTokens ?? this.freezeTokens,
      lastCompletedDay: lastCompletedDay ?? this.lastCompletedDay,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (currentStreak.present) {
      map['current_streak'] = Variable<int>(currentStreak.value);
    }
    if (longestStreak.present) {
      map['longest_streak'] = Variable<int>(longestStreak.value);
    }
    if (freezeTokens.present) {
      map['freeze_tokens'] = Variable<int>(freezeTokens.value);
    }
    if (lastCompletedDay.present) {
      map['last_completed_day'] = Variable<DateTime>(lastCompletedDay.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreakStateCompanion(')
          ..write('id: $id, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('longestStreak: $longestStreak, ')
          ..write('freezeTokens: $freezeTokens, ')
          ..write('lastCompletedDay: $lastCompletedDay')
          ..write(')'))
        .toString();
  }
}

class $DuaSelectionsTable extends DuaSelections
    with TableInfo<$DuaSelectionsTable, DuaSelection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DuaSelectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _duaIdMeta = const VerificationMeta('duaId');
  @override
  late final GeneratedColumn<String> duaId = GeneratedColumn<String>(
    'dua_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [duaId, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dua_selections';
  @override
  VerificationContext validateIntegrity(
    Insertable<DuaSelection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dua_id')) {
      context.handle(
        _duaIdMeta,
        duaId.isAcceptableOrUnknown(data['dua_id']!, _duaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_duaIdMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {duaId};
  @override
  DuaSelection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DuaSelection(
      duaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dua_id'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $DuaSelectionsTable createAlias(String alias) {
    return $DuaSelectionsTable(attachedDatabase, alias);
  }
}

class DuaSelection extends DataClass implements Insertable<DuaSelection> {
  final String duaId;
  final DateTime addedAt;
  const DuaSelection({required this.duaId, required this.addedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dua_id'] = Variable<String>(duaId);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  DuaSelectionsCompanion toCompanion(bool nullToAbsent) {
    return DuaSelectionsCompanion(duaId: Value(duaId), addedAt: Value(addedAt));
  }

  factory DuaSelection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DuaSelection(
      duaId: serializer.fromJson<String>(json['duaId']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'duaId': serializer.toJson<String>(duaId),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  DuaSelection copyWith({String? duaId, DateTime? addedAt}) => DuaSelection(
    duaId: duaId ?? this.duaId,
    addedAt: addedAt ?? this.addedAt,
  );
  DuaSelection copyWithCompanion(DuaSelectionsCompanion data) {
    return DuaSelection(
      duaId: data.duaId.present ? data.duaId.value : this.duaId,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DuaSelection(')
          ..write('duaId: $duaId, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(duaId, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DuaSelection &&
          other.duaId == this.duaId &&
          other.addedAt == this.addedAt);
}

class DuaSelectionsCompanion extends UpdateCompanion<DuaSelection> {
  final Value<String> duaId;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const DuaSelectionsCompanion({
    this.duaId = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DuaSelectionsCompanion.insert({
    required String duaId,
    required DateTime addedAt,
    this.rowid = const Value.absent(),
  }) : duaId = Value(duaId),
       addedAt = Value(addedAt);
  static Insertable<DuaSelection> custom({
    Expression<String>? duaId,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (duaId != null) 'dua_id': duaId,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DuaSelectionsCompanion copyWith({
    Value<String>? duaId,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return DuaSelectionsCompanion(
      duaId: duaId ?? this.duaId,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (duaId.present) {
      map['dua_id'] = Variable<String>(duaId.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DuaSelectionsCompanion(')
          ..write('duaId: $duaId, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DownloadStateTable extends DownloadState
    with TableInfo<$DownloadStateTable, DownloadStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DownloadStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _surahNumberMeta = const VerificationMeta(
    'surahNumber',
  );
  @override
  late final GeneratedColumn<int> surahNumber = GeneratedColumn<int>(
    'surah_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('notDownloaded'),
  );
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<String> quality = GeneratedColumn<String>(
    'quality',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reciterMeta = const VerificationMeta(
    'reciter',
  );
  @override
  late final GeneratedColumn<String> reciter = GeneratedColumn<String>(
    'reciter',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _progressMeta = const VerificationMeta(
    'progress',
  );
  @override
  late final GeneratedColumn<double> progress = GeneratedColumn<double>(
    'progress',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    surahNumber,
    status,
    quality,
    reciter,
    progress,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'download_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<DownloadStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('surah_number')) {
      context.handle(
        _surahNumberMeta,
        surahNumber.isAcceptableOrUnknown(
          data['surah_number']!,
          _surahNumberMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    }
    if (data.containsKey('reciter')) {
      context.handle(
        _reciterMeta,
        reciter.isAcceptableOrUnknown(data['reciter']!, _reciterMeta),
      );
    }
    if (data.containsKey('progress')) {
      context.handle(
        _progressMeta,
        progress.isAcceptableOrUnknown(data['progress']!, _progressMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {surahNumber};
  @override
  DownloadStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DownloadStateData(
      surahNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah_number'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quality'],
      ),
      reciter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reciter'],
      ),
      progress: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}progress'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $DownloadStateTable createAlias(String alias) {
    return $DownloadStateTable(attachedDatabase, alias);
  }
}

class DownloadStateData extends DataClass
    implements Insertable<DownloadStateData> {
  final int surahNumber;
  final String status;
  final String? quality;
  final String? reciter;
  final double progress;
  final DateTime? updatedAt;
  const DownloadStateData({
    required this.surahNumber,
    required this.status,
    this.quality,
    this.reciter,
    required this.progress,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['surah_number'] = Variable<int>(surahNumber);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || quality != null) {
      map['quality'] = Variable<String>(quality);
    }
    if (!nullToAbsent || reciter != null) {
      map['reciter'] = Variable<String>(reciter);
    }
    map['progress'] = Variable<double>(progress);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  DownloadStateCompanion toCompanion(bool nullToAbsent) {
    return DownloadStateCompanion(
      surahNumber: Value(surahNumber),
      status: Value(status),
      quality: quality == null && nullToAbsent
          ? const Value.absent()
          : Value(quality),
      reciter: reciter == null && nullToAbsent
          ? const Value.absent()
          : Value(reciter),
      progress: Value(progress),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory DownloadStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DownloadStateData(
      surahNumber: serializer.fromJson<int>(json['surahNumber']),
      status: serializer.fromJson<String>(json['status']),
      quality: serializer.fromJson<String?>(json['quality']),
      reciter: serializer.fromJson<String?>(json['reciter']),
      progress: serializer.fromJson<double>(json['progress']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'surahNumber': serializer.toJson<int>(surahNumber),
      'status': serializer.toJson<String>(status),
      'quality': serializer.toJson<String?>(quality),
      'reciter': serializer.toJson<String?>(reciter),
      'progress': serializer.toJson<double>(progress),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  DownloadStateData copyWith({
    int? surahNumber,
    String? status,
    Value<String?> quality = const Value.absent(),
    Value<String?> reciter = const Value.absent(),
    double? progress,
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => DownloadStateData(
    surahNumber: surahNumber ?? this.surahNumber,
    status: status ?? this.status,
    quality: quality.present ? quality.value : this.quality,
    reciter: reciter.present ? reciter.value : this.reciter,
    progress: progress ?? this.progress,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  DownloadStateData copyWithCompanion(DownloadStateCompanion data) {
    return DownloadStateData(
      surahNumber: data.surahNumber.present
          ? data.surahNumber.value
          : this.surahNumber,
      status: data.status.present ? data.status.value : this.status,
      quality: data.quality.present ? data.quality.value : this.quality,
      reciter: data.reciter.present ? data.reciter.value : this.reciter,
      progress: data.progress.present ? data.progress.value : this.progress,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DownloadStateData(')
          ..write('surahNumber: $surahNumber, ')
          ..write('status: $status, ')
          ..write('quality: $quality, ')
          ..write('reciter: $reciter, ')
          ..write('progress: $progress, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(surahNumber, status, quality, reciter, progress, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DownloadStateData &&
          other.surahNumber == this.surahNumber &&
          other.status == this.status &&
          other.quality == this.quality &&
          other.reciter == this.reciter &&
          other.progress == this.progress &&
          other.updatedAt == this.updatedAt);
}

class DownloadStateCompanion extends UpdateCompanion<DownloadStateData> {
  final Value<int> surahNumber;
  final Value<String> status;
  final Value<String?> quality;
  final Value<String?> reciter;
  final Value<double> progress;
  final Value<DateTime?> updatedAt;
  const DownloadStateCompanion({
    this.surahNumber = const Value.absent(),
    this.status = const Value.absent(),
    this.quality = const Value.absent(),
    this.reciter = const Value.absent(),
    this.progress = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DownloadStateCompanion.insert({
    this.surahNumber = const Value.absent(),
    this.status = const Value.absent(),
    this.quality = const Value.absent(),
    this.reciter = const Value.absent(),
    this.progress = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<DownloadStateData> custom({
    Expression<int>? surahNumber,
    Expression<String>? status,
    Expression<String>? quality,
    Expression<String>? reciter,
    Expression<double>? progress,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (surahNumber != null) 'surah_number': surahNumber,
      if (status != null) 'status': status,
      if (quality != null) 'quality': quality,
      if (reciter != null) 'reciter': reciter,
      if (progress != null) 'progress': progress,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DownloadStateCompanion copyWith({
    Value<int>? surahNumber,
    Value<String>? status,
    Value<String?>? quality,
    Value<String?>? reciter,
    Value<double>? progress,
    Value<DateTime?>? updatedAt,
  }) {
    return DownloadStateCompanion(
      surahNumber: surahNumber ?? this.surahNumber,
      status: status ?? this.status,
      quality: quality ?? this.quality,
      reciter: reciter ?? this.reciter,
      progress: progress ?? this.progress,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (surahNumber.present) {
      map['surah_number'] = Variable<int>(surahNumber.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (quality.present) {
      map['quality'] = Variable<String>(quality.value);
    }
    if (reciter.present) {
      map['reciter'] = Variable<String>(reciter.value);
    }
    if (progress.present) {
      map['progress'] = Variable<double>(progress.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DownloadStateCompanion(')
          ..write('surahNumber: $surahNumber, ')
          ..write('status: $status, ')
          ..write('quality: $quality, ')
          ..write('reciter: $reciter, ')
          ..write('progress: $progress, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ContentPacksTable extends ContentPacks
    with TableInfo<$ContentPacksTable, ContentPack> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentPacksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageOrCollectionMeta =
      const VerificationMeta('languageOrCollection');
  @override
  late final GeneratedColumn<String> languageOrCollection =
      GeneratedColumn<String>(
        'language_or_collection',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _editionOrCollectionMeta =
      const VerificationMeta('editionOrCollection');
  @override
  late final GeneratedColumn<String> editionOrCollection =
      GeneratedColumn<String>(
        'edition_or_collection',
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
    defaultValue: const Constant('notDownloaded'),
  );
  static const VerificationMeta _progressMeta = const VerificationMeta(
    'progress',
  );
  @override
  late final GeneratedColumn<double> progress = GeneratedColumn<double>(
    'progress',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _installedAtMeta = const VerificationMeta(
    'installedAt',
  );
  @override
  late final GeneratedColumn<DateTime> installedAt = GeneratedColumn<DateTime>(
    'installed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    languageOrCollection,
    editionOrCollection,
    status,
    progress,
    sha256,
    installedAt,
    data,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_packs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentPack> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('language_or_collection')) {
      context.handle(
        _languageOrCollectionMeta,
        languageOrCollection.isAcceptableOrUnknown(
          data['language_or_collection']!,
          _languageOrCollectionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_languageOrCollectionMeta);
    }
    if (data.containsKey('edition_or_collection')) {
      context.handle(
        _editionOrCollectionMeta,
        editionOrCollection.isAcceptableOrUnknown(
          data['edition_or_collection']!,
          _editionOrCollectionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_editionOrCollectionMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('progress')) {
      context.handle(
        _progressMeta,
        progress.isAcceptableOrUnknown(data['progress']!, _progressMeta),
      );
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    }
    if (data.containsKey('installed_at')) {
      context.handle(
        _installedAtMeta,
        installedAt.isAcceptableOrUnknown(
          data['installed_at']!,
          _installedAtMeta,
        ),
      );
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {type, editionOrCollection},
  ];
  @override
  ContentPack map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentPack(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      languageOrCollection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_or_collection'],
      )!,
      editionOrCollection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}edition_or_collection'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      progress: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}progress'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      ),
      installedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}installed_at'],
      ),
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      ),
    );
  }

  @override
  $ContentPacksTable createAlias(String alias) {
    return $ContentPacksTable(attachedDatabase, alias);
  }
}

class ContentPack extends DataClass implements Insertable<ContentPack> {
  final int id;
  final String type;
  final String languageOrCollection;
  final String editionOrCollection;
  final String status;
  final double progress;
  final String? sha256;
  final DateTime? installedAt;
  final String? data;
  const ContentPack({
    required this.id,
    required this.type,
    required this.languageOrCollection,
    required this.editionOrCollection,
    required this.status,
    required this.progress,
    this.sha256,
    this.installedAt,
    this.data,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    map['language_or_collection'] = Variable<String>(languageOrCollection);
    map['edition_or_collection'] = Variable<String>(editionOrCollection);
    map['status'] = Variable<String>(status);
    map['progress'] = Variable<double>(progress);
    if (!nullToAbsent || sha256 != null) {
      map['sha256'] = Variable<String>(sha256);
    }
    if (!nullToAbsent || installedAt != null) {
      map['installed_at'] = Variable<DateTime>(installedAt);
    }
    if (!nullToAbsent || data != null) {
      map['data'] = Variable<String>(data);
    }
    return map;
  }

  ContentPacksCompanion toCompanion(bool nullToAbsent) {
    return ContentPacksCompanion(
      id: Value(id),
      type: Value(type),
      languageOrCollection: Value(languageOrCollection),
      editionOrCollection: Value(editionOrCollection),
      status: Value(status),
      progress: Value(progress),
      sha256: sha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(sha256),
      installedAt: installedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(installedAt),
      data: data == null && nullToAbsent ? const Value.absent() : Value(data),
    );
  }

  factory ContentPack.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentPack(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      languageOrCollection: serializer.fromJson<String>(
        json['languageOrCollection'],
      ),
      editionOrCollection: serializer.fromJson<String>(
        json['editionOrCollection'],
      ),
      status: serializer.fromJson<String>(json['status']),
      progress: serializer.fromJson<double>(json['progress']),
      sha256: serializer.fromJson<String?>(json['sha256']),
      installedAt: serializer.fromJson<DateTime?>(json['installedAt']),
      data: serializer.fromJson<String?>(json['data']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'languageOrCollection': serializer.toJson<String>(languageOrCollection),
      'editionOrCollection': serializer.toJson<String>(editionOrCollection),
      'status': serializer.toJson<String>(status),
      'progress': serializer.toJson<double>(progress),
      'sha256': serializer.toJson<String?>(sha256),
      'installedAt': serializer.toJson<DateTime?>(installedAt),
      'data': serializer.toJson<String?>(data),
    };
  }

  ContentPack copyWith({
    int? id,
    String? type,
    String? languageOrCollection,
    String? editionOrCollection,
    String? status,
    double? progress,
    Value<String?> sha256 = const Value.absent(),
    Value<DateTime?> installedAt = const Value.absent(),
    Value<String?> data = const Value.absent(),
  }) => ContentPack(
    id: id ?? this.id,
    type: type ?? this.type,
    languageOrCollection: languageOrCollection ?? this.languageOrCollection,
    editionOrCollection: editionOrCollection ?? this.editionOrCollection,
    status: status ?? this.status,
    progress: progress ?? this.progress,
    sha256: sha256.present ? sha256.value : this.sha256,
    installedAt: installedAt.present ? installedAt.value : this.installedAt,
    data: data.present ? data.value : this.data,
  );
  ContentPack copyWithCompanion(ContentPacksCompanion data) {
    return ContentPack(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      languageOrCollection: data.languageOrCollection.present
          ? data.languageOrCollection.value
          : this.languageOrCollection,
      editionOrCollection: data.editionOrCollection.present
          ? data.editionOrCollection.value
          : this.editionOrCollection,
      status: data.status.present ? data.status.value : this.status,
      progress: data.progress.present ? data.progress.value : this.progress,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      installedAt: data.installedAt.present
          ? data.installedAt.value
          : this.installedAt,
      data: data.data.present ? data.data.value : this.data,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentPack(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('languageOrCollection: $languageOrCollection, ')
          ..write('editionOrCollection: $editionOrCollection, ')
          ..write('status: $status, ')
          ..write('progress: $progress, ')
          ..write('sha256: $sha256, ')
          ..write('installedAt: $installedAt, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    languageOrCollection,
    editionOrCollection,
    status,
    progress,
    sha256,
    installedAt,
    data,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentPack &&
          other.id == this.id &&
          other.type == this.type &&
          other.languageOrCollection == this.languageOrCollection &&
          other.editionOrCollection == this.editionOrCollection &&
          other.status == this.status &&
          other.progress == this.progress &&
          other.sha256 == this.sha256 &&
          other.installedAt == this.installedAt &&
          other.data == this.data);
}

class ContentPacksCompanion extends UpdateCompanion<ContentPack> {
  final Value<int> id;
  final Value<String> type;
  final Value<String> languageOrCollection;
  final Value<String> editionOrCollection;
  final Value<String> status;
  final Value<double> progress;
  final Value<String?> sha256;
  final Value<DateTime?> installedAt;
  final Value<String?> data;
  const ContentPacksCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.languageOrCollection = const Value.absent(),
    this.editionOrCollection = const Value.absent(),
    this.status = const Value.absent(),
    this.progress = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.installedAt = const Value.absent(),
    this.data = const Value.absent(),
  });
  ContentPacksCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    required String languageOrCollection,
    required String editionOrCollection,
    this.status = const Value.absent(),
    this.progress = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.installedAt = const Value.absent(),
    this.data = const Value.absent(),
  }) : type = Value(type),
       languageOrCollection = Value(languageOrCollection),
       editionOrCollection = Value(editionOrCollection);
  static Insertable<ContentPack> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? languageOrCollection,
    Expression<String>? editionOrCollection,
    Expression<String>? status,
    Expression<double>? progress,
    Expression<String>? sha256,
    Expression<DateTime>? installedAt,
    Expression<String>? data,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (languageOrCollection != null)
        'language_or_collection': languageOrCollection,
      if (editionOrCollection != null)
        'edition_or_collection': editionOrCollection,
      if (status != null) 'status': status,
      if (progress != null) 'progress': progress,
      if (sha256 != null) 'sha256': sha256,
      if (installedAt != null) 'installed_at': installedAt,
      if (data != null) 'data': data,
    });
  }

  ContentPacksCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<String>? languageOrCollection,
    Value<String>? editionOrCollection,
    Value<String>? status,
    Value<double>? progress,
    Value<String?>? sha256,
    Value<DateTime?>? installedAt,
    Value<String?>? data,
  }) {
    return ContentPacksCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      languageOrCollection: languageOrCollection ?? this.languageOrCollection,
      editionOrCollection: editionOrCollection ?? this.editionOrCollection,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      sha256: sha256 ?? this.sha256,
      installedAt: installedAt ?? this.installedAt,
      data: data ?? this.data,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (languageOrCollection.present) {
      map['language_or_collection'] = Variable<String>(
        languageOrCollection.value,
      );
    }
    if (editionOrCollection.present) {
      map['edition_or_collection'] = Variable<String>(
        editionOrCollection.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (progress.present) {
      map['progress'] = Variable<double>(progress.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (installedAt.present) {
      map['installed_at'] = Variable<DateTime>(installedAt.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentPacksCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('languageOrCollection: $languageOrCollection, ')
          ..write('editionOrCollection: $editionOrCollection, ')
          ..write('status: $status, ')
          ..write('progress: $progress, ')
          ..write('sha256: $sha256, ')
          ..write('installedAt: $installedAt, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }
}

class $BookmarksTable extends Bookmarks
    with TableInfo<$BookmarksTable, Bookmark> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BookmarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _contentTypeMeta = const VerificationMeta(
    'contentType',
  );
  @override
  late final GeneratedColumn<String> contentType = GeneratedColumn<String>(
    'content_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentKeyMeta = const VerificationMeta(
    'contentKey',
  );
  @override
  late final GeneratedColumn<String> contentKey = GeneratedColumn<String>(
    'content_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contentType,
    contentKey,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bookmark> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content_type')) {
      context.handle(
        _contentTypeMeta,
        contentType.isAcceptableOrUnknown(
          data['content_type']!,
          _contentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentTypeMeta);
    }
    if (data.containsKey('content_key')) {
      context.handle(
        _contentKeyMeta,
        contentKey.isAcceptableOrUnknown(data['content_key']!, _contentKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_contentKeyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bookmark map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bookmark(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_type'],
      )!,
      contentKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_key'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BookmarksTable createAlias(String alias) {
    return $BookmarksTable(attachedDatabase, alias);
  }
}

class Bookmark extends DataClass implements Insertable<Bookmark> {
  final int id;
  final String contentType;
  final String contentKey;
  final DateTime createdAt;
  const Bookmark({
    required this.id,
    required this.contentType,
    required this.contentKey,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content_type'] = Variable<String>(contentType);
    map['content_key'] = Variable<String>(contentKey);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BookmarksCompanion toCompanion(bool nullToAbsent) {
    return BookmarksCompanion(
      id: Value(id),
      contentType: Value(contentType),
      contentKey: Value(contentKey),
      createdAt: Value(createdAt),
    );
  }

  factory Bookmark.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bookmark(
      id: serializer.fromJson<int>(json['id']),
      contentType: serializer.fromJson<String>(json['contentType']),
      contentKey: serializer.fromJson<String>(json['contentKey']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contentType': serializer.toJson<String>(contentType),
      'contentKey': serializer.toJson<String>(contentKey),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Bookmark copyWith({
    int? id,
    String? contentType,
    String? contentKey,
    DateTime? createdAt,
  }) => Bookmark(
    id: id ?? this.id,
    contentType: contentType ?? this.contentType,
    contentKey: contentKey ?? this.contentKey,
    createdAt: createdAt ?? this.createdAt,
  );
  Bookmark copyWithCompanion(BookmarksCompanion data) {
    return Bookmark(
      id: data.id.present ? data.id.value : this.id,
      contentType: data.contentType.present
          ? data.contentType.value
          : this.contentType,
      contentKey: data.contentKey.present
          ? data.contentKey.value
          : this.contentKey,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bookmark(')
          ..write('id: $id, ')
          ..write('contentType: $contentType, ')
          ..write('contentKey: $contentKey, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, contentType, contentKey, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bookmark &&
          other.id == this.id &&
          other.contentType == this.contentType &&
          other.contentKey == this.contentKey &&
          other.createdAt == this.createdAt);
}

class BookmarksCompanion extends UpdateCompanion<Bookmark> {
  final Value<int> id;
  final Value<String> contentType;
  final Value<String> contentKey;
  final Value<DateTime> createdAt;
  const BookmarksCompanion({
    this.id = const Value.absent(),
    this.contentType = const Value.absent(),
    this.contentKey = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BookmarksCompanion.insert({
    this.id = const Value.absent(),
    required String contentType,
    required String contentKey,
    required DateTime createdAt,
  }) : contentType = Value(contentType),
       contentKey = Value(contentKey),
       createdAt = Value(createdAt);
  static Insertable<Bookmark> custom({
    Expression<int>? id,
    Expression<String>? contentType,
    Expression<String>? contentKey,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contentType != null) 'content_type': contentType,
      if (contentKey != null) 'content_key': contentKey,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BookmarksCompanion copyWith({
    Value<int>? id,
    Value<String>? contentType,
    Value<String>? contentKey,
    Value<DateTime>? createdAt,
  }) {
    return BookmarksCompanion(
      id: id ?? this.id,
      contentType: contentType ?? this.contentType,
      contentKey: contentKey ?? this.contentKey,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contentType.present) {
      map['content_type'] = Variable<String>(contentType.value);
    }
    if (contentKey.present) {
      map['content_key'] = Variable<String>(contentKey.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BookmarksCompanion(')
          ..write('id: $id, ')
          ..write('contentType: $contentType, ')
          ..write('contentKey: $contentKey, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TasbihSessionsTable extends TasbihSessions
    with TableInfo<$TasbihSessionsTable, TasbihSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasbihSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _presetLabelMeta = const VerificationMeta(
    'presetLabel',
  );
  @override
  late final GeneratedColumn<String> presetLabel = GeneratedColumn<String>(
    'preset_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetCountMeta = const VerificationMeta(
    'targetCount',
  );
  @override
  late final GeneratedColumn<int> targetCount = GeneratedColumn<int>(
    'target_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedCountMeta = const VerificationMeta(
    'completedCount',
  );
  @override
  late final GeneratedColumn<int> completedCount = GeneratedColumn<int>(
    'completed_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    presetLabel,
    targetCount,
    completedCount,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasbih_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TasbihSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('preset_label')) {
      context.handle(
        _presetLabelMeta,
        presetLabel.isAcceptableOrUnknown(
          data['preset_label']!,
          _presetLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_presetLabelMeta);
    }
    if (data.containsKey('target_count')) {
      context.handle(
        _targetCountMeta,
        targetCount.isAcceptableOrUnknown(
          data['target_count']!,
          _targetCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetCountMeta);
    }
    if (data.containsKey('completed_count')) {
      context.handle(
        _completedCountMeta,
        completedCount.isAcceptableOrUnknown(
          data['completed_count']!,
          _completedCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedCountMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TasbihSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TasbihSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      presetLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preset_label'],
      )!,
      targetCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_count'],
      )!,
      completedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_count'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $TasbihSessionsTable createAlias(String alias) {
    return $TasbihSessionsTable(attachedDatabase, alias);
  }
}

class TasbihSession extends DataClass implements Insertable<TasbihSession> {
  final int id;
  final String presetLabel;
  final int targetCount;
  final int completedCount;
  final DateTime completedAt;
  const TasbihSession({
    required this.id,
    required this.presetLabel,
    required this.targetCount,
    required this.completedCount,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['preset_label'] = Variable<String>(presetLabel);
    map['target_count'] = Variable<int>(targetCount);
    map['completed_count'] = Variable<int>(completedCount);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  TasbihSessionsCompanion toCompanion(bool nullToAbsent) {
    return TasbihSessionsCompanion(
      id: Value(id),
      presetLabel: Value(presetLabel),
      targetCount: Value(targetCount),
      completedCount: Value(completedCount),
      completedAt: Value(completedAt),
    );
  }

  factory TasbihSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TasbihSession(
      id: serializer.fromJson<int>(json['id']),
      presetLabel: serializer.fromJson<String>(json['presetLabel']),
      targetCount: serializer.fromJson<int>(json['targetCount']),
      completedCount: serializer.fromJson<int>(json['completedCount']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'presetLabel': serializer.toJson<String>(presetLabel),
      'targetCount': serializer.toJson<int>(targetCount),
      'completedCount': serializer.toJson<int>(completedCount),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  TasbihSession copyWith({
    int? id,
    String? presetLabel,
    int? targetCount,
    int? completedCount,
    DateTime? completedAt,
  }) => TasbihSession(
    id: id ?? this.id,
    presetLabel: presetLabel ?? this.presetLabel,
    targetCount: targetCount ?? this.targetCount,
    completedCount: completedCount ?? this.completedCount,
    completedAt: completedAt ?? this.completedAt,
  );
  TasbihSession copyWithCompanion(TasbihSessionsCompanion data) {
    return TasbihSession(
      id: data.id.present ? data.id.value : this.id,
      presetLabel: data.presetLabel.present
          ? data.presetLabel.value
          : this.presetLabel,
      targetCount: data.targetCount.present
          ? data.targetCount.value
          : this.targetCount,
      completedCount: data.completedCount.present
          ? data.completedCount.value
          : this.completedCount,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TasbihSession(')
          ..write('id: $id, ')
          ..write('presetLabel: $presetLabel, ')
          ..write('targetCount: $targetCount, ')
          ..write('completedCount: $completedCount, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, presetLabel, targetCount, completedCount, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TasbihSession &&
          other.id == this.id &&
          other.presetLabel == this.presetLabel &&
          other.targetCount == this.targetCount &&
          other.completedCount == this.completedCount &&
          other.completedAt == this.completedAt);
}

class TasbihSessionsCompanion extends UpdateCompanion<TasbihSession> {
  final Value<int> id;
  final Value<String> presetLabel;
  final Value<int> targetCount;
  final Value<int> completedCount;
  final Value<DateTime> completedAt;
  const TasbihSessionsCompanion({
    this.id = const Value.absent(),
    this.presetLabel = const Value.absent(),
    this.targetCount = const Value.absent(),
    this.completedCount = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  TasbihSessionsCompanion.insert({
    this.id = const Value.absent(),
    required String presetLabel,
    required int targetCount,
    required int completedCount,
    required DateTime completedAt,
  }) : presetLabel = Value(presetLabel),
       targetCount = Value(targetCount),
       completedCount = Value(completedCount),
       completedAt = Value(completedAt);
  static Insertable<TasbihSession> custom({
    Expression<int>? id,
    Expression<String>? presetLabel,
    Expression<int>? targetCount,
    Expression<int>? completedCount,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (presetLabel != null) 'preset_label': presetLabel,
      if (targetCount != null) 'target_count': targetCount,
      if (completedCount != null) 'completed_count': completedCount,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  TasbihSessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? presetLabel,
    Value<int>? targetCount,
    Value<int>? completedCount,
    Value<DateTime>? completedAt,
  }) {
    return TasbihSessionsCompanion(
      id: id ?? this.id,
      presetLabel: presetLabel ?? this.presetLabel,
      targetCount: targetCount ?? this.targetCount,
      completedCount: completedCount ?? this.completedCount,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (presetLabel.present) {
      map['preset_label'] = Variable<String>(presetLabel.value);
    }
    if (targetCount.present) {
      map['target_count'] = Variable<int>(targetCount.value);
    }
    if (completedCount.present) {
      map['completed_count'] = Variable<int>(completedCount.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasbihSessionsCompanion(')
          ..write('id: $id, ')
          ..write('presetLabel: $presetLabel, ')
          ..write('targetCount: $targetCount, ')
          ..write('completedCount: $completedCount, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $LibraryDownloadsTable extends LibraryDownloads
    with TableInfo<$LibraryDownloadsTable, LibraryDownload> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LibraryDownloadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<String> bookId = GeneratedColumn<String>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _downloadedAtMeta = const VerificationMeta(
    'downloadedAt',
  );
  @override
  late final GeneratedColumn<DateTime> downloadedAt = GeneratedColumn<DateTime>(
    'downloaded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [bookId, path, sizeBytes, downloadedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'library_downloads';
  @override
  VerificationContext validateIntegrity(
    Insertable<LibraryDownload> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('downloaded_at')) {
      context.handle(
        _downloadedAtMeta,
        downloadedAt.isAcceptableOrUnknown(
          data['downloaded_at']!,
          _downloadedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_downloadedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {bookId};
  @override
  LibraryDownload map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LibraryDownload(
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      downloadedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}downloaded_at'],
      )!,
    );
  }

  @override
  $LibraryDownloadsTable createAlias(String alias) {
    return $LibraryDownloadsTable(attachedDatabase, alias);
  }
}

class LibraryDownload extends DataClass implements Insertable<LibraryDownload> {
  final String bookId;
  final String path;
  final int sizeBytes;
  final DateTime downloadedAt;
  const LibraryDownload({
    required this.bookId,
    required this.path,
    required this.sizeBytes,
    required this.downloadedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['book_id'] = Variable<String>(bookId);
    map['path'] = Variable<String>(path);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['downloaded_at'] = Variable<DateTime>(downloadedAt);
    return map;
  }

  LibraryDownloadsCompanion toCompanion(bool nullToAbsent) {
    return LibraryDownloadsCompanion(
      bookId: Value(bookId),
      path: Value(path),
      sizeBytes: Value(sizeBytes),
      downloadedAt: Value(downloadedAt),
    );
  }

  factory LibraryDownload.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LibraryDownload(
      bookId: serializer.fromJson<String>(json['bookId']),
      path: serializer.fromJson<String>(json['path']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      downloadedAt: serializer.fromJson<DateTime>(json['downloadedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'bookId': serializer.toJson<String>(bookId),
      'path': serializer.toJson<String>(path),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'downloadedAt': serializer.toJson<DateTime>(downloadedAt),
    };
  }

  LibraryDownload copyWith({
    String? bookId,
    String? path,
    int? sizeBytes,
    DateTime? downloadedAt,
  }) => LibraryDownload(
    bookId: bookId ?? this.bookId,
    path: path ?? this.path,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    downloadedAt: downloadedAt ?? this.downloadedAt,
  );
  LibraryDownload copyWithCompanion(LibraryDownloadsCompanion data) {
    return LibraryDownload(
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      path: data.path.present ? data.path.value : this.path,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      downloadedAt: data.downloadedAt.present
          ? data.downloadedAt.value
          : this.downloadedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LibraryDownload(')
          ..write('bookId: $bookId, ')
          ..write('path: $path, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('downloadedAt: $downloadedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(bookId, path, sizeBytes, downloadedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LibraryDownload &&
          other.bookId == this.bookId &&
          other.path == this.path &&
          other.sizeBytes == this.sizeBytes &&
          other.downloadedAt == this.downloadedAt);
}

class LibraryDownloadsCompanion extends UpdateCompanion<LibraryDownload> {
  final Value<String> bookId;
  final Value<String> path;
  final Value<int> sizeBytes;
  final Value<DateTime> downloadedAt;
  final Value<int> rowid;
  const LibraryDownloadsCompanion({
    this.bookId = const Value.absent(),
    this.path = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.downloadedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LibraryDownloadsCompanion.insert({
    required String bookId,
    required String path,
    required int sizeBytes,
    required DateTime downloadedAt,
    this.rowid = const Value.absent(),
  }) : bookId = Value(bookId),
       path = Value(path),
       sizeBytes = Value(sizeBytes),
       downloadedAt = Value(downloadedAt);
  static Insertable<LibraryDownload> custom({
    Expression<String>? bookId,
    Expression<String>? path,
    Expression<int>? sizeBytes,
    Expression<DateTime>? downloadedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (bookId != null) 'book_id': bookId,
      if (path != null) 'path': path,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (downloadedAt != null) 'downloaded_at': downloadedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LibraryDownloadsCompanion copyWith({
    Value<String>? bookId,
    Value<String>? path,
    Value<int>? sizeBytes,
    Value<DateTime>? downloadedAt,
    Value<int>? rowid,
  }) {
    return LibraryDownloadsCompanion(
      bookId: bookId ?? this.bookId,
      path: path ?? this.path,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      downloadedAt: downloadedAt ?? this.downloadedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (bookId.present) {
      map['book_id'] = Variable<String>(bookId.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (downloadedAt.present) {
      map['downloaded_at'] = Variable<DateTime>(downloadedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LibraryDownloadsCompanion(')
          ..write('bookId: $bookId, ')
          ..write('path: $path, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('downloadedAt: $downloadedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgrammesTable extends Programmes
    with TableInfo<$ProgrammesTable, Programme> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgrammesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _curriculumIdMeta = const VerificationMeta(
    'curriculumId',
  );
  @override
  late final GeneratedColumn<String> curriculumId = GeneratedColumn<String>(
    'curriculum_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _studyDaysMaskMeta = const VerificationMeta(
    'studyDaysMask',
  );
  @override
  late final GeneratedColumn<int> studyDaysMask = GeneratedColumn<int>(
    'study_days_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(127),
  );
  static const VerificationMeta _minutesPerDayMeta = const VerificationMeta(
    'minutesPerDay',
  );
  @override
  late final GeneratedColumn<int> minutesPerDay = GeneratedColumn<int>(
    'minutes_per_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preferredTimeMeta = const VerificationMeta(
    'preferredTime',
  );
  @override
  late final GeneratedColumn<String> preferredTime = GeneratedColumn<String>(
    'preferred_time',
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
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _summaryJsonMeta = const VerificationMeta(
    'summaryJson',
  );
  @override
  late final GeneratedColumn<String> summaryJson = GeneratedColumn<String>(
    'summary_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    kind,
    curriculumId,
    status,
    studyDaysMask,
    minutesPerDay,
    preferredTime,
    createdAt,
    completedAt,
    summaryJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programmes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Programme> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('curriculum_id')) {
      context.handle(
        _curriculumIdMeta,
        curriculumId.isAcceptableOrUnknown(
          data['curriculum_id']!,
          _curriculumIdMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('study_days_mask')) {
      context.handle(
        _studyDaysMaskMeta,
        studyDaysMask.isAcceptableOrUnknown(
          data['study_days_mask']!,
          _studyDaysMaskMeta,
        ),
      );
    }
    if (data.containsKey('minutes_per_day')) {
      context.handle(
        _minutesPerDayMeta,
        minutesPerDay.isAcceptableOrUnknown(
          data['minutes_per_day']!,
          _minutesPerDayMeta,
        ),
      );
    }
    if (data.containsKey('preferred_time')) {
      context.handle(
        _preferredTimeMeta,
        preferredTime.isAcceptableOrUnknown(
          data['preferred_time']!,
          _preferredTimeMeta,
        ),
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
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('summary_json')) {
      context.handle(
        _summaryJsonMeta,
        summaryJson.isAcceptableOrUnknown(
          data['summary_json']!,
          _summaryJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Programme map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Programme(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      curriculumId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}curriculum_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      studyDaysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}study_days_mask'],
      )!,
      minutesPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes_per_day'],
      ),
      preferredTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_time'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      summaryJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_json'],
      ),
    );
  }

  @override
  $ProgrammesTable createAlias(String alias) {
    return $ProgrammesTable(attachedDatabase, alias);
  }
}

class Programme extends DataClass implements Insertable<Programme> {
  final int id;
  final String name;
  final String kind;
  final String? curriculumId;
  final String status;
  final int studyDaysMask;
  final int? minutesPerDay;
  final String? preferredTime;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String? summaryJson;
  const Programme({
    required this.id,
    required this.name,
    required this.kind,
    this.curriculumId,
    required this.status,
    required this.studyDaysMask,
    this.minutesPerDay,
    this.preferredTime,
    required this.createdAt,
    this.completedAt,
    this.summaryJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || curriculumId != null) {
      map['curriculum_id'] = Variable<String>(curriculumId);
    }
    map['status'] = Variable<String>(status);
    map['study_days_mask'] = Variable<int>(studyDaysMask);
    if (!nullToAbsent || minutesPerDay != null) {
      map['minutes_per_day'] = Variable<int>(minutesPerDay);
    }
    if (!nullToAbsent || preferredTime != null) {
      map['preferred_time'] = Variable<String>(preferredTime);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    if (!nullToAbsent || summaryJson != null) {
      map['summary_json'] = Variable<String>(summaryJson);
    }
    return map;
  }

  ProgrammesCompanion toCompanion(bool nullToAbsent) {
    return ProgrammesCompanion(
      id: Value(id),
      name: Value(name),
      kind: Value(kind),
      curriculumId: curriculumId == null && nullToAbsent
          ? const Value.absent()
          : Value(curriculumId),
      status: Value(status),
      studyDaysMask: Value(studyDaysMask),
      minutesPerDay: minutesPerDay == null && nullToAbsent
          ? const Value.absent()
          : Value(minutesPerDay),
      preferredTime: preferredTime == null && nullToAbsent
          ? const Value.absent()
          : Value(preferredTime),
      createdAt: Value(createdAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      summaryJson: summaryJson == null && nullToAbsent
          ? const Value.absent()
          : Value(summaryJson),
    );
  }

  factory Programme.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Programme(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      curriculumId: serializer.fromJson<String?>(json['curriculumId']),
      status: serializer.fromJson<String>(json['status']),
      studyDaysMask: serializer.fromJson<int>(json['studyDaysMask']),
      minutesPerDay: serializer.fromJson<int?>(json['minutesPerDay']),
      preferredTime: serializer.fromJson<String?>(json['preferredTime']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      summaryJson: serializer.fromJson<String?>(json['summaryJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'curriculumId': serializer.toJson<String?>(curriculumId),
      'status': serializer.toJson<String>(status),
      'studyDaysMask': serializer.toJson<int>(studyDaysMask),
      'minutesPerDay': serializer.toJson<int?>(minutesPerDay),
      'preferredTime': serializer.toJson<String?>(preferredTime),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'summaryJson': serializer.toJson<String?>(summaryJson),
    };
  }

  Programme copyWith({
    int? id,
    String? name,
    String? kind,
    Value<String?> curriculumId = const Value.absent(),
    String? status,
    int? studyDaysMask,
    Value<int?> minutesPerDay = const Value.absent(),
    Value<String?> preferredTime = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> completedAt = const Value.absent(),
    Value<String?> summaryJson = const Value.absent(),
  }) => Programme(
    id: id ?? this.id,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    curriculumId: curriculumId.present ? curriculumId.value : this.curriculumId,
    status: status ?? this.status,
    studyDaysMask: studyDaysMask ?? this.studyDaysMask,
    minutesPerDay: minutesPerDay.present
        ? minutesPerDay.value
        : this.minutesPerDay,
    preferredTime: preferredTime.present
        ? preferredTime.value
        : this.preferredTime,
    createdAt: createdAt ?? this.createdAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    summaryJson: summaryJson.present ? summaryJson.value : this.summaryJson,
  );
  Programme copyWithCompanion(ProgrammesCompanion data) {
    return Programme(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      curriculumId: data.curriculumId.present
          ? data.curriculumId.value
          : this.curriculumId,
      status: data.status.present ? data.status.value : this.status,
      studyDaysMask: data.studyDaysMask.present
          ? data.studyDaysMask.value
          : this.studyDaysMask,
      minutesPerDay: data.minutesPerDay.present
          ? data.minutesPerDay.value
          : this.minutesPerDay,
      preferredTime: data.preferredTime.present
          ? data.preferredTime.value
          : this.preferredTime,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      summaryJson: data.summaryJson.present
          ? data.summaryJson.value
          : this.summaryJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Programme(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('curriculumId: $curriculumId, ')
          ..write('status: $status, ')
          ..write('studyDaysMask: $studyDaysMask, ')
          ..write('minutesPerDay: $minutesPerDay, ')
          ..write('preferredTime: $preferredTime, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('summaryJson: $summaryJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    kind,
    curriculumId,
    status,
    studyDaysMask,
    minutesPerDay,
    preferredTime,
    createdAt,
    completedAt,
    summaryJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Programme &&
          other.id == this.id &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.curriculumId == this.curriculumId &&
          other.status == this.status &&
          other.studyDaysMask == this.studyDaysMask &&
          other.minutesPerDay == this.minutesPerDay &&
          other.preferredTime == this.preferredTime &&
          other.createdAt == this.createdAt &&
          other.completedAt == this.completedAt &&
          other.summaryJson == this.summaryJson);
}

class ProgrammesCompanion extends UpdateCompanion<Programme> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> kind;
  final Value<String?> curriculumId;
  final Value<String> status;
  final Value<int> studyDaysMask;
  final Value<int?> minutesPerDay;
  final Value<String?> preferredTime;
  final Value<DateTime> createdAt;
  final Value<DateTime?> completedAt;
  final Value<String?> summaryJson;
  const ProgrammesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.curriculumId = const Value.absent(),
    this.status = const Value.absent(),
    this.studyDaysMask = const Value.absent(),
    this.minutesPerDay = const Value.absent(),
    this.preferredTime = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.summaryJson = const Value.absent(),
  });
  ProgrammesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String kind,
    this.curriculumId = const Value.absent(),
    this.status = const Value.absent(),
    this.studyDaysMask = const Value.absent(),
    this.minutesPerDay = const Value.absent(),
    this.preferredTime = const Value.absent(),
    required DateTime createdAt,
    this.completedAt = const Value.absent(),
    this.summaryJson = const Value.absent(),
  }) : name = Value(name),
       kind = Value(kind),
       createdAt = Value(createdAt);
  static Insertable<Programme> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<String>? curriculumId,
    Expression<String>? status,
    Expression<int>? studyDaysMask,
    Expression<int>? minutesPerDay,
    Expression<String>? preferredTime,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? completedAt,
    Expression<String>? summaryJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (curriculumId != null) 'curriculum_id': curriculumId,
      if (status != null) 'status': status,
      if (studyDaysMask != null) 'study_days_mask': studyDaysMask,
      if (minutesPerDay != null) 'minutes_per_day': minutesPerDay,
      if (preferredTime != null) 'preferred_time': preferredTime,
      if (createdAt != null) 'created_at': createdAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (summaryJson != null) 'summary_json': summaryJson,
    });
  }

  ProgrammesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? kind,
    Value<String?>? curriculumId,
    Value<String>? status,
    Value<int>? studyDaysMask,
    Value<int?>? minutesPerDay,
    Value<String?>? preferredTime,
    Value<DateTime>? createdAt,
    Value<DateTime?>? completedAt,
    Value<String?>? summaryJson,
  }) {
    return ProgrammesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      curriculumId: curriculumId ?? this.curriculumId,
      status: status ?? this.status,
      studyDaysMask: studyDaysMask ?? this.studyDaysMask,
      minutesPerDay: minutesPerDay ?? this.minutesPerDay,
      preferredTime: preferredTime ?? this.preferredTime,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      summaryJson: summaryJson ?? this.summaryJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (curriculumId.present) {
      map['curriculum_id'] = Variable<String>(curriculumId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (studyDaysMask.present) {
      map['study_days_mask'] = Variable<int>(studyDaysMask.value);
    }
    if (minutesPerDay.present) {
      map['minutes_per_day'] = Variable<int>(minutesPerDay.value);
    }
    if (preferredTime.present) {
      map['preferred_time'] = Variable<String>(preferredTime.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (summaryJson.present) {
      map['summary_json'] = Variable<String>(summaryJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgrammesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('curriculumId: $curriculumId, ')
          ..write('status: $status, ')
          ..write('studyDaysMask: $studyDaysMask, ')
          ..write('minutesPerDay: $minutesPerDay, ')
          ..write('preferredTime: $preferredTime, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('summaryJson: $summaryJson')
          ..write(')'))
        .toString();
  }
}

class $ProgrammeTracksTable extends ProgrammeTracks
    with TableInfo<$ProgrammeTracksTable, ProgrammeTrack> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgrammeTracksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _programmeIdMeta = const VerificationMeta(
    'programmeId',
  );
  @override
  late final GeneratedColumn<int> programmeId = GeneratedColumn<int>(
    'programme_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programmes (id)',
    ),
  );
  static const VerificationMeta _trackMeta = const VerificationMeta('track');
  @override
  late final GeneratedColumn<String> track = GeneratedColumn<String>(
    'track',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dailyNewTargetMeta = const VerificationMeta(
    'dailyNewTarget',
  );
  @override
  late final GeneratedColumn<int> dailyNewTarget = GeneratedColumn<int>(
    'daily_new_target',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pausedMeta = const VerificationMeta('paused');
  @override
  late final GeneratedColumn<bool> paused = GeneratedColumn<bool>(
    'paused',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("paused" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    programmeId,
    track,
    dailyNewTarget,
    paused,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programme_tracks';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgrammeTrack> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('programme_id')) {
      context.handle(
        _programmeIdMeta,
        programmeId.isAcceptableOrUnknown(
          data['programme_id']!,
          _programmeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_programmeIdMeta);
    }
    if (data.containsKey('track')) {
      context.handle(
        _trackMeta,
        track.isAcceptableOrUnknown(data['track']!, _trackMeta),
      );
    } else if (isInserting) {
      context.missing(_trackMeta);
    }
    if (data.containsKey('daily_new_target')) {
      context.handle(
        _dailyNewTargetMeta,
        dailyNewTarget.isAcceptableOrUnknown(
          data['daily_new_target']!,
          _dailyNewTargetMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dailyNewTargetMeta);
    }
    if (data.containsKey('paused')) {
      context.handle(
        _pausedMeta,
        paused.isAcceptableOrUnknown(data['paused']!, _pausedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {programmeId, track};
  @override
  ProgrammeTrack map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgrammeTrack(
      programmeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}programme_id'],
      )!,
      track: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track'],
      )!,
      dailyNewTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_new_target'],
      )!,
      paused: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}paused'],
      )!,
    );
  }

  @override
  $ProgrammeTracksTable createAlias(String alias) {
    return $ProgrammeTracksTable(attachedDatabase, alias);
  }
}

class ProgrammeTrack extends DataClass implements Insertable<ProgrammeTrack> {
  final int programmeId;
  final String track;
  final int dailyNewTarget;
  final bool paused;
  const ProgrammeTrack({
    required this.programmeId,
    required this.track,
    required this.dailyNewTarget,
    required this.paused,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['programme_id'] = Variable<int>(programmeId);
    map['track'] = Variable<String>(track);
    map['daily_new_target'] = Variable<int>(dailyNewTarget);
    map['paused'] = Variable<bool>(paused);
    return map;
  }

  ProgrammeTracksCompanion toCompanion(bool nullToAbsent) {
    return ProgrammeTracksCompanion(
      programmeId: Value(programmeId),
      track: Value(track),
      dailyNewTarget: Value(dailyNewTarget),
      paused: Value(paused),
    );
  }

  factory ProgrammeTrack.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgrammeTrack(
      programmeId: serializer.fromJson<int>(json['programmeId']),
      track: serializer.fromJson<String>(json['track']),
      dailyNewTarget: serializer.fromJson<int>(json['dailyNewTarget']),
      paused: serializer.fromJson<bool>(json['paused']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'programmeId': serializer.toJson<int>(programmeId),
      'track': serializer.toJson<String>(track),
      'dailyNewTarget': serializer.toJson<int>(dailyNewTarget),
      'paused': serializer.toJson<bool>(paused),
    };
  }

  ProgrammeTrack copyWith({
    int? programmeId,
    String? track,
    int? dailyNewTarget,
    bool? paused,
  }) => ProgrammeTrack(
    programmeId: programmeId ?? this.programmeId,
    track: track ?? this.track,
    dailyNewTarget: dailyNewTarget ?? this.dailyNewTarget,
    paused: paused ?? this.paused,
  );
  ProgrammeTrack copyWithCompanion(ProgrammeTracksCompanion data) {
    return ProgrammeTrack(
      programmeId: data.programmeId.present
          ? data.programmeId.value
          : this.programmeId,
      track: data.track.present ? data.track.value : this.track,
      dailyNewTarget: data.dailyNewTarget.present
          ? data.dailyNewTarget.value
          : this.dailyNewTarget,
      paused: data.paused.present ? data.paused.value : this.paused,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgrammeTrack(')
          ..write('programmeId: $programmeId, ')
          ..write('track: $track, ')
          ..write('dailyNewTarget: $dailyNewTarget, ')
          ..write('paused: $paused')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(programmeId, track, dailyNewTarget, paused);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgrammeTrack &&
          other.programmeId == this.programmeId &&
          other.track == this.track &&
          other.dailyNewTarget == this.dailyNewTarget &&
          other.paused == this.paused);
}

class ProgrammeTracksCompanion extends UpdateCompanion<ProgrammeTrack> {
  final Value<int> programmeId;
  final Value<String> track;
  final Value<int> dailyNewTarget;
  final Value<bool> paused;
  final Value<int> rowid;
  const ProgrammeTracksCompanion({
    this.programmeId = const Value.absent(),
    this.track = const Value.absent(),
    this.dailyNewTarget = const Value.absent(),
    this.paused = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgrammeTracksCompanion.insert({
    required int programmeId,
    required String track,
    required int dailyNewTarget,
    this.paused = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : programmeId = Value(programmeId),
       track = Value(track),
       dailyNewTarget = Value(dailyNewTarget);
  static Insertable<ProgrammeTrack> custom({
    Expression<int>? programmeId,
    Expression<String>? track,
    Expression<int>? dailyNewTarget,
    Expression<bool>? paused,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (programmeId != null) 'programme_id': programmeId,
      if (track != null) 'track': track,
      if (dailyNewTarget != null) 'daily_new_target': dailyNewTarget,
      if (paused != null) 'paused': paused,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgrammeTracksCompanion copyWith({
    Value<int>? programmeId,
    Value<String>? track,
    Value<int>? dailyNewTarget,
    Value<bool>? paused,
    Value<int>? rowid,
  }) {
    return ProgrammeTracksCompanion(
      programmeId: programmeId ?? this.programmeId,
      track: track ?? this.track,
      dailyNewTarget: dailyNewTarget ?? this.dailyNewTarget,
      paused: paused ?? this.paused,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (programmeId.present) {
      map['programme_id'] = Variable<int>(programmeId.value);
    }
    if (track.present) {
      map['track'] = Variable<String>(track.value);
    }
    if (dailyNewTarget.present) {
      map['daily_new_target'] = Variable<int>(dailyNewTarget.value);
    }
    if (paused.present) {
      map['paused'] = Variable<bool>(paused.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgrammeTracksCompanion(')
          ..write('programmeId: $programmeId, ')
          ..write('track: $track, ')
          ..write('dailyNewTarget: $dailyNewTarget, ')
          ..write('paused: $paused, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgrammeItemsTable extends ProgrammeItems
    with TableInfo<$ProgrammeItemsTable, ProgrammeItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgrammeItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _programmeIdMeta = const VerificationMeta(
    'programmeId',
  );
  @override
  late final GeneratedColumn<int> programmeId = GeneratedColumn<int>(
    'programme_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programmes (id)',
    ),
  );
  static const VerificationMeta _trackMeta = const VerificationMeta('track');
  @override
  late final GeneratedColumn<String> track = GeneratedColumn<String>(
    'track',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentKeyMeta = const VerificationMeta(
    'contentKey',
  );
  @override
  late final GeneratedColumn<String> contentKey = GeneratedColumn<String>(
    'content_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workloadUnitsMeta = const VerificationMeta(
    'workloadUnits',
  );
  @override
  late final GeneratedColumn<int> workloadUnits = GeneratedColumn<int>(
    'workload_units',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    programmeId,
    track,
    contentKey,
    position,
    workloadUnits,
    status,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programme_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgrammeItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('programme_id')) {
      context.handle(
        _programmeIdMeta,
        programmeId.isAcceptableOrUnknown(
          data['programme_id']!,
          _programmeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_programmeIdMeta);
    }
    if (data.containsKey('track')) {
      context.handle(
        _trackMeta,
        track.isAcceptableOrUnknown(data['track']!, _trackMeta),
      );
    } else if (isInserting) {
      context.missing(_trackMeta);
    }
    if (data.containsKey('content_key')) {
      context.handle(
        _contentKeyMeta,
        contentKey.isAcceptableOrUnknown(data['content_key']!, _contentKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_contentKeyMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('workload_units')) {
      context.handle(
        _workloadUnitsMeta,
        workloadUnits.isAcceptableOrUnknown(
          data['workload_units']!,
          _workloadUnitsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workloadUnitsMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgrammeItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgrammeItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programmeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}programme_id'],
      )!,
      track: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track'],
      )!,
      contentKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_key'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      workloadUnits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workload_units'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $ProgrammeItemsTable createAlias(String alias) {
    return $ProgrammeItemsTable(attachedDatabase, alias);
  }
}

class ProgrammeItem extends DataClass implements Insertable<ProgrammeItem> {
  final int id;
  final int programmeId;
  final String track;
  final String contentKey;
  final int position;
  final int workloadUnits;
  final String status;
  final DateTime addedAt;
  const ProgrammeItem({
    required this.id,
    required this.programmeId,
    required this.track,
    required this.contentKey,
    required this.position,
    required this.workloadUnits,
    required this.status,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['programme_id'] = Variable<int>(programmeId);
    map['track'] = Variable<String>(track);
    map['content_key'] = Variable<String>(contentKey);
    map['position'] = Variable<int>(position);
    map['workload_units'] = Variable<int>(workloadUnits);
    map['status'] = Variable<String>(status);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  ProgrammeItemsCompanion toCompanion(bool nullToAbsent) {
    return ProgrammeItemsCompanion(
      id: Value(id),
      programmeId: Value(programmeId),
      track: Value(track),
      contentKey: Value(contentKey),
      position: Value(position),
      workloadUnits: Value(workloadUnits),
      status: Value(status),
      addedAt: Value(addedAt),
    );
  }

  factory ProgrammeItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgrammeItem(
      id: serializer.fromJson<int>(json['id']),
      programmeId: serializer.fromJson<int>(json['programmeId']),
      track: serializer.fromJson<String>(json['track']),
      contentKey: serializer.fromJson<String>(json['contentKey']),
      position: serializer.fromJson<int>(json['position']),
      workloadUnits: serializer.fromJson<int>(json['workloadUnits']),
      status: serializer.fromJson<String>(json['status']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programmeId': serializer.toJson<int>(programmeId),
      'track': serializer.toJson<String>(track),
      'contentKey': serializer.toJson<String>(contentKey),
      'position': serializer.toJson<int>(position),
      'workloadUnits': serializer.toJson<int>(workloadUnits),
      'status': serializer.toJson<String>(status),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  ProgrammeItem copyWith({
    int? id,
    int? programmeId,
    String? track,
    String? contentKey,
    int? position,
    int? workloadUnits,
    String? status,
    DateTime? addedAt,
  }) => ProgrammeItem(
    id: id ?? this.id,
    programmeId: programmeId ?? this.programmeId,
    track: track ?? this.track,
    contentKey: contentKey ?? this.contentKey,
    position: position ?? this.position,
    workloadUnits: workloadUnits ?? this.workloadUnits,
    status: status ?? this.status,
    addedAt: addedAt ?? this.addedAt,
  );
  ProgrammeItem copyWithCompanion(ProgrammeItemsCompanion data) {
    return ProgrammeItem(
      id: data.id.present ? data.id.value : this.id,
      programmeId: data.programmeId.present
          ? data.programmeId.value
          : this.programmeId,
      track: data.track.present ? data.track.value : this.track,
      contentKey: data.contentKey.present
          ? data.contentKey.value
          : this.contentKey,
      position: data.position.present ? data.position.value : this.position,
      workloadUnits: data.workloadUnits.present
          ? data.workloadUnits.value
          : this.workloadUnits,
      status: data.status.present ? data.status.value : this.status,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgrammeItem(')
          ..write('id: $id, ')
          ..write('programmeId: $programmeId, ')
          ..write('track: $track, ')
          ..write('contentKey: $contentKey, ')
          ..write('position: $position, ')
          ..write('workloadUnits: $workloadUnits, ')
          ..write('status: $status, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    programmeId,
    track,
    contentKey,
    position,
    workloadUnits,
    status,
    addedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgrammeItem &&
          other.id == this.id &&
          other.programmeId == this.programmeId &&
          other.track == this.track &&
          other.contentKey == this.contentKey &&
          other.position == this.position &&
          other.workloadUnits == this.workloadUnits &&
          other.status == this.status &&
          other.addedAt == this.addedAt);
}

class ProgrammeItemsCompanion extends UpdateCompanion<ProgrammeItem> {
  final Value<int> id;
  final Value<int> programmeId;
  final Value<String> track;
  final Value<String> contentKey;
  final Value<int> position;
  final Value<int> workloadUnits;
  final Value<String> status;
  final Value<DateTime> addedAt;
  const ProgrammeItemsCompanion({
    this.id = const Value.absent(),
    this.programmeId = const Value.absent(),
    this.track = const Value.absent(),
    this.contentKey = const Value.absent(),
    this.position = const Value.absent(),
    this.workloadUnits = const Value.absent(),
    this.status = const Value.absent(),
    this.addedAt = const Value.absent(),
  });
  ProgrammeItemsCompanion.insert({
    this.id = const Value.absent(),
    required int programmeId,
    required String track,
    required String contentKey,
    required int position,
    required int workloadUnits,
    this.status = const Value.absent(),
    required DateTime addedAt,
  }) : programmeId = Value(programmeId),
       track = Value(track),
       contentKey = Value(contentKey),
       position = Value(position),
       workloadUnits = Value(workloadUnits),
       addedAt = Value(addedAt);
  static Insertable<ProgrammeItem> custom({
    Expression<int>? id,
    Expression<int>? programmeId,
    Expression<String>? track,
    Expression<String>? contentKey,
    Expression<int>? position,
    Expression<int>? workloadUnits,
    Expression<String>? status,
    Expression<DateTime>? addedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programmeId != null) 'programme_id': programmeId,
      if (track != null) 'track': track,
      if (contentKey != null) 'content_key': contentKey,
      if (position != null) 'position': position,
      if (workloadUnits != null) 'workload_units': workloadUnits,
      if (status != null) 'status': status,
      if (addedAt != null) 'added_at': addedAt,
    });
  }

  ProgrammeItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? programmeId,
    Value<String>? track,
    Value<String>? contentKey,
    Value<int>? position,
    Value<int>? workloadUnits,
    Value<String>? status,
    Value<DateTime>? addedAt,
  }) {
    return ProgrammeItemsCompanion(
      id: id ?? this.id,
      programmeId: programmeId ?? this.programmeId,
      track: track ?? this.track,
      contentKey: contentKey ?? this.contentKey,
      position: position ?? this.position,
      workloadUnits: workloadUnits ?? this.workloadUnits,
      status: status ?? this.status,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programmeId.present) {
      map['programme_id'] = Variable<int>(programmeId.value);
    }
    if (track.present) {
      map['track'] = Variable<String>(track.value);
    }
    if (contentKey.present) {
      map['content_key'] = Variable<String>(contentKey.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (workloadUnits.present) {
      map['workload_units'] = Variable<int>(workloadUnits.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgrammeItemsCompanion(')
          ..write('id: $id, ')
          ..write('programmeId: $programmeId, ')
          ..write('track: $track, ')
          ..write('contentKey: $contentKey, ')
          ..write('position: $position, ')
          ..write('workloadUnits: $workloadUnits, ')
          ..write('status: $status, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }
}

class $ItemAttemptsTable extends ItemAttempts
    with TableInfo<$ItemAttemptsTable, ItemAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _trackMeta = const VerificationMeta('track');
  @override
  late final GeneratedColumn<String> track = GeneratedColumn<String>(
    'track',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentKeyMeta = const VerificationMeta(
    'contentKey',
  );
  @override
  late final GeneratedColumn<String> contentKey = GeneratedColumn<String>(
    'content_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hintsUsedMeta = const VerificationMeta(
    'hintsUsed',
  );
  @override
  late final GeneratedColumn<int> hintsUsed = GeneratedColumn<int>(
    'hints_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _triesMeta = const VerificationMeta('tries');
  @override
  late final GeneratedColumn<int> tries = GeneratedColumn<int>(
    'tries',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<String> confidence = GeneratedColumn<String>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userDifficultyMeta = const VerificationMeta(
    'userDifficulty',
  );
  @override
  late final GeneratedColumn<int> userDifficulty = GeneratedColumn<int>(
    'user_difficulty',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    track,
    contentKey,
    at,
    kind,
    accuracy,
    hintsUsed,
    tries,
    durationMs,
    confidence,
    userDifficulty,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('track')) {
      context.handle(
        _trackMeta,
        track.isAcceptableOrUnknown(data['track']!, _trackMeta),
      );
    } else if (isInserting) {
      context.missing(_trackMeta);
    }
    if (data.containsKey('content_key')) {
      context.handle(
        _contentKeyMeta,
        contentKey.isAcceptableOrUnknown(data['content_key']!, _contentKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_contentKeyMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    } else if (isInserting) {
      context.missing(_accuracyMeta);
    }
    if (data.containsKey('hints_used')) {
      context.handle(
        _hintsUsedMeta,
        hintsUsed.isAcceptableOrUnknown(data['hints_used']!, _hintsUsedMeta),
      );
    }
    if (data.containsKey('tries')) {
      context.handle(
        _triesMeta,
        tries.isAcceptableOrUnknown(data['tries']!, _triesMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('user_difficulty')) {
      context.handle(
        _userDifficultyMeta,
        userDifficulty.isAcceptableOrUnknown(
          data['user_difficulty']!,
          _userDifficultyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemAttempt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      track: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track'],
      )!,
      contentKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_key'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      )!,
      hintsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hints_used'],
      )!,
      tries: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tries'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence'],
      ),
      userDifficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_difficulty'],
      ),
    );
  }

  @override
  $ItemAttemptsTable createAlias(String alias) {
    return $ItemAttemptsTable(attachedDatabase, alias);
  }
}

class ItemAttempt extends DataClass implements Insertable<ItemAttempt> {
  final int id;
  final String track;
  final String contentKey;
  final DateTime at;
  final String kind;
  final double accuracy;
  final int hintsUsed;
  final int tries;
  final int? durationMs;
  final String? confidence;
  final int? userDifficulty;
  const ItemAttempt({
    required this.id,
    required this.track,
    required this.contentKey,
    required this.at,
    required this.kind,
    required this.accuracy,
    required this.hintsUsed,
    required this.tries,
    this.durationMs,
    this.confidence,
    this.userDifficulty,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['track'] = Variable<String>(track);
    map['content_key'] = Variable<String>(contentKey);
    map['at'] = Variable<DateTime>(at);
    map['kind'] = Variable<String>(kind);
    map['accuracy'] = Variable<double>(accuracy);
    map['hints_used'] = Variable<int>(hintsUsed);
    map['tries'] = Variable<int>(tries);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<String>(confidence);
    }
    if (!nullToAbsent || userDifficulty != null) {
      map['user_difficulty'] = Variable<int>(userDifficulty);
    }
    return map;
  }

  ItemAttemptsCompanion toCompanion(bool nullToAbsent) {
    return ItemAttemptsCompanion(
      id: Value(id),
      track: Value(track),
      contentKey: Value(contentKey),
      at: Value(at),
      kind: Value(kind),
      accuracy: Value(accuracy),
      hintsUsed: Value(hintsUsed),
      tries: Value(tries),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      userDifficulty: userDifficulty == null && nullToAbsent
          ? const Value.absent()
          : Value(userDifficulty),
    );
  }

  factory ItemAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemAttempt(
      id: serializer.fromJson<int>(json['id']),
      track: serializer.fromJson<String>(json['track']),
      contentKey: serializer.fromJson<String>(json['contentKey']),
      at: serializer.fromJson<DateTime>(json['at']),
      kind: serializer.fromJson<String>(json['kind']),
      accuracy: serializer.fromJson<double>(json['accuracy']),
      hintsUsed: serializer.fromJson<int>(json['hintsUsed']),
      tries: serializer.fromJson<int>(json['tries']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      confidence: serializer.fromJson<String?>(json['confidence']),
      userDifficulty: serializer.fromJson<int?>(json['userDifficulty']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'track': serializer.toJson<String>(track),
      'contentKey': serializer.toJson<String>(contentKey),
      'at': serializer.toJson<DateTime>(at),
      'kind': serializer.toJson<String>(kind),
      'accuracy': serializer.toJson<double>(accuracy),
      'hintsUsed': serializer.toJson<int>(hintsUsed),
      'tries': serializer.toJson<int>(tries),
      'durationMs': serializer.toJson<int?>(durationMs),
      'confidence': serializer.toJson<String?>(confidence),
      'userDifficulty': serializer.toJson<int?>(userDifficulty),
    };
  }

  ItemAttempt copyWith({
    int? id,
    String? track,
    String? contentKey,
    DateTime? at,
    String? kind,
    double? accuracy,
    int? hintsUsed,
    int? tries,
    Value<int?> durationMs = const Value.absent(),
    Value<String?> confidence = const Value.absent(),
    Value<int?> userDifficulty = const Value.absent(),
  }) => ItemAttempt(
    id: id ?? this.id,
    track: track ?? this.track,
    contentKey: contentKey ?? this.contentKey,
    at: at ?? this.at,
    kind: kind ?? this.kind,
    accuracy: accuracy ?? this.accuracy,
    hintsUsed: hintsUsed ?? this.hintsUsed,
    tries: tries ?? this.tries,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    confidence: confidence.present ? confidence.value : this.confidence,
    userDifficulty: userDifficulty.present
        ? userDifficulty.value
        : this.userDifficulty,
  );
  ItemAttempt copyWithCompanion(ItemAttemptsCompanion data) {
    return ItemAttempt(
      id: data.id.present ? data.id.value : this.id,
      track: data.track.present ? data.track.value : this.track,
      contentKey: data.contentKey.present
          ? data.contentKey.value
          : this.contentKey,
      at: data.at.present ? data.at.value : this.at,
      kind: data.kind.present ? data.kind.value : this.kind,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      hintsUsed: data.hintsUsed.present ? data.hintsUsed.value : this.hintsUsed,
      tries: data.tries.present ? data.tries.value : this.tries,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      userDifficulty: data.userDifficulty.present
          ? data.userDifficulty.value
          : this.userDifficulty,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemAttempt(')
          ..write('id: $id, ')
          ..write('track: $track, ')
          ..write('contentKey: $contentKey, ')
          ..write('at: $at, ')
          ..write('kind: $kind, ')
          ..write('accuracy: $accuracy, ')
          ..write('hintsUsed: $hintsUsed, ')
          ..write('tries: $tries, ')
          ..write('durationMs: $durationMs, ')
          ..write('confidence: $confidence, ')
          ..write('userDifficulty: $userDifficulty')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    track,
    contentKey,
    at,
    kind,
    accuracy,
    hintsUsed,
    tries,
    durationMs,
    confidence,
    userDifficulty,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemAttempt &&
          other.id == this.id &&
          other.track == this.track &&
          other.contentKey == this.contentKey &&
          other.at == this.at &&
          other.kind == this.kind &&
          other.accuracy == this.accuracy &&
          other.hintsUsed == this.hintsUsed &&
          other.tries == this.tries &&
          other.durationMs == this.durationMs &&
          other.confidence == this.confidence &&
          other.userDifficulty == this.userDifficulty);
}

class ItemAttemptsCompanion extends UpdateCompanion<ItemAttempt> {
  final Value<int> id;
  final Value<String> track;
  final Value<String> contentKey;
  final Value<DateTime> at;
  final Value<String> kind;
  final Value<double> accuracy;
  final Value<int> hintsUsed;
  final Value<int> tries;
  final Value<int?> durationMs;
  final Value<String?> confidence;
  final Value<int?> userDifficulty;
  const ItemAttemptsCompanion({
    this.id = const Value.absent(),
    this.track = const Value.absent(),
    this.contentKey = const Value.absent(),
    this.at = const Value.absent(),
    this.kind = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.hintsUsed = const Value.absent(),
    this.tries = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.confidence = const Value.absent(),
    this.userDifficulty = const Value.absent(),
  });
  ItemAttemptsCompanion.insert({
    this.id = const Value.absent(),
    required String track,
    required String contentKey,
    required DateTime at,
    required String kind,
    required double accuracy,
    this.hintsUsed = const Value.absent(),
    this.tries = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.confidence = const Value.absent(),
    this.userDifficulty = const Value.absent(),
  }) : track = Value(track),
       contentKey = Value(contentKey),
       at = Value(at),
       kind = Value(kind),
       accuracy = Value(accuracy);
  static Insertable<ItemAttempt> custom({
    Expression<int>? id,
    Expression<String>? track,
    Expression<String>? contentKey,
    Expression<DateTime>? at,
    Expression<String>? kind,
    Expression<double>? accuracy,
    Expression<int>? hintsUsed,
    Expression<int>? tries,
    Expression<int>? durationMs,
    Expression<String>? confidence,
    Expression<int>? userDifficulty,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (track != null) 'track': track,
      if (contentKey != null) 'content_key': contentKey,
      if (at != null) 'at': at,
      if (kind != null) 'kind': kind,
      if (accuracy != null) 'accuracy': accuracy,
      if (hintsUsed != null) 'hints_used': hintsUsed,
      if (tries != null) 'tries': tries,
      if (durationMs != null) 'duration_ms': durationMs,
      if (confidence != null) 'confidence': confidence,
      if (userDifficulty != null) 'user_difficulty': userDifficulty,
    });
  }

  ItemAttemptsCompanion copyWith({
    Value<int>? id,
    Value<String>? track,
    Value<String>? contentKey,
    Value<DateTime>? at,
    Value<String>? kind,
    Value<double>? accuracy,
    Value<int>? hintsUsed,
    Value<int>? tries,
    Value<int?>? durationMs,
    Value<String?>? confidence,
    Value<int?>? userDifficulty,
  }) {
    return ItemAttemptsCompanion(
      id: id ?? this.id,
      track: track ?? this.track,
      contentKey: contentKey ?? this.contentKey,
      at: at ?? this.at,
      kind: kind ?? this.kind,
      accuracy: accuracy ?? this.accuracy,
      hintsUsed: hintsUsed ?? this.hintsUsed,
      tries: tries ?? this.tries,
      durationMs: durationMs ?? this.durationMs,
      confidence: confidence ?? this.confidence,
      userDifficulty: userDifficulty ?? this.userDifficulty,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (track.present) {
      map['track'] = Variable<String>(track.value);
    }
    if (contentKey.present) {
      map['content_key'] = Variable<String>(contentKey.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (hintsUsed.present) {
      map['hints_used'] = Variable<int>(hintsUsed.value);
    }
    if (tries.present) {
      map['tries'] = Variable<int>(tries.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<String>(confidence.value);
    }
    if (userDifficulty.present) {
      map['user_difficulty'] = Variable<int>(userDifficulty.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('track: $track, ')
          ..write('contentKey: $contentKey, ')
          ..write('at: $at, ')
          ..write('kind: $kind, ')
          ..write('accuracy: $accuracy, ')
          ..write('hintsUsed: $hintsUsed, ')
          ..write('tries: $tries, ')
          ..write('durationMs: $durationMs, ')
          ..write('confidence: $confidence, ')
          ..write('userDifficulty: $userDifficulty')
          ..write(')'))
        .toString();
  }
}

class $ShababProgressTable extends ShababProgress
    with TableInfo<$ShababProgressTable, ShababProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShababProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<String> videoId = GeneratedColumn<String>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionSecMeta = const VerificationMeta(
    'positionSec',
  );
  @override
  late final GeneratedColumn<int> positionSec = GeneratedColumn<int>(
    'position_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _durationSecMeta = const VerificationMeta(
    'durationSec',
  );
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
    'duration_sec',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bookmarkedMeta = const VerificationMeta(
    'bookmarked',
  );
  @override
  late final GeneratedColumn<bool> bookmarked = GeneratedColumn<bool>(
    'bookmarked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("bookmarked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  @override
  List<GeneratedColumn> get $columns => [
    videoId,
    positionSec,
    durationSec,
    bookmarked,
    note,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shabab_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShababProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_videoIdMeta);
    }
    if (data.containsKey('position_sec')) {
      context.handle(
        _positionSecMeta,
        positionSec.isAcceptableOrUnknown(
          data['position_sec']!,
          _positionSecMeta,
        ),
      );
    }
    if (data.containsKey('duration_sec')) {
      context.handle(
        _durationSecMeta,
        durationSec.isAcceptableOrUnknown(
          data['duration_sec']!,
          _durationSecMeta,
        ),
      );
    }
    if (data.containsKey('bookmarked')) {
      context.handle(
        _bookmarkedMeta,
        bookmarked.isAcceptableOrUnknown(data['bookmarked']!, _bookmarkedMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {videoId};
  @override
  ShababProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShababProgressData(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_id'],
      )!,
      positionSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_sec'],
      )!,
      durationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_sec'],
      ),
      bookmarked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}bookmarked'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ShababProgressTable createAlias(String alias) {
    return $ShababProgressTable(attachedDatabase, alias);
  }
}

class ShababProgressData extends DataClass
    implements Insertable<ShababProgressData> {
  final String videoId;
  final int positionSec;
  final int? durationSec;
  final bool bookmarked;
  final String? note;
  final DateTime updatedAt;
  const ShababProgressData({
    required this.videoId,
    required this.positionSec,
    this.durationSec,
    required this.bookmarked,
    this.note,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['video_id'] = Variable<String>(videoId);
    map['position_sec'] = Variable<int>(positionSec);
    if (!nullToAbsent || durationSec != null) {
      map['duration_sec'] = Variable<int>(durationSec);
    }
    map['bookmarked'] = Variable<bool>(bookmarked);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ShababProgressCompanion toCompanion(bool nullToAbsent) {
    return ShababProgressCompanion(
      videoId: Value(videoId),
      positionSec: Value(positionSec),
      durationSec: durationSec == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSec),
      bookmarked: Value(bookmarked),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      updatedAt: Value(updatedAt),
    );
  }

  factory ShababProgressData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShababProgressData(
      videoId: serializer.fromJson<String>(json['videoId']),
      positionSec: serializer.fromJson<int>(json['positionSec']),
      durationSec: serializer.fromJson<int?>(json['durationSec']),
      bookmarked: serializer.fromJson<bool>(json['bookmarked']),
      note: serializer.fromJson<String?>(json['note']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'videoId': serializer.toJson<String>(videoId),
      'positionSec': serializer.toJson<int>(positionSec),
      'durationSec': serializer.toJson<int?>(durationSec),
      'bookmarked': serializer.toJson<bool>(bookmarked),
      'note': serializer.toJson<String?>(note),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ShababProgressData copyWith({
    String? videoId,
    int? positionSec,
    Value<int?> durationSec = const Value.absent(),
    bool? bookmarked,
    Value<String?> note = const Value.absent(),
    DateTime? updatedAt,
  }) => ShababProgressData(
    videoId: videoId ?? this.videoId,
    positionSec: positionSec ?? this.positionSec,
    durationSec: durationSec.present ? durationSec.value : this.durationSec,
    bookmarked: bookmarked ?? this.bookmarked,
    note: note.present ? note.value : this.note,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ShababProgressData copyWithCompanion(ShababProgressCompanion data) {
    return ShababProgressData(
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      positionSec: data.positionSec.present
          ? data.positionSec.value
          : this.positionSec,
      durationSec: data.durationSec.present
          ? data.durationSec.value
          : this.durationSec,
      bookmarked: data.bookmarked.present
          ? data.bookmarked.value
          : this.bookmarked,
      note: data.note.present ? data.note.value : this.note,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShababProgressData(')
          ..write('videoId: $videoId, ')
          ..write('positionSec: $positionSec, ')
          ..write('durationSec: $durationSec, ')
          ..write('bookmarked: $bookmarked, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    videoId,
    positionSec,
    durationSec,
    bookmarked,
    note,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShababProgressData &&
          other.videoId == this.videoId &&
          other.positionSec == this.positionSec &&
          other.durationSec == this.durationSec &&
          other.bookmarked == this.bookmarked &&
          other.note == this.note &&
          other.updatedAt == this.updatedAt);
}

class ShababProgressCompanion extends UpdateCompanion<ShababProgressData> {
  final Value<String> videoId;
  final Value<int> positionSec;
  final Value<int?> durationSec;
  final Value<bool> bookmarked;
  final Value<String?> note;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ShababProgressCompanion({
    this.videoId = const Value.absent(),
    this.positionSec = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.bookmarked = const Value.absent(),
    this.note = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShababProgressCompanion.insert({
    required String videoId,
    this.positionSec = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.bookmarked = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : videoId = Value(videoId),
       updatedAt = Value(updatedAt);
  static Insertable<ShababProgressData> custom({
    Expression<String>? videoId,
    Expression<int>? positionSec,
    Expression<int>? durationSec,
    Expression<bool>? bookmarked,
    Expression<String>? note,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (videoId != null) 'video_id': videoId,
      if (positionSec != null) 'position_sec': positionSec,
      if (durationSec != null) 'duration_sec': durationSec,
      if (bookmarked != null) 'bookmarked': bookmarked,
      if (note != null) 'note': note,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShababProgressCompanion copyWith({
    Value<String>? videoId,
    Value<int>? positionSec,
    Value<int?>? durationSec,
    Value<bool>? bookmarked,
    Value<String?>? note,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ShababProgressCompanion(
      videoId: videoId ?? this.videoId,
      positionSec: positionSec ?? this.positionSec,
      durationSec: durationSec ?? this.durationSec,
      bookmarked: bookmarked ?? this.bookmarked,
      note: note ?? this.note,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (videoId.present) {
      map['video_id'] = Variable<String>(videoId.value);
    }
    if (positionSec.present) {
      map['position_sec'] = Variable<int>(positionSec.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (bookmarked.present) {
      map['bookmarked'] = Variable<bool>(bookmarked.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShababProgressCompanion(')
          ..write('videoId: $videoId, ')
          ..write('positionSec: $positionSec, ')
          ..write('durationSec: $durationSec, ')
          ..write('bookmarked: $bookmarked, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $UserPlansTable userPlans = $UserPlansTable(this);
  late final $SrsItemsTable srsItems = $SrsItemsTable(this);
  late final $ReviewLogsTable reviewLogs = $ReviewLogsTable(this);
  late final $DailySessionsTable dailySessions = $DailySessionsTable(this);
  late final $AchievementsTable achievements = $AchievementsTable(this);
  late final $StreakStateTable streakState = $StreakStateTable(this);
  late final $DuaSelectionsTable duaSelections = $DuaSelectionsTable(this);
  late final $DownloadStateTable downloadState = $DownloadStateTable(this);
  late final $ContentPacksTable contentPacks = $ContentPacksTable(this);
  late final $BookmarksTable bookmarks = $BookmarksTable(this);
  late final $TasbihSessionsTable tasbihSessions = $TasbihSessionsTable(this);
  late final $LibraryDownloadsTable libraryDownloads = $LibraryDownloadsTable(
    this,
  );
  late final $ProgrammesTable programmes = $ProgrammesTable(this);
  late final $ProgrammeTracksTable programmeTracks = $ProgrammeTracksTable(
    this,
  );
  late final $ProgrammeItemsTable programmeItems = $ProgrammeItemsTable(this);
  late final $ItemAttemptsTable itemAttempts = $ItemAttemptsTable(this);
  late final $ShababProgressTable shababProgress = $ShababProgressTable(this);
  late final Index srsItemsStatusDue = Index(
    'srs_items_status_due',
    'CREATE INDEX srs_items_status_due ON srs_items (status, due_date)',
  );
  late final Index reviewLogsItem = Index(
    'review_logs_item',
    'CREATE INDEX review_logs_item ON review_logs (item_id)',
  );
  late final Index programmeItemsProg = Index(
    'programme_items_prog',
    'CREATE INDEX programme_items_prog ON programme_items (programme_id, position)',
  );
  late final Index itemAttemptsKey = Index(
    'item_attempts_key',
    'CREATE INDEX item_attempts_key ON item_attempts (content_key, at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    userPlans,
    srsItems,
    reviewLogs,
    dailySessions,
    achievements,
    streakState,
    duaSelections,
    downloadState,
    contentPacks,
    bookmarks,
    tasbihSessions,
    libraryDownloads,
    programmes,
    programmeTracks,
    programmeItems,
    itemAttempts,
    shababProgress,
    srsItemsStatusDue,
    reviewLogsItem,
    programmeItemsProg,
    itemAttemptsKey,
  ];
}

typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> avatarEmoji,
      required DateTime createdAt,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> avatarEmoji,
      Value<DateTime> createdAt,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarEmoji => $composableBuilder(
    column: $table.avatarEmoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarEmoji => $composableBuilder(
    column: $table.avatarEmoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get avatarEmoji => $composableBuilder(
    column: $table.avatarEmoji,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> avatarEmoji = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                name: name,
                avatarEmoji: avatarEmoji,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> avatarEmoji = const Value.absent(),
                required DateTime createdAt,
              }) => UserProfilesCompanion.insert(
                id: id,
                name: name,
                avatarEmoji: avatarEmoji,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$UserPlansTableCreateCompanionBuilder =
    UserPlansCompanion Function({
      Value<int> id,
      required String scope,
      Value<String?> quranSelectionType,
      Value<String?> quranSelectionJson,
      Value<String> direction,
      required int dailyMinutes,
      Value<String> reciter,
      Value<int> weeklyGoal,
      required DateTime createdAt,
    });
typedef $$UserPlansTableUpdateCompanionBuilder =
    UserPlansCompanion Function({
      Value<int> id,
      Value<String> scope,
      Value<String?> quranSelectionType,
      Value<String?> quranSelectionJson,
      Value<String> direction,
      Value<int> dailyMinutes,
      Value<String> reciter,
      Value<int> weeklyGoal,
      Value<DateTime> createdAt,
    });

class $$UserPlansTableFilterComposer
    extends Composer<_$AppDatabase, $UserPlansTable> {
  $$UserPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quranSelectionType => $composableBuilder(
    column: $table.quranSelectionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quranSelectionJson => $composableBuilder(
    column: $table.quranSelectionJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyMinutes => $composableBuilder(
    column: $table.dailyMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reciter => $composableBuilder(
    column: $table.reciter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyGoal => $composableBuilder(
    column: $table.weeklyGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $UserPlansTable> {
  $$UserPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quranSelectionType => $composableBuilder(
    column: $table.quranSelectionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quranSelectionJson => $composableBuilder(
    column: $table.quranSelectionJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyMinutes => $composableBuilder(
    column: $table.dailyMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reciter => $composableBuilder(
    column: $table.reciter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyGoal => $composableBuilder(
    column: $table.weeklyGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserPlansTable> {
  $$UserPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get quranSelectionType => $composableBuilder(
    column: $table.quranSelectionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quranSelectionJson => $composableBuilder(
    column: $table.quranSelectionJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<int> get dailyMinutes => $composableBuilder(
    column: $table.dailyMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reciter =>
      $composableBuilder(column: $table.reciter, builder: (column) => column);

  GeneratedColumn<int> get weeklyGoal => $composableBuilder(
    column: $table.weeklyGoal,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$UserPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserPlansTable,
          UserPlan,
          $$UserPlansTableFilterComposer,
          $$UserPlansTableOrderingComposer,
          $$UserPlansTableAnnotationComposer,
          $$UserPlansTableCreateCompanionBuilder,
          $$UserPlansTableUpdateCompanionBuilder,
          (UserPlan, BaseReferences<_$AppDatabase, $UserPlansTable, UserPlan>),
          UserPlan,
          PrefetchHooks Function()
        > {
  $$UserPlansTableTableManager(_$AppDatabase db, $UserPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> scope = const Value.absent(),
                Value<String?> quranSelectionType = const Value.absent(),
                Value<String?> quranSelectionJson = const Value.absent(),
                Value<String> direction = const Value.absent(),
                Value<int> dailyMinutes = const Value.absent(),
                Value<String> reciter = const Value.absent(),
                Value<int> weeklyGoal = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => UserPlansCompanion(
                id: id,
                scope: scope,
                quranSelectionType: quranSelectionType,
                quranSelectionJson: quranSelectionJson,
                direction: direction,
                dailyMinutes: dailyMinutes,
                reciter: reciter,
                weeklyGoal: weeklyGoal,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String scope,
                Value<String?> quranSelectionType = const Value.absent(),
                Value<String?> quranSelectionJson = const Value.absent(),
                Value<String> direction = const Value.absent(),
                required int dailyMinutes,
                Value<String> reciter = const Value.absent(),
                Value<int> weeklyGoal = const Value.absent(),
                required DateTime createdAt,
              }) => UserPlansCompanion.insert(
                id: id,
                scope: scope,
                quranSelectionType: quranSelectionType,
                quranSelectionJson: quranSelectionJson,
                direction: direction,
                dailyMinutes: dailyMinutes,
                reciter: reciter,
                weeklyGoal: weeklyGoal,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserPlansTable,
      UserPlan,
      $$UserPlansTableFilterComposer,
      $$UserPlansTableOrderingComposer,
      $$UserPlansTableAnnotationComposer,
      $$UserPlansTableCreateCompanionBuilder,
      $$UserPlansTableUpdateCompanionBuilder,
      (UserPlan, BaseReferences<_$AppDatabase, $UserPlansTable, UserPlan>),
      UserPlan,
      PrefetchHooks Function()
    >;
typedef $$SrsItemsTableCreateCompanionBuilder =
    SrsItemsCompanion Function({
      Value<int> id,
      required String contentType,
      required String contentKey,
      required int orderIndex,
      required int wordCount,
      Value<String> status,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<int> learningStep,
      Value<DateTime?> dueDate,
      Value<DateTime?> introducedAt,
    });
typedef $$SrsItemsTableUpdateCompanionBuilder =
    SrsItemsCompanion Function({
      Value<int> id,
      Value<String> contentType,
      Value<String> contentKey,
      Value<int> orderIndex,
      Value<int> wordCount,
      Value<String> status,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<int> learningStep,
      Value<DateTime?> dueDate,
      Value<DateTime?> introducedAt,
    });

final class $$SrsItemsTableReferences
    extends BaseReferences<_$AppDatabase, $SrsItemsTable, SrsItem> {
  $$SrsItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ReviewLogsTable, List<ReviewLog>>
  _reviewLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reviewLogs,
    aliasName: 'srs_items__id__review_logs__item_id',
  );

  $$ReviewLogsTableProcessedTableManager get reviewLogsRefs {
    final manager = $$ReviewLogsTableTableManager(
      $_db,
      $_db.reviewLogs,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_reviewLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SrsItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SrsItemsTable> {
  $$SrsItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wordCount => $composableBuilder(
    column: $table.wordCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get learningStep => $composableBuilder(
    column: $table.learningStep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get introducedAt => $composableBuilder(
    column: $table.introducedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> reviewLogsRefs(
    Expression<bool> Function($$ReviewLogsTableFilterComposer f) f,
  ) {
    final $$ReviewLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewLogs,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewLogsTableFilterComposer(
            $db: $db,
            $table: $db.reviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SrsItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SrsItemsTable> {
  $$SrsItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wordCount => $composableBuilder(
    column: $table.wordCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get learningStep => $composableBuilder(
    column: $table.learningStep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get introducedAt => $composableBuilder(
    column: $table.introducedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SrsItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SrsItemsTable> {
  $$SrsItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wordCount =>
      $composableBuilder(column: $table.wordCount, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get learningStep => $composableBuilder(
    column: $table.learningStep,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<DateTime> get introducedAt => $composableBuilder(
    column: $table.introducedAt,
    builder: (column) => column,
  );

  Expression<T> reviewLogsRefs<T extends Object>(
    Expression<T> Function($$ReviewLogsTableAnnotationComposer a) f,
  ) {
    final $$ReviewLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewLogs,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.reviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SrsItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SrsItemsTable,
          SrsItem,
          $$SrsItemsTableFilterComposer,
          $$SrsItemsTableOrderingComposer,
          $$SrsItemsTableAnnotationComposer,
          $$SrsItemsTableCreateCompanionBuilder,
          $$SrsItemsTableUpdateCompanionBuilder,
          (SrsItem, $$SrsItemsTableReferences),
          SrsItem,
          PrefetchHooks Function({bool reviewLogsRefs})
        > {
  $$SrsItemsTableTableManager(_$AppDatabase db, $SrsItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SrsItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SrsItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SrsItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> contentType = const Value.absent(),
                Value<String> contentKey = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> wordCount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<int> learningStep = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<DateTime?> introducedAt = const Value.absent(),
              }) => SrsItemsCompanion(
                id: id,
                contentType: contentType,
                contentKey: contentKey,
                orderIndex: orderIndex,
                wordCount: wordCount,
                status: status,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                repetitions: repetitions,
                learningStep: learningStep,
                dueDate: dueDate,
                introducedAt: introducedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String contentType,
                required String contentKey,
                required int orderIndex,
                required int wordCount,
                Value<String> status = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<int> learningStep = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<DateTime?> introducedAt = const Value.absent(),
              }) => SrsItemsCompanion.insert(
                id: id,
                contentType: contentType,
                contentKey: contentKey,
                orderIndex: orderIndex,
                wordCount: wordCount,
                status: status,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                repetitions: repetitions,
                learningStep: learningStep,
                dueDate: dueDate,
                introducedAt: introducedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SrsItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reviewLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (reviewLogsRefs) db.reviewLogs],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (reviewLogsRefs)
                    await $_getPrefetchedData<
                      SrsItem,
                      $SrsItemsTable,
                      ReviewLog
                    >(
                      currentTable: table,
                      referencedTable: $$SrsItemsTableReferences
                          ._reviewLogsRefsTable(db),
                      managerFromTypedResult: (p0) => $$SrsItemsTableReferences(
                        db,
                        table,
                        p0,
                      ).reviewLogsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.itemId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SrsItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SrsItemsTable,
      SrsItem,
      $$SrsItemsTableFilterComposer,
      $$SrsItemsTableOrderingComposer,
      $$SrsItemsTableAnnotationComposer,
      $$SrsItemsTableCreateCompanionBuilder,
      $$SrsItemsTableUpdateCompanionBuilder,
      (SrsItem, $$SrsItemsTableReferences),
      SrsItem,
      PrefetchHooks Function({bool reviewLogsRefs})
    >;
typedef $$ReviewLogsTableCreateCompanionBuilder =
    ReviewLogsCompanion Function({
      Value<int> id,
      required int itemId,
      required DateTime reviewedAt,
      required int grade,
      required int intervalBefore,
      required int intervalAfter,
    });
typedef $$ReviewLogsTableUpdateCompanionBuilder =
    ReviewLogsCompanion Function({
      Value<int> id,
      Value<int> itemId,
      Value<DateTime> reviewedAt,
      Value<int> grade,
      Value<int> intervalBefore,
      Value<int> intervalAfter,
    });

final class $$ReviewLogsTableReferences
    extends BaseReferences<_$AppDatabase, $ReviewLogsTable, ReviewLog> {
  $$ReviewLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SrsItemsTable _itemIdTable(_$AppDatabase db) =>
      db.srsItems.createAlias('review_logs__item_id__srs_items__id');

  $$SrsItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$SrsItemsTableTableManager(
      $_db,
      $_db.srsItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReviewLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ReviewLogsTable> {
  $$ReviewLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalBefore => $composableBuilder(
    column: $table.intervalBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalAfter => $composableBuilder(
    column: $table.intervalAfter,
    builder: (column) => ColumnFilters(column),
  );

  $$SrsItemsTableFilterComposer get itemId {
    final $$SrsItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.srsItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SrsItemsTableFilterComposer(
            $db: $db,
            $table: $db.srsItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReviewLogsTable> {
  $$ReviewLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalBefore => $composableBuilder(
    column: $table.intervalBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalAfter => $composableBuilder(
    column: $table.intervalAfter,
    builder: (column) => ColumnOrderings(column),
  );

  $$SrsItemsTableOrderingComposer get itemId {
    final $$SrsItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.srsItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SrsItemsTableOrderingComposer(
            $db: $db,
            $table: $db.srsItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReviewLogsTable> {
  $$ReviewLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<int> get intervalBefore => $composableBuilder(
    column: $table.intervalBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalAfter => $composableBuilder(
    column: $table.intervalAfter,
    builder: (column) => column,
  );

  $$SrsItemsTableAnnotationComposer get itemId {
    final $$SrsItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.srsItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SrsItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.srsItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReviewLogsTable,
          ReviewLog,
          $$ReviewLogsTableFilterComposer,
          $$ReviewLogsTableOrderingComposer,
          $$ReviewLogsTableAnnotationComposer,
          $$ReviewLogsTableCreateCompanionBuilder,
          $$ReviewLogsTableUpdateCompanionBuilder,
          (ReviewLog, $$ReviewLogsTableReferences),
          ReviewLog,
          PrefetchHooks Function({bool itemId})
        > {
  $$ReviewLogsTableTableManager(_$AppDatabase db, $ReviewLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<DateTime> reviewedAt = const Value.absent(),
                Value<int> grade = const Value.absent(),
                Value<int> intervalBefore = const Value.absent(),
                Value<int> intervalAfter = const Value.absent(),
              }) => ReviewLogsCompanion(
                id: id,
                itemId: itemId,
                reviewedAt: reviewedAt,
                grade: grade,
                intervalBefore: intervalBefore,
                intervalAfter: intervalAfter,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required DateTime reviewedAt,
                required int grade,
                required int intervalBefore,
                required int intervalAfter,
              }) => ReviewLogsCompanion.insert(
                id: id,
                itemId: itemId,
                reviewedAt: reviewedAt,
                grade: grade,
                intervalBefore: intervalBefore,
                intervalAfter: intervalAfter,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReviewLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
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
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.itemId,
                                referencedTable: $$ReviewLogsTableReferences
                                    ._itemIdTable(db),
                                referencedColumn: $$ReviewLogsTableReferences
                                    ._itemIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$ReviewLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReviewLogsTable,
      ReviewLog,
      $$ReviewLogsTableFilterComposer,
      $$ReviewLogsTableOrderingComposer,
      $$ReviewLogsTableAnnotationComposer,
      $$ReviewLogsTableCreateCompanionBuilder,
      $$ReviewLogsTableUpdateCompanionBuilder,
      (ReviewLog, $$ReviewLogsTableReferences),
      ReviewLog,
      PrefetchHooks Function({bool itemId})
    >;
typedef $$DailySessionsTableCreateCompanionBuilder =
    DailySessionsCompanion Function({
      required String day,
      required int newItemsPlanned,
      Value<int> newItemsDone,
      required int reviewsPlanned,
      Value<int> reviewsDone,
      Value<bool> completed,
      Value<int> rowid,
    });
typedef $$DailySessionsTableUpdateCompanionBuilder =
    DailySessionsCompanion Function({
      Value<String> day,
      Value<int> newItemsPlanned,
      Value<int> newItemsDone,
      Value<int> reviewsPlanned,
      Value<int> reviewsDone,
      Value<bool> completed,
      Value<int> rowid,
    });

class $$DailySessionsTableFilterComposer
    extends Composer<_$AppDatabase, $DailySessionsTable> {
  $$DailySessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get newItemsPlanned => $composableBuilder(
    column: $table.newItemsPlanned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get newItemsDone => $composableBuilder(
    column: $table.newItemsDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewsPlanned => $composableBuilder(
    column: $table.reviewsPlanned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewsDone => $composableBuilder(
    column: $table.reviewsDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailySessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailySessionsTable> {
  $$DailySessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get newItemsPlanned => $composableBuilder(
    column: $table.newItemsPlanned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get newItemsDone => $composableBuilder(
    column: $table.newItemsDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewsPlanned => $composableBuilder(
    column: $table.reviewsPlanned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewsDone => $composableBuilder(
    column: $table.reviewsDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailySessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailySessionsTable> {
  $$DailySessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get newItemsPlanned => $composableBuilder(
    column: $table.newItemsPlanned,
    builder: (column) => column,
  );

  GeneratedColumn<int> get newItemsDone => $composableBuilder(
    column: $table.newItemsDone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reviewsPlanned => $composableBuilder(
    column: $table.reviewsPlanned,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reviewsDone => $composableBuilder(
    column: $table.reviewsDone,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);
}

class $$DailySessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailySessionsTable,
          DailySession,
          $$DailySessionsTableFilterComposer,
          $$DailySessionsTableOrderingComposer,
          $$DailySessionsTableAnnotationComposer,
          $$DailySessionsTableCreateCompanionBuilder,
          $$DailySessionsTableUpdateCompanionBuilder,
          (
            DailySession,
            BaseReferences<_$AppDatabase, $DailySessionsTable, DailySession>,
          ),
          DailySession,
          PrefetchHooks Function()
        > {
  $$DailySessionsTableTableManager(_$AppDatabase db, $DailySessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailySessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailySessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailySessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<int> newItemsPlanned = const Value.absent(),
                Value<int> newItemsDone = const Value.absent(),
                Value<int> reviewsPlanned = const Value.absent(),
                Value<int> reviewsDone = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailySessionsCompanion(
                day: day,
                newItemsPlanned: newItemsPlanned,
                newItemsDone: newItemsDone,
                reviewsPlanned: reviewsPlanned,
                reviewsDone: reviewsDone,
                completed: completed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String day,
                required int newItemsPlanned,
                Value<int> newItemsDone = const Value.absent(),
                required int reviewsPlanned,
                Value<int> reviewsDone = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailySessionsCompanion.insert(
                day: day,
                newItemsPlanned: newItemsPlanned,
                newItemsDone: newItemsDone,
                reviewsPlanned: reviewsPlanned,
                reviewsDone: reviewsDone,
                completed: completed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailySessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailySessionsTable,
      DailySession,
      $$DailySessionsTableFilterComposer,
      $$DailySessionsTableOrderingComposer,
      $$DailySessionsTableAnnotationComposer,
      $$DailySessionsTableCreateCompanionBuilder,
      $$DailySessionsTableUpdateCompanionBuilder,
      (
        DailySession,
        BaseReferences<_$AppDatabase, $DailySessionsTable, DailySession>,
      ),
      DailySession,
      PrefetchHooks Function()
    >;
typedef $$AchievementsTableCreateCompanionBuilder =
    AchievementsCompanion Function({
      required String achievementId,
      required DateTime unlockedAt,
      Value<int> rowid,
    });
typedef $$AchievementsTableUpdateCompanionBuilder =
    AchievementsCompanion Function({
      Value<String> achievementId,
      Value<DateTime> unlockedAt,
      Value<int> rowid,
    });

class $$AchievementsTableFilterComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AchievementsTableOrderingComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AchievementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );
}

class $$AchievementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AchievementsTable,
          Achievement,
          $$AchievementsTableFilterComposer,
          $$AchievementsTableOrderingComposer,
          $$AchievementsTableAnnotationComposer,
          $$AchievementsTableCreateCompanionBuilder,
          $$AchievementsTableUpdateCompanionBuilder,
          (
            Achievement,
            BaseReferences<_$AppDatabase, $AchievementsTable, Achievement>,
          ),
          Achievement,
          PrefetchHooks Function()
        > {
  $$AchievementsTableTableManager(_$AppDatabase db, $AchievementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AchievementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AchievementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AchievementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> achievementId = const Value.absent(),
                Value<DateTime> unlockedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AchievementsCompanion(
                achievementId: achievementId,
                unlockedAt: unlockedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String achievementId,
                required DateTime unlockedAt,
                Value<int> rowid = const Value.absent(),
              }) => AchievementsCompanion.insert(
                achievementId: achievementId,
                unlockedAt: unlockedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AchievementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AchievementsTable,
      Achievement,
      $$AchievementsTableFilterComposer,
      $$AchievementsTableOrderingComposer,
      $$AchievementsTableAnnotationComposer,
      $$AchievementsTableCreateCompanionBuilder,
      $$AchievementsTableUpdateCompanionBuilder,
      (
        Achievement,
        BaseReferences<_$AppDatabase, $AchievementsTable, Achievement>,
      ),
      Achievement,
      PrefetchHooks Function()
    >;
typedef $$StreakStateTableCreateCompanionBuilder =
    StreakStateCompanion Function({
      Value<int> id,
      Value<int> currentStreak,
      Value<int> longestStreak,
      Value<int> freezeTokens,
      Value<DateTime?> lastCompletedDay,
    });
typedef $$StreakStateTableUpdateCompanionBuilder =
    StreakStateCompanion Function({
      Value<int> id,
      Value<int> currentStreak,
      Value<int> longestStreak,
      Value<int> freezeTokens,
      Value<DateTime?> lastCompletedDay,
    });

class $$StreakStateTableFilterComposer
    extends Composer<_$AppDatabase, $StreakStateTable> {
  $$StreakStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freezeTokens => $composableBuilder(
    column: $table.freezeTokens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCompletedDay => $composableBuilder(
    column: $table.lastCompletedDay,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StreakStateTableOrderingComposer
    extends Composer<_$AppDatabase, $StreakStateTable> {
  $$StreakStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freezeTokens => $composableBuilder(
    column: $table.freezeTokens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCompletedDay => $composableBuilder(
    column: $table.lastCompletedDay,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StreakStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreakStateTable> {
  $$StreakStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => column,
  );

  GeneratedColumn<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => column,
  );

  GeneratedColumn<int> get freezeTokens => $composableBuilder(
    column: $table.freezeTokens,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCompletedDay => $composableBuilder(
    column: $table.lastCompletedDay,
    builder: (column) => column,
  );
}

class $$StreakStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StreakStateTable,
          StreakStateData,
          $$StreakStateTableFilterComposer,
          $$StreakStateTableOrderingComposer,
          $$StreakStateTableAnnotationComposer,
          $$StreakStateTableCreateCompanionBuilder,
          $$StreakStateTableUpdateCompanionBuilder,
          (
            StreakStateData,
            BaseReferences<_$AppDatabase, $StreakStateTable, StreakStateData>,
          ),
          StreakStateData,
          PrefetchHooks Function()
        > {
  $$StreakStateTableTableManager(_$AppDatabase db, $StreakStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreakStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StreakStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StreakStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<int> longestStreak = const Value.absent(),
                Value<int> freezeTokens = const Value.absent(),
                Value<DateTime?> lastCompletedDay = const Value.absent(),
              }) => StreakStateCompanion(
                id: id,
                currentStreak: currentStreak,
                longestStreak: longestStreak,
                freezeTokens: freezeTokens,
                lastCompletedDay: lastCompletedDay,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<int> longestStreak = const Value.absent(),
                Value<int> freezeTokens = const Value.absent(),
                Value<DateTime?> lastCompletedDay = const Value.absent(),
              }) => StreakStateCompanion.insert(
                id: id,
                currentStreak: currentStreak,
                longestStreak: longestStreak,
                freezeTokens: freezeTokens,
                lastCompletedDay: lastCompletedDay,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StreakStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StreakStateTable,
      StreakStateData,
      $$StreakStateTableFilterComposer,
      $$StreakStateTableOrderingComposer,
      $$StreakStateTableAnnotationComposer,
      $$StreakStateTableCreateCompanionBuilder,
      $$StreakStateTableUpdateCompanionBuilder,
      (
        StreakStateData,
        BaseReferences<_$AppDatabase, $StreakStateTable, StreakStateData>,
      ),
      StreakStateData,
      PrefetchHooks Function()
    >;
typedef $$DuaSelectionsTableCreateCompanionBuilder =
    DuaSelectionsCompanion Function({
      required String duaId,
      required DateTime addedAt,
      Value<int> rowid,
    });
typedef $$DuaSelectionsTableUpdateCompanionBuilder =
    DuaSelectionsCompanion Function({
      Value<String> duaId,
      Value<DateTime> addedAt,
      Value<int> rowid,
    });

class $$DuaSelectionsTableFilterComposer
    extends Composer<_$AppDatabase, $DuaSelectionsTable> {
  $$DuaSelectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get duaId => $composableBuilder(
    column: $table.duaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DuaSelectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DuaSelectionsTable> {
  $$DuaSelectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get duaId => $composableBuilder(
    column: $table.duaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DuaSelectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DuaSelectionsTable> {
  $$DuaSelectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get duaId =>
      $composableBuilder(column: $table.duaId, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$DuaSelectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DuaSelectionsTable,
          DuaSelection,
          $$DuaSelectionsTableFilterComposer,
          $$DuaSelectionsTableOrderingComposer,
          $$DuaSelectionsTableAnnotationComposer,
          $$DuaSelectionsTableCreateCompanionBuilder,
          $$DuaSelectionsTableUpdateCompanionBuilder,
          (
            DuaSelection,
            BaseReferences<_$AppDatabase, $DuaSelectionsTable, DuaSelection>,
          ),
          DuaSelection,
          PrefetchHooks Function()
        > {
  $$DuaSelectionsTableTableManager(_$AppDatabase db, $DuaSelectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DuaSelectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DuaSelectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DuaSelectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> duaId = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DuaSelectionsCompanion(
                duaId: duaId,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String duaId,
                required DateTime addedAt,
                Value<int> rowid = const Value.absent(),
              }) => DuaSelectionsCompanion.insert(
                duaId: duaId,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DuaSelectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DuaSelectionsTable,
      DuaSelection,
      $$DuaSelectionsTableFilterComposer,
      $$DuaSelectionsTableOrderingComposer,
      $$DuaSelectionsTableAnnotationComposer,
      $$DuaSelectionsTableCreateCompanionBuilder,
      $$DuaSelectionsTableUpdateCompanionBuilder,
      (
        DuaSelection,
        BaseReferences<_$AppDatabase, $DuaSelectionsTable, DuaSelection>,
      ),
      DuaSelection,
      PrefetchHooks Function()
    >;
typedef $$DownloadStateTableCreateCompanionBuilder =
    DownloadStateCompanion Function({
      Value<int> surahNumber,
      Value<String> status,
      Value<String?> quality,
      Value<String?> reciter,
      Value<double> progress,
      Value<DateTime?> updatedAt,
    });
typedef $$DownloadStateTableUpdateCompanionBuilder =
    DownloadStateCompanion Function({
      Value<int> surahNumber,
      Value<String> status,
      Value<String?> quality,
      Value<String?> reciter,
      Value<double> progress,
      Value<DateTime?> updatedAt,
    });

class $$DownloadStateTableFilterComposer
    extends Composer<_$AppDatabase, $DownloadStateTable> {
  $$DownloadStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get surahNumber => $composableBuilder(
    column: $table.surahNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reciter => $composableBuilder(
    column: $table.reciter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DownloadStateTableOrderingComposer
    extends Composer<_$AppDatabase, $DownloadStateTable> {
  $$DownloadStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get surahNumber => $composableBuilder(
    column: $table.surahNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reciter => $composableBuilder(
    column: $table.reciter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DownloadStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $DownloadStateTable> {
  $$DownloadStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get surahNumber => $composableBuilder(
    column: $table.surahNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<String> get reciter =>
      $composableBuilder(column: $table.reciter, builder: (column) => column);

  GeneratedColumn<double> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DownloadStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DownloadStateTable,
          DownloadStateData,
          $$DownloadStateTableFilterComposer,
          $$DownloadStateTableOrderingComposer,
          $$DownloadStateTableAnnotationComposer,
          $$DownloadStateTableCreateCompanionBuilder,
          $$DownloadStateTableUpdateCompanionBuilder,
          (
            DownloadStateData,
            BaseReferences<
              _$AppDatabase,
              $DownloadStateTable,
              DownloadStateData
            >,
          ),
          DownloadStateData,
          PrefetchHooks Function()
        > {
  $$DownloadStateTableTableManager(_$AppDatabase db, $DownloadStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DownloadStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DownloadStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DownloadStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> surahNumber = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> quality = const Value.absent(),
                Value<String?> reciter = const Value.absent(),
                Value<double> progress = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => DownloadStateCompanion(
                surahNumber: surahNumber,
                status: status,
                quality: quality,
                reciter: reciter,
                progress: progress,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> surahNumber = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> quality = const Value.absent(),
                Value<String?> reciter = const Value.absent(),
                Value<double> progress = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => DownloadStateCompanion.insert(
                surahNumber: surahNumber,
                status: status,
                quality: quality,
                reciter: reciter,
                progress: progress,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DownloadStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DownloadStateTable,
      DownloadStateData,
      $$DownloadStateTableFilterComposer,
      $$DownloadStateTableOrderingComposer,
      $$DownloadStateTableAnnotationComposer,
      $$DownloadStateTableCreateCompanionBuilder,
      $$DownloadStateTableUpdateCompanionBuilder,
      (
        DownloadStateData,
        BaseReferences<_$AppDatabase, $DownloadStateTable, DownloadStateData>,
      ),
      DownloadStateData,
      PrefetchHooks Function()
    >;
typedef $$ContentPacksTableCreateCompanionBuilder =
    ContentPacksCompanion Function({
      Value<int> id,
      required String type,
      required String languageOrCollection,
      required String editionOrCollection,
      Value<String> status,
      Value<double> progress,
      Value<String?> sha256,
      Value<DateTime?> installedAt,
      Value<String?> data,
    });
typedef $$ContentPacksTableUpdateCompanionBuilder =
    ContentPacksCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<String> languageOrCollection,
      Value<String> editionOrCollection,
      Value<String> status,
      Value<double> progress,
      Value<String?> sha256,
      Value<DateTime?> installedAt,
      Value<String?> data,
    });

class $$ContentPacksTableFilterComposer
    extends Composer<_$AppDatabase, $ContentPacksTable> {
  $$ContentPacksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageOrCollection => $composableBuilder(
    column: $table.languageOrCollection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get editionOrCollection => $composableBuilder(
    column: $table.editionOrCollection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContentPacksTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentPacksTable> {
  $$ContentPacksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageOrCollection => $composableBuilder(
    column: $table.languageOrCollection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get editionOrCollection => $composableBuilder(
    column: $table.editionOrCollection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContentPacksTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentPacksTable> {
  $$ContentPacksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get languageOrCollection => $composableBuilder(
    column: $table.languageOrCollection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get editionOrCollection => $composableBuilder(
    column: $table.editionOrCollection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);
}

class $$ContentPacksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContentPacksTable,
          ContentPack,
          $$ContentPacksTableFilterComposer,
          $$ContentPacksTableOrderingComposer,
          $$ContentPacksTableAnnotationComposer,
          $$ContentPacksTableCreateCompanionBuilder,
          $$ContentPacksTableUpdateCompanionBuilder,
          (
            ContentPack,
            BaseReferences<_$AppDatabase, $ContentPacksTable, ContentPack>,
          ),
          ContentPack,
          PrefetchHooks Function()
        > {
  $$ContentPacksTableTableManager(_$AppDatabase db, $ContentPacksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentPacksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentPacksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentPacksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> languageOrCollection = const Value.absent(),
                Value<String> editionOrCollection = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double> progress = const Value.absent(),
                Value<String?> sha256 = const Value.absent(),
                Value<DateTime?> installedAt = const Value.absent(),
                Value<String?> data = const Value.absent(),
              }) => ContentPacksCompanion(
                id: id,
                type: type,
                languageOrCollection: languageOrCollection,
                editionOrCollection: editionOrCollection,
                status: status,
                progress: progress,
                sha256: sha256,
                installedAt: installedAt,
                data: data,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                required String languageOrCollection,
                required String editionOrCollection,
                Value<String> status = const Value.absent(),
                Value<double> progress = const Value.absent(),
                Value<String?> sha256 = const Value.absent(),
                Value<DateTime?> installedAt = const Value.absent(),
                Value<String?> data = const Value.absent(),
              }) => ContentPacksCompanion.insert(
                id: id,
                type: type,
                languageOrCollection: languageOrCollection,
                editionOrCollection: editionOrCollection,
                status: status,
                progress: progress,
                sha256: sha256,
                installedAt: installedAt,
                data: data,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentPacksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContentPacksTable,
      ContentPack,
      $$ContentPacksTableFilterComposer,
      $$ContentPacksTableOrderingComposer,
      $$ContentPacksTableAnnotationComposer,
      $$ContentPacksTableCreateCompanionBuilder,
      $$ContentPacksTableUpdateCompanionBuilder,
      (
        ContentPack,
        BaseReferences<_$AppDatabase, $ContentPacksTable, ContentPack>,
      ),
      ContentPack,
      PrefetchHooks Function()
    >;
typedef $$BookmarksTableCreateCompanionBuilder =
    BookmarksCompanion Function({
      Value<int> id,
      required String contentType,
      required String contentKey,
      required DateTime createdAt,
    });
typedef $$BookmarksTableUpdateCompanionBuilder =
    BookmarksCompanion Function({
      Value<int> id,
      Value<String> contentType,
      Value<String> contentKey,
      Value<DateTime> createdAt,
    });

class $$BookmarksTableFilterComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BookmarksTableOrderingComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BookmarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BookmarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BookmarksTable,
          Bookmark,
          $$BookmarksTableFilterComposer,
          $$BookmarksTableOrderingComposer,
          $$BookmarksTableAnnotationComposer,
          $$BookmarksTableCreateCompanionBuilder,
          $$BookmarksTableUpdateCompanionBuilder,
          (Bookmark, BaseReferences<_$AppDatabase, $BookmarksTable, Bookmark>),
          Bookmark,
          PrefetchHooks Function()
        > {
  $$BookmarksTableTableManager(_$AppDatabase db, $BookmarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> contentType = const Value.absent(),
                Value<String> contentKey = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BookmarksCompanion(
                id: id,
                contentType: contentType,
                contentKey: contentKey,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String contentType,
                required String contentKey,
                required DateTime createdAt,
              }) => BookmarksCompanion.insert(
                id: id,
                contentType: contentType,
                contentKey: contentKey,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BookmarksTable,
      Bookmark,
      $$BookmarksTableFilterComposer,
      $$BookmarksTableOrderingComposer,
      $$BookmarksTableAnnotationComposer,
      $$BookmarksTableCreateCompanionBuilder,
      $$BookmarksTableUpdateCompanionBuilder,
      (Bookmark, BaseReferences<_$AppDatabase, $BookmarksTable, Bookmark>),
      Bookmark,
      PrefetchHooks Function()
    >;
typedef $$TasbihSessionsTableCreateCompanionBuilder =
    TasbihSessionsCompanion Function({
      Value<int> id,
      required String presetLabel,
      required int targetCount,
      required int completedCount,
      required DateTime completedAt,
    });
typedef $$TasbihSessionsTableUpdateCompanionBuilder =
    TasbihSessionsCompanion Function({
      Value<int> id,
      Value<String> presetLabel,
      Value<int> targetCount,
      Value<int> completedCount,
      Value<DateTime> completedAt,
    });

class $$TasbihSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $TasbihSessionsTable> {
  $$TasbihSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get presetLabel => $composableBuilder(
    column: $table.presetLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetCount => $composableBuilder(
    column: $table.targetCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TasbihSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TasbihSessionsTable> {
  $$TasbihSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get presetLabel => $composableBuilder(
    column: $table.presetLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetCount => $composableBuilder(
    column: $table.targetCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TasbihSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasbihSessionsTable> {
  $$TasbihSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get presetLabel => $composableBuilder(
    column: $table.presetLabel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetCount => $composableBuilder(
    column: $table.targetCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$TasbihSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasbihSessionsTable,
          TasbihSession,
          $$TasbihSessionsTableFilterComposer,
          $$TasbihSessionsTableOrderingComposer,
          $$TasbihSessionsTableAnnotationComposer,
          $$TasbihSessionsTableCreateCompanionBuilder,
          $$TasbihSessionsTableUpdateCompanionBuilder,
          (
            TasbihSession,
            BaseReferences<_$AppDatabase, $TasbihSessionsTable, TasbihSession>,
          ),
          TasbihSession,
          PrefetchHooks Function()
        > {
  $$TasbihSessionsTableTableManager(
    _$AppDatabase db,
    $TasbihSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasbihSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasbihSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasbihSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> presetLabel = const Value.absent(),
                Value<int> targetCount = const Value.absent(),
                Value<int> completedCount = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
              }) => TasbihSessionsCompanion(
                id: id,
                presetLabel: presetLabel,
                targetCount: targetCount,
                completedCount: completedCount,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String presetLabel,
                required int targetCount,
                required int completedCount,
                required DateTime completedAt,
              }) => TasbihSessionsCompanion.insert(
                id: id,
                presetLabel: presetLabel,
                targetCount: targetCount,
                completedCount: completedCount,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TasbihSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasbihSessionsTable,
      TasbihSession,
      $$TasbihSessionsTableFilterComposer,
      $$TasbihSessionsTableOrderingComposer,
      $$TasbihSessionsTableAnnotationComposer,
      $$TasbihSessionsTableCreateCompanionBuilder,
      $$TasbihSessionsTableUpdateCompanionBuilder,
      (
        TasbihSession,
        BaseReferences<_$AppDatabase, $TasbihSessionsTable, TasbihSession>,
      ),
      TasbihSession,
      PrefetchHooks Function()
    >;
typedef $$LibraryDownloadsTableCreateCompanionBuilder =
    LibraryDownloadsCompanion Function({
      required String bookId,
      required String path,
      required int sizeBytes,
      required DateTime downloadedAt,
      Value<int> rowid,
    });
typedef $$LibraryDownloadsTableUpdateCompanionBuilder =
    LibraryDownloadsCompanion Function({
      Value<String> bookId,
      Value<String> path,
      Value<int> sizeBytes,
      Value<DateTime> downloadedAt,
      Value<int> rowid,
    });

class $$LibraryDownloadsTableFilterComposer
    extends Composer<_$AppDatabase, $LibraryDownloadsTable> {
  $$LibraryDownloadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LibraryDownloadsTableOrderingComposer
    extends Composer<_$AppDatabase, $LibraryDownloadsTable> {
  $$LibraryDownloadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LibraryDownloadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LibraryDownloadsTable> {
  $$LibraryDownloadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<DateTime> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => column,
  );
}

class $$LibraryDownloadsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LibraryDownloadsTable,
          LibraryDownload,
          $$LibraryDownloadsTableFilterComposer,
          $$LibraryDownloadsTableOrderingComposer,
          $$LibraryDownloadsTableAnnotationComposer,
          $$LibraryDownloadsTableCreateCompanionBuilder,
          $$LibraryDownloadsTableUpdateCompanionBuilder,
          (
            LibraryDownload,
            BaseReferences<
              _$AppDatabase,
              $LibraryDownloadsTable,
              LibraryDownload
            >,
          ),
          LibraryDownload,
          PrefetchHooks Function()
        > {
  $$LibraryDownloadsTableTableManager(
    _$AppDatabase db,
    $LibraryDownloadsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LibraryDownloadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LibraryDownloadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LibraryDownloadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> bookId = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<DateTime> downloadedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LibraryDownloadsCompanion(
                bookId: bookId,
                path: path,
                sizeBytes: sizeBytes,
                downloadedAt: downloadedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String bookId,
                required String path,
                required int sizeBytes,
                required DateTime downloadedAt,
                Value<int> rowid = const Value.absent(),
              }) => LibraryDownloadsCompanion.insert(
                bookId: bookId,
                path: path,
                sizeBytes: sizeBytes,
                downloadedAt: downloadedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LibraryDownloadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LibraryDownloadsTable,
      LibraryDownload,
      $$LibraryDownloadsTableFilterComposer,
      $$LibraryDownloadsTableOrderingComposer,
      $$LibraryDownloadsTableAnnotationComposer,
      $$LibraryDownloadsTableCreateCompanionBuilder,
      $$LibraryDownloadsTableUpdateCompanionBuilder,
      (
        LibraryDownload,
        BaseReferences<_$AppDatabase, $LibraryDownloadsTable, LibraryDownload>,
      ),
      LibraryDownload,
      PrefetchHooks Function()
    >;
typedef $$ProgrammesTableCreateCompanionBuilder =
    ProgrammesCompanion Function({
      Value<int> id,
      required String name,
      required String kind,
      Value<String?> curriculumId,
      Value<String> status,
      Value<int> studyDaysMask,
      Value<int?> minutesPerDay,
      Value<String?> preferredTime,
      required DateTime createdAt,
      Value<DateTime?> completedAt,
      Value<String?> summaryJson,
    });
typedef $$ProgrammesTableUpdateCompanionBuilder =
    ProgrammesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> kind,
      Value<String?> curriculumId,
      Value<String> status,
      Value<int> studyDaysMask,
      Value<int?> minutesPerDay,
      Value<String?> preferredTime,
      Value<DateTime> createdAt,
      Value<DateTime?> completedAt,
      Value<String?> summaryJson,
    });

final class $$ProgrammesTableReferences
    extends BaseReferences<_$AppDatabase, $ProgrammesTable, Programme> {
  $$ProgrammesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProgrammeTracksTable, List<ProgrammeTrack>>
  _programmeTracksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.programmeTracks,
    aliasName: 'programmes__id__programme_tracks__programme_id',
  );

  $$ProgrammeTracksTableProcessedTableManager get programmeTracksRefs {
    final manager = $$ProgrammeTracksTableTableManager(
      $_db,
      $_db.programmeTracks,
    ).filter((f) => f.programmeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _programmeTracksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProgrammeItemsTable, List<ProgrammeItem>>
  _programmeItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.programmeItems,
    aliasName: 'programmes__id__programme_items__programme_id',
  );

  $$ProgrammeItemsTableProcessedTableManager get programmeItemsRefs {
    final manager = $$ProgrammeItemsTableTableManager(
      $_db,
      $_db.programmeItems,
    ).filter((f) => f.programmeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_programmeItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProgrammesTableFilterComposer
    extends Composer<_$AppDatabase, $ProgrammesTable> {
  $$ProgrammesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get curriculumId => $composableBuilder(
    column: $table.curriculumId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get studyDaysMask => $composableBuilder(
    column: $table.studyDaysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutesPerDay => $composableBuilder(
    column: $table.minutesPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredTime => $composableBuilder(
    column: $table.preferredTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryJson => $composableBuilder(
    column: $table.summaryJson,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> programmeTracksRefs(
    Expression<bool> Function($$ProgrammeTracksTableFilterComposer f) f,
  ) {
    final $$ProgrammeTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programmeTracks,
      getReferencedColumn: (t) => t.programmeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammeTracksTableFilterComposer(
            $db: $db,
            $table: $db.programmeTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> programmeItemsRefs(
    Expression<bool> Function($$ProgrammeItemsTableFilterComposer f) f,
  ) {
    final $$ProgrammeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programmeItems,
      getReferencedColumn: (t) => t.programmeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammeItemsTableFilterComposer(
            $db: $db,
            $table: $db.programmeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgrammesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgrammesTable> {
  $$ProgrammesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get curriculumId => $composableBuilder(
    column: $table.curriculumId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get studyDaysMask => $composableBuilder(
    column: $table.studyDaysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutesPerDay => $composableBuilder(
    column: $table.minutesPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredTime => $composableBuilder(
    column: $table.preferredTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryJson => $composableBuilder(
    column: $table.summaryJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProgrammesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgrammesTable> {
  $$ProgrammesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get curriculumId => $composableBuilder(
    column: $table.curriculumId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get studyDaysMask => $composableBuilder(
    column: $table.studyDaysMask,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minutesPerDay => $composableBuilder(
    column: $table.minutesPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredTime => $composableBuilder(
    column: $table.preferredTime,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summaryJson => $composableBuilder(
    column: $table.summaryJson,
    builder: (column) => column,
  );

  Expression<T> programmeTracksRefs<T extends Object>(
    Expression<T> Function($$ProgrammeTracksTableAnnotationComposer a) f,
  ) {
    final $$ProgrammeTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programmeTracks,
      getReferencedColumn: (t) => t.programmeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammeTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.programmeTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> programmeItemsRefs<T extends Object>(
    Expression<T> Function($$ProgrammeItemsTableAnnotationComposer a) f,
  ) {
    final $$ProgrammeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programmeItems,
      getReferencedColumn: (t) => t.programmeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.programmeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgrammesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgrammesTable,
          Programme,
          $$ProgrammesTableFilterComposer,
          $$ProgrammesTableOrderingComposer,
          $$ProgrammesTableAnnotationComposer,
          $$ProgrammesTableCreateCompanionBuilder,
          $$ProgrammesTableUpdateCompanionBuilder,
          (Programme, $$ProgrammesTableReferences),
          Programme,
          PrefetchHooks Function({
            bool programmeTracksRefs,
            bool programmeItemsRefs,
          })
        > {
  $$ProgrammesTableTableManager(_$AppDatabase db, $ProgrammesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgrammesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgrammesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgrammesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> curriculumId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> studyDaysMask = const Value.absent(),
                Value<int?> minutesPerDay = const Value.absent(),
                Value<String?> preferredTime = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> summaryJson = const Value.absent(),
              }) => ProgrammesCompanion(
                id: id,
                name: name,
                kind: kind,
                curriculumId: curriculumId,
                status: status,
                studyDaysMask: studyDaysMask,
                minutesPerDay: minutesPerDay,
                preferredTime: preferredTime,
                createdAt: createdAt,
                completedAt: completedAt,
                summaryJson: summaryJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String kind,
                Value<String?> curriculumId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> studyDaysMask = const Value.absent(),
                Value<int?> minutesPerDay = const Value.absent(),
                Value<String?> preferredTime = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> summaryJson = const Value.absent(),
              }) => ProgrammesCompanion.insert(
                id: id,
                name: name,
                kind: kind,
                curriculumId: curriculumId,
                status: status,
                studyDaysMask: studyDaysMask,
                minutesPerDay: minutesPerDay,
                preferredTime: preferredTime,
                createdAt: createdAt,
                completedAt: completedAt,
                summaryJson: summaryJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProgrammesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({programmeTracksRefs = false, programmeItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (programmeTracksRefs) db.programmeTracks,
                    if (programmeItemsRefs) db.programmeItems,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (programmeTracksRefs)
                        await $_getPrefetchedData<
                          Programme,
                          $ProgrammesTable,
                          ProgrammeTrack
                        >(
                          currentTable: table,
                          referencedTable: $$ProgrammesTableReferences
                              ._programmeTracksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgrammesTableReferences(
                                db,
                                table,
                                p0,
                              ).programmeTracksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.programmeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (programmeItemsRefs)
                        await $_getPrefetchedData<
                          Programme,
                          $ProgrammesTable,
                          ProgrammeItem
                        >(
                          currentTable: table,
                          referencedTable: $$ProgrammesTableReferences
                              ._programmeItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgrammesTableReferences(
                                db,
                                table,
                                p0,
                              ).programmeItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.programmeId == item.id,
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

typedef $$ProgrammesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgrammesTable,
      Programme,
      $$ProgrammesTableFilterComposer,
      $$ProgrammesTableOrderingComposer,
      $$ProgrammesTableAnnotationComposer,
      $$ProgrammesTableCreateCompanionBuilder,
      $$ProgrammesTableUpdateCompanionBuilder,
      (Programme, $$ProgrammesTableReferences),
      Programme,
      PrefetchHooks Function({
        bool programmeTracksRefs,
        bool programmeItemsRefs,
      })
    >;
typedef $$ProgrammeTracksTableCreateCompanionBuilder =
    ProgrammeTracksCompanion Function({
      required int programmeId,
      required String track,
      required int dailyNewTarget,
      Value<bool> paused,
      Value<int> rowid,
    });
typedef $$ProgrammeTracksTableUpdateCompanionBuilder =
    ProgrammeTracksCompanion Function({
      Value<int> programmeId,
      Value<String> track,
      Value<int> dailyNewTarget,
      Value<bool> paused,
      Value<int> rowid,
    });

final class $$ProgrammeTracksTableReferences
    extends
        BaseReferences<_$AppDatabase, $ProgrammeTracksTable, ProgrammeTrack> {
  $$ProgrammeTracksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProgrammesTable _programmeIdTable(_$AppDatabase db) => db.programmes
      .createAlias('programme_tracks__programme_id__programmes__id');

  $$ProgrammesTableProcessedTableManager get programmeId {
    final $_column = $_itemColumn<int>('programme_id')!;

    final manager = $$ProgrammesTableTableManager(
      $_db,
      $_db.programmes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programmeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProgrammeTracksTableFilterComposer
    extends Composer<_$AppDatabase, $ProgrammeTracksTable> {
  $$ProgrammeTracksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyNewTarget => $composableBuilder(
    column: $table.dailyNewTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get paused => $composableBuilder(
    column: $table.paused,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgrammesTableFilterComposer get programmeId {
    final $$ProgrammesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programmeId,
      referencedTable: $db.programmes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammesTableFilterComposer(
            $db: $db,
            $table: $db.programmes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgrammeTracksTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgrammeTracksTable> {
  $$ProgrammeTracksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyNewTarget => $composableBuilder(
    column: $table.dailyNewTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get paused => $composableBuilder(
    column: $table.paused,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgrammesTableOrderingComposer get programmeId {
    final $$ProgrammesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programmeId,
      referencedTable: $db.programmes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammesTableOrderingComposer(
            $db: $db,
            $table: $db.programmes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgrammeTracksTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgrammeTracksTable> {
  $$ProgrammeTracksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get track =>
      $composableBuilder(column: $table.track, builder: (column) => column);

  GeneratedColumn<int> get dailyNewTarget => $composableBuilder(
    column: $table.dailyNewTarget,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get paused =>
      $composableBuilder(column: $table.paused, builder: (column) => column);

  $$ProgrammesTableAnnotationComposer get programmeId {
    final $$ProgrammesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programmeId,
      referencedTable: $db.programmes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammesTableAnnotationComposer(
            $db: $db,
            $table: $db.programmes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgrammeTracksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgrammeTracksTable,
          ProgrammeTrack,
          $$ProgrammeTracksTableFilterComposer,
          $$ProgrammeTracksTableOrderingComposer,
          $$ProgrammeTracksTableAnnotationComposer,
          $$ProgrammeTracksTableCreateCompanionBuilder,
          $$ProgrammeTracksTableUpdateCompanionBuilder,
          (ProgrammeTrack, $$ProgrammeTracksTableReferences),
          ProgrammeTrack,
          PrefetchHooks Function({bool programmeId})
        > {
  $$ProgrammeTracksTableTableManager(
    _$AppDatabase db,
    $ProgrammeTracksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgrammeTracksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgrammeTracksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgrammeTracksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> programmeId = const Value.absent(),
                Value<String> track = const Value.absent(),
                Value<int> dailyNewTarget = const Value.absent(),
                Value<bool> paused = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgrammeTracksCompanion(
                programmeId: programmeId,
                track: track,
                dailyNewTarget: dailyNewTarget,
                paused: paused,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int programmeId,
                required String track,
                required int dailyNewTarget,
                Value<bool> paused = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgrammeTracksCompanion.insert(
                programmeId: programmeId,
                track: track,
                dailyNewTarget: dailyNewTarget,
                paused: paused,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProgrammeTracksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programmeId = false}) {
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
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (programmeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.programmeId,
                                referencedTable:
                                    $$ProgrammeTracksTableReferences
                                        ._programmeIdTable(db),
                                referencedColumn:
                                    $$ProgrammeTracksTableReferences
                                        ._programmeIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ProgrammeTracksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgrammeTracksTable,
      ProgrammeTrack,
      $$ProgrammeTracksTableFilterComposer,
      $$ProgrammeTracksTableOrderingComposer,
      $$ProgrammeTracksTableAnnotationComposer,
      $$ProgrammeTracksTableCreateCompanionBuilder,
      $$ProgrammeTracksTableUpdateCompanionBuilder,
      (ProgrammeTrack, $$ProgrammeTracksTableReferences),
      ProgrammeTrack,
      PrefetchHooks Function({bool programmeId})
    >;
typedef $$ProgrammeItemsTableCreateCompanionBuilder =
    ProgrammeItemsCompanion Function({
      Value<int> id,
      required int programmeId,
      required String track,
      required String contentKey,
      required int position,
      required int workloadUnits,
      Value<String> status,
      required DateTime addedAt,
    });
typedef $$ProgrammeItemsTableUpdateCompanionBuilder =
    ProgrammeItemsCompanion Function({
      Value<int> id,
      Value<int> programmeId,
      Value<String> track,
      Value<String> contentKey,
      Value<int> position,
      Value<int> workloadUnits,
      Value<String> status,
      Value<DateTime> addedAt,
    });

final class $$ProgrammeItemsTableReferences
    extends BaseReferences<_$AppDatabase, $ProgrammeItemsTable, ProgrammeItem> {
  $$ProgrammeItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProgrammesTable _programmeIdTable(_$AppDatabase db) => db.programmes
      .createAlias('programme_items__programme_id__programmes__id');

  $$ProgrammesTableProcessedTableManager get programmeId {
    final $_column = $_itemColumn<int>('programme_id')!;

    final manager = $$ProgrammesTableTableManager(
      $_db,
      $_db.programmes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programmeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProgrammeItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgrammeItemsTable> {
  $$ProgrammeItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workloadUnits => $composableBuilder(
    column: $table.workloadUnits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgrammesTableFilterComposer get programmeId {
    final $$ProgrammesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programmeId,
      referencedTable: $db.programmes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammesTableFilterComposer(
            $db: $db,
            $table: $db.programmes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgrammeItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgrammeItemsTable> {
  $$ProgrammeItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workloadUnits => $composableBuilder(
    column: $table.workloadUnits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgrammesTableOrderingComposer get programmeId {
    final $$ProgrammesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programmeId,
      referencedTable: $db.programmes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammesTableOrderingComposer(
            $db: $db,
            $table: $db.programmes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgrammeItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgrammeItemsTable> {
  $$ProgrammeItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get track =>
      $composableBuilder(column: $table.track, builder: (column) => column);

  GeneratedColumn<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get workloadUnits => $composableBuilder(
    column: $table.workloadUnits,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  $$ProgrammesTableAnnotationComposer get programmeId {
    final $$ProgrammesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programmeId,
      referencedTable: $db.programmes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgrammesTableAnnotationComposer(
            $db: $db,
            $table: $db.programmes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgrammeItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgrammeItemsTable,
          ProgrammeItem,
          $$ProgrammeItemsTableFilterComposer,
          $$ProgrammeItemsTableOrderingComposer,
          $$ProgrammeItemsTableAnnotationComposer,
          $$ProgrammeItemsTableCreateCompanionBuilder,
          $$ProgrammeItemsTableUpdateCompanionBuilder,
          (ProgrammeItem, $$ProgrammeItemsTableReferences),
          ProgrammeItem,
          PrefetchHooks Function({bool programmeId})
        > {
  $$ProgrammeItemsTableTableManager(
    _$AppDatabase db,
    $ProgrammeItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgrammeItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgrammeItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgrammeItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programmeId = const Value.absent(),
                Value<String> track = const Value.absent(),
                Value<String> contentKey = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> workloadUnits = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) => ProgrammeItemsCompanion(
                id: id,
                programmeId: programmeId,
                track: track,
                contentKey: contentKey,
                position: position,
                workloadUnits: workloadUnits,
                status: status,
                addedAt: addedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programmeId,
                required String track,
                required String contentKey,
                required int position,
                required int workloadUnits,
                Value<String> status = const Value.absent(),
                required DateTime addedAt,
              }) => ProgrammeItemsCompanion.insert(
                id: id,
                programmeId: programmeId,
                track: track,
                contentKey: contentKey,
                position: position,
                workloadUnits: workloadUnits,
                status: status,
                addedAt: addedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProgrammeItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programmeId = false}) {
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
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (programmeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.programmeId,
                                referencedTable: $$ProgrammeItemsTableReferences
                                    ._programmeIdTable(db),
                                referencedColumn:
                                    $$ProgrammeItemsTableReferences
                                        ._programmeIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ProgrammeItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgrammeItemsTable,
      ProgrammeItem,
      $$ProgrammeItemsTableFilterComposer,
      $$ProgrammeItemsTableOrderingComposer,
      $$ProgrammeItemsTableAnnotationComposer,
      $$ProgrammeItemsTableCreateCompanionBuilder,
      $$ProgrammeItemsTableUpdateCompanionBuilder,
      (ProgrammeItem, $$ProgrammeItemsTableReferences),
      ProgrammeItem,
      PrefetchHooks Function({bool programmeId})
    >;
typedef $$ItemAttemptsTableCreateCompanionBuilder =
    ItemAttemptsCompanion Function({
      Value<int> id,
      required String track,
      required String contentKey,
      required DateTime at,
      required String kind,
      required double accuracy,
      Value<int> hintsUsed,
      Value<int> tries,
      Value<int?> durationMs,
      Value<String?> confidence,
      Value<int?> userDifficulty,
    });
typedef $$ItemAttemptsTableUpdateCompanionBuilder =
    ItemAttemptsCompanion Function({
      Value<int> id,
      Value<String> track,
      Value<String> contentKey,
      Value<DateTime> at,
      Value<String> kind,
      Value<double> accuracy,
      Value<int> hintsUsed,
      Value<int> tries,
      Value<int?> durationMs,
      Value<String?> confidence,
      Value<int?> userDifficulty,
    });

class $$ItemAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $ItemAttemptsTable> {
  $$ItemAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hintsUsed => $composableBuilder(
    column: $table.hintsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tries => $composableBuilder(
    column: $table.tries,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userDifficulty => $composableBuilder(
    column: $table.userDifficulty,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemAttemptsTable> {
  $$ItemAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hintsUsed => $composableBuilder(
    column: $table.hintsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tries => $composableBuilder(
    column: $table.tries,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userDifficulty => $composableBuilder(
    column: $table.userDifficulty,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemAttemptsTable> {
  $$ItemAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get track =>
      $composableBuilder(column: $table.track, builder: (column) => column);

  GeneratedColumn<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<int> get hintsUsed =>
      $composableBuilder(column: $table.hintsUsed, builder: (column) => column);

  GeneratedColumn<int> get tries =>
      $composableBuilder(column: $table.tries, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get userDifficulty => $composableBuilder(
    column: $table.userDifficulty,
    builder: (column) => column,
  );
}

class $$ItemAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemAttemptsTable,
          ItemAttempt,
          $$ItemAttemptsTableFilterComposer,
          $$ItemAttemptsTableOrderingComposer,
          $$ItemAttemptsTableAnnotationComposer,
          $$ItemAttemptsTableCreateCompanionBuilder,
          $$ItemAttemptsTableUpdateCompanionBuilder,
          (
            ItemAttempt,
            BaseReferences<_$AppDatabase, $ItemAttemptsTable, ItemAttempt>,
          ),
          ItemAttempt,
          PrefetchHooks Function()
        > {
  $$ItemAttemptsTableTableManager(_$AppDatabase db, $ItemAttemptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> track = const Value.absent(),
                Value<String> contentKey = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<double> accuracy = const Value.absent(),
                Value<int> hintsUsed = const Value.absent(),
                Value<int> tries = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<String?> confidence = const Value.absent(),
                Value<int?> userDifficulty = const Value.absent(),
              }) => ItemAttemptsCompanion(
                id: id,
                track: track,
                contentKey: contentKey,
                at: at,
                kind: kind,
                accuracy: accuracy,
                hintsUsed: hintsUsed,
                tries: tries,
                durationMs: durationMs,
                confidence: confidence,
                userDifficulty: userDifficulty,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String track,
                required String contentKey,
                required DateTime at,
                required String kind,
                required double accuracy,
                Value<int> hintsUsed = const Value.absent(),
                Value<int> tries = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<String?> confidence = const Value.absent(),
                Value<int?> userDifficulty = const Value.absent(),
              }) => ItemAttemptsCompanion.insert(
                id: id,
                track: track,
                contentKey: contentKey,
                at: at,
                kind: kind,
                accuracy: accuracy,
                hintsUsed: hintsUsed,
                tries: tries,
                durationMs: durationMs,
                confidence: confidence,
                userDifficulty: userDifficulty,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemAttemptsTable,
      ItemAttempt,
      $$ItemAttemptsTableFilterComposer,
      $$ItemAttemptsTableOrderingComposer,
      $$ItemAttemptsTableAnnotationComposer,
      $$ItemAttemptsTableCreateCompanionBuilder,
      $$ItemAttemptsTableUpdateCompanionBuilder,
      (
        ItemAttempt,
        BaseReferences<_$AppDatabase, $ItemAttemptsTable, ItemAttempt>,
      ),
      ItemAttempt,
      PrefetchHooks Function()
    >;
typedef $$ShababProgressTableCreateCompanionBuilder =
    ShababProgressCompanion Function({
      required String videoId,
      Value<int> positionSec,
      Value<int?> durationSec,
      Value<bool> bookmarked,
      Value<String?> note,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ShababProgressTableUpdateCompanionBuilder =
    ShababProgressCompanion Function({
      Value<String> videoId,
      Value<int> positionSec,
      Value<int?> durationSec,
      Value<bool> bookmarked,
      Value<String?> note,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ShababProgressTableFilterComposer
    extends Composer<_$AppDatabase, $ShababProgressTable> {
  $$ShababProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get videoId => $composableBuilder(
    column: $table.videoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get positionSec => $composableBuilder(
    column: $table.positionSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get bookmarked => $composableBuilder(
    column: $table.bookmarked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShababProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $ShababProgressTable> {
  $$ShababProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get videoId => $composableBuilder(
    column: $table.videoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get positionSec => $composableBuilder(
    column: $table.positionSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bookmarked => $composableBuilder(
    column: $table.bookmarked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShababProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShababProgressTable> {
  $$ShababProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get videoId =>
      $composableBuilder(column: $table.videoId, builder: (column) => column);

  GeneratedColumn<int> get positionSec => $composableBuilder(
    column: $table.positionSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get bookmarked => $composableBuilder(
    column: $table.bookmarked,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ShababProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShababProgressTable,
          ShababProgressData,
          $$ShababProgressTableFilterComposer,
          $$ShababProgressTableOrderingComposer,
          $$ShababProgressTableAnnotationComposer,
          $$ShababProgressTableCreateCompanionBuilder,
          $$ShababProgressTableUpdateCompanionBuilder,
          (
            ShababProgressData,
            BaseReferences<
              _$AppDatabase,
              $ShababProgressTable,
              ShababProgressData
            >,
          ),
          ShababProgressData,
          PrefetchHooks Function()
        > {
  $$ShababProgressTableTableManager(
    _$AppDatabase db,
    $ShababProgressTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShababProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShababProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShababProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> videoId = const Value.absent(),
                Value<int> positionSec = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<bool> bookmarked = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShababProgressCompanion(
                videoId: videoId,
                positionSec: positionSec,
                durationSec: durationSec,
                bookmarked: bookmarked,
                note: note,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String videoId,
                Value<int> positionSec = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<bool> bookmarked = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ShababProgressCompanion.insert(
                videoId: videoId,
                positionSec: positionSec,
                durationSec: durationSec,
                bookmarked: bookmarked,
                note: note,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShababProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShababProgressTable,
      ShababProgressData,
      $$ShababProgressTableFilterComposer,
      $$ShababProgressTableOrderingComposer,
      $$ShababProgressTableAnnotationComposer,
      $$ShababProgressTableCreateCompanionBuilder,
      $$ShababProgressTableUpdateCompanionBuilder,
      (
        ShababProgressData,
        BaseReferences<_$AppDatabase, $ShababProgressTable, ShababProgressData>,
      ),
      ShababProgressData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$UserPlansTableTableManager get userPlans =>
      $$UserPlansTableTableManager(_db, _db.userPlans);
  $$SrsItemsTableTableManager get srsItems =>
      $$SrsItemsTableTableManager(_db, _db.srsItems);
  $$ReviewLogsTableTableManager get reviewLogs =>
      $$ReviewLogsTableTableManager(_db, _db.reviewLogs);
  $$DailySessionsTableTableManager get dailySessions =>
      $$DailySessionsTableTableManager(_db, _db.dailySessions);
  $$AchievementsTableTableManager get achievements =>
      $$AchievementsTableTableManager(_db, _db.achievements);
  $$StreakStateTableTableManager get streakState =>
      $$StreakStateTableTableManager(_db, _db.streakState);
  $$DuaSelectionsTableTableManager get duaSelections =>
      $$DuaSelectionsTableTableManager(_db, _db.duaSelections);
  $$DownloadStateTableTableManager get downloadState =>
      $$DownloadStateTableTableManager(_db, _db.downloadState);
  $$ContentPacksTableTableManager get contentPacks =>
      $$ContentPacksTableTableManager(_db, _db.contentPacks);
  $$BookmarksTableTableManager get bookmarks =>
      $$BookmarksTableTableManager(_db, _db.bookmarks);
  $$TasbihSessionsTableTableManager get tasbihSessions =>
      $$TasbihSessionsTableTableManager(_db, _db.tasbihSessions);
  $$LibraryDownloadsTableTableManager get libraryDownloads =>
      $$LibraryDownloadsTableTableManager(_db, _db.libraryDownloads);
  $$ProgrammesTableTableManager get programmes =>
      $$ProgrammesTableTableManager(_db, _db.programmes);
  $$ProgrammeTracksTableTableManager get programmeTracks =>
      $$ProgrammeTracksTableTableManager(_db, _db.programmeTracks);
  $$ProgrammeItemsTableTableManager get programmeItems =>
      $$ProgrammeItemsTableTableManager(_db, _db.programmeItems);
  $$ItemAttemptsTableTableManager get itemAttempts =>
      $$ItemAttemptsTableTableManager(_db, _db.itemAttempts);
  $$ShababProgressTableTableManager get shababProgress =>
      $$ShababProgressTableTableManager(_db, _db.shababProgress);
}
