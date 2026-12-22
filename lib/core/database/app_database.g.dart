// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalProfilesTable extends LocalProfiles
    with TableInfo<$LocalProfilesTable, LocalProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Student'),
  );
  static const VerificationMeta _avatarUrlMeta = const VerificationMeta(
    'avatarUrl',
  );
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
    'avatar_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('UTC'),
  );
  static const VerificationMeta _weekStartDayMeta = const VerificationMeta(
    'weekStartDay',
  );
  @override
  late final GeneratedColumn<int> weekStartDay = GeneratedColumn<int>(
    'week_start_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PHP'),
  );
  static const VerificationMeta _currencyMinorUnitMeta = const VerificationMeta(
    'currencyMinorUnit',
  );
  @override
  late final GeneratedColumn<int> currencyMinorUnit = GeneratedColumn<int>(
    'currency_minor_unit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _pomodoroFocusSecMeta = const VerificationMeta(
    'pomodoroFocusSec',
  );
  @override
  late final GeneratedColumn<int> pomodoroFocusSec = GeneratedColumn<int>(
    'pomodoro_focus_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1500),
  );
  static const VerificationMeta _pomodoroShortBreakSecMeta =
      const VerificationMeta('pomodoroShortBreakSec');
  @override
  late final GeneratedColumn<int> pomodoroShortBreakSec = GeneratedColumn<int>(
    'pomodoro_short_break_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(300),
  );
  static const VerificationMeta _pomodoroLongBreakSecMeta =
      const VerificationMeta('pomodoroLongBreakSec');
  @override
  late final GeneratedColumn<int> pomodoroLongBreakSec = GeneratedColumn<int>(
    'pomodoro_long_break_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(900),
  );
  static const VerificationMeta _pomodoroSessionsBeforeLongBreakMeta =
      const VerificationMeta('pomodoroSessionsBeforeLongBreak');
  @override
  late final GeneratedColumn<int> pomodoroSessionsBeforeLongBreak =
      GeneratedColumn<int>(
        'pomodoro_sessions_before_long_break',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(4),
      );
  static const VerificationMeta _pomodoroAutoStartBreaksMeta =
      const VerificationMeta('pomodoroAutoStartBreaks');
  @override
  late final GeneratedColumn<bool> pomodoroAutoStartBreaks =
      GeneratedColumn<bool>(
        'pomodoro_auto_start_breaks',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pomodoro_auto_start_breaks" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _pomodoroAutoStartFocusMeta =
      const VerificationMeta('pomodoroAutoStartFocus');
  @override
  late final GeneratedColumn<bool> pomodoroAutoStartFocus =
      GeneratedColumn<bool>(
        'pomodoro_auto_start_focus',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pomodoro_auto_start_focus" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayName,
    avatarUrl,
    timezone,
    weekStartDay,
    currencyCode,
    currencyMinorUnit,
    pomodoroFocusSec,
    pomodoroShortBreakSec,
    pomodoroLongBreakSec,
    pomodoroSessionsBeforeLongBreak,
    pomodoroAutoStartBreaks,
    pomodoroAutoStartFocus,
    version,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('avatar_url')) {
      context.handle(
        _avatarUrlMeta,
        avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta),
      );
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    }
    if (data.containsKey('week_start_day')) {
      context.handle(
        _weekStartDayMeta,
        weekStartDay.isAcceptableOrUnknown(
          data['week_start_day']!,
          _weekStartDayMeta,
        ),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('currency_minor_unit')) {
      context.handle(
        _currencyMinorUnitMeta,
        currencyMinorUnit.isAcceptableOrUnknown(
          data['currency_minor_unit']!,
          _currencyMinorUnitMeta,
        ),
      );
    }
    if (data.containsKey('pomodoro_focus_sec')) {
      context.handle(
        _pomodoroFocusSecMeta,
        pomodoroFocusSec.isAcceptableOrUnknown(
          data['pomodoro_focus_sec']!,
          _pomodoroFocusSecMeta,
        ),
      );
    }
    if (data.containsKey('pomodoro_short_break_sec')) {
      context.handle(
        _pomodoroShortBreakSecMeta,
        pomodoroShortBreakSec.isAcceptableOrUnknown(
          data['pomodoro_short_break_sec']!,
          _pomodoroShortBreakSecMeta,
        ),
      );
    }
    if (data.containsKey('pomodoro_long_break_sec')) {
      context.handle(
        _pomodoroLongBreakSecMeta,
        pomodoroLongBreakSec.isAcceptableOrUnknown(
          data['pomodoro_long_break_sec']!,
          _pomodoroLongBreakSecMeta,
        ),
      );
    }
    if (data.containsKey('pomodoro_sessions_before_long_break')) {
      context.handle(
        _pomodoroSessionsBeforeLongBreakMeta,
        pomodoroSessionsBeforeLongBreak.isAcceptableOrUnknown(
          data['pomodoro_sessions_before_long_break']!,
          _pomodoroSessionsBeforeLongBreakMeta,
        ),
      );
    }
    if (data.containsKey('pomodoro_auto_start_breaks')) {
      context.handle(
        _pomodoroAutoStartBreaksMeta,
        pomodoroAutoStartBreaks.isAcceptableOrUnknown(
          data['pomodoro_auto_start_breaks']!,
          _pomodoroAutoStartBreaksMeta,
        ),
      );
    }
    if (data.containsKey('pomodoro_auto_start_focus')) {
      context.handle(
        _pomodoroAutoStartFocusMeta,
        pomodoroAutoStartFocus.isAcceptableOrUnknown(
          data['pomodoro_auto_start_focus']!,
          _pomodoroAutoStartFocusMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      avatarUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_url'],
      ),
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      weekStartDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}week_start_day'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      currencyMinorUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}currency_minor_unit'],
      )!,
      pomodoroFocusSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pomodoro_focus_sec'],
      )!,
      pomodoroShortBreakSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pomodoro_short_break_sec'],
      )!,
      pomodoroLongBreakSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pomodoro_long_break_sec'],
      )!,
      pomodoroSessionsBeforeLongBreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pomodoro_sessions_before_long_break'],
      )!,
      pomodoroAutoStartBreaks: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pomodoro_auto_start_breaks'],
      )!,
      pomodoroAutoStartFocus: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pomodoro_auto_start_focus'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalProfilesTable createAlias(String alias) {
    return $LocalProfilesTable(attachedDatabase, alias);
  }
}

class LocalProfile extends DataClass implements Insertable<LocalProfile> {
  final String id;
  final String displayName;
  final String? avatarUrl;
  final String timezone;
  final int weekStartDay;
  final String currencyCode;
  final int currencyMinorUnit;
  final int pomodoroFocusSec;
  final int pomodoroShortBreakSec;
  final int pomodoroLongBreakSec;
  final int pomodoroSessionsBeforeLongBreak;
  final bool pomodoroAutoStartBreaks;
  final bool pomodoroAutoStartFocus;
  final int version;
  final String createdAt;
  final String updatedAt;
  const LocalProfile({
    required this.id,
    required this.displayName,
    this.avatarUrl,
    required this.timezone,
    required this.weekStartDay,
    required this.currencyCode,
    required this.currencyMinorUnit,
    required this.pomodoroFocusSec,
    required this.pomodoroShortBreakSec,
    required this.pomodoroLongBreakSec,
    required this.pomodoroSessionsBeforeLongBreak,
    required this.pomodoroAutoStartBreaks,
    required this.pomodoroAutoStartFocus,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_name'] = Variable<String>(displayName);
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    map['timezone'] = Variable<String>(timezone);
    map['week_start_day'] = Variable<int>(weekStartDay);
    map['currency_code'] = Variable<String>(currencyCode);
    map['currency_minor_unit'] = Variable<int>(currencyMinorUnit);
    map['pomodoro_focus_sec'] = Variable<int>(pomodoroFocusSec);
    map['pomodoro_short_break_sec'] = Variable<int>(pomodoroShortBreakSec);
    map['pomodoro_long_break_sec'] = Variable<int>(pomodoroLongBreakSec);
    map['pomodoro_sessions_before_long_break'] = Variable<int>(
      pomodoroSessionsBeforeLongBreak,
    );
    map['pomodoro_auto_start_breaks'] = Variable<bool>(pomodoroAutoStartBreaks);
    map['pomodoro_auto_start_focus'] = Variable<bool>(pomodoroAutoStartFocus);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  LocalProfilesCompanion toCompanion(bool nullToAbsent) {
    return LocalProfilesCompanion(
      id: Value(id),
      displayName: Value(displayName),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      timezone: Value(timezone),
      weekStartDay: Value(weekStartDay),
      currencyCode: Value(currencyCode),
      currencyMinorUnit: Value(currencyMinorUnit),
      pomodoroFocusSec: Value(pomodoroFocusSec),
      pomodoroShortBreakSec: Value(pomodoroShortBreakSec),
      pomodoroLongBreakSec: Value(pomodoroLongBreakSec),
      pomodoroSessionsBeforeLongBreak: Value(pomodoroSessionsBeforeLongBreak),
      pomodoroAutoStartBreaks: Value(pomodoroAutoStartBreaks),
      pomodoroAutoStartFocus: Value(pomodoroAutoStartFocus),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalProfile(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      timezone: serializer.fromJson<String>(json['timezone']),
      weekStartDay: serializer.fromJson<int>(json['weekStartDay']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      currencyMinorUnit: serializer.fromJson<int>(json['currencyMinorUnit']),
      pomodoroFocusSec: serializer.fromJson<int>(json['pomodoroFocusSec']),
      pomodoroShortBreakSec: serializer.fromJson<int>(
        json['pomodoroShortBreakSec'],
      ),
      pomodoroLongBreakSec: serializer.fromJson<int>(
        json['pomodoroLongBreakSec'],
      ),
      pomodoroSessionsBeforeLongBreak: serializer.fromJson<int>(
        json['pomodoroSessionsBeforeLongBreak'],
      ),
      pomodoroAutoStartBreaks: serializer.fromJson<bool>(
        json['pomodoroAutoStartBreaks'],
      ),
      pomodoroAutoStartFocus: serializer.fromJson<bool>(
        json['pomodoroAutoStartFocus'],
      ),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String>(displayName),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'timezone': serializer.toJson<String>(timezone),
      'weekStartDay': serializer.toJson<int>(weekStartDay),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'currencyMinorUnit': serializer.toJson<int>(currencyMinorUnit),
      'pomodoroFocusSec': serializer.toJson<int>(pomodoroFocusSec),
      'pomodoroShortBreakSec': serializer.toJson<int>(pomodoroShortBreakSec),
      'pomodoroLongBreakSec': serializer.toJson<int>(pomodoroLongBreakSec),
      'pomodoroSessionsBeforeLongBreak': serializer.toJson<int>(
        pomodoroSessionsBeforeLongBreak,
      ),
      'pomodoroAutoStartBreaks': serializer.toJson<bool>(
        pomodoroAutoStartBreaks,
      ),
      'pomodoroAutoStartFocus': serializer.toJson<bool>(pomodoroAutoStartFocus),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  LocalProfile copyWith({
    String? id,
    String? displayName,
    Value<String?> avatarUrl = const Value.absent(),
    String? timezone,
    int? weekStartDay,
    String? currencyCode,
    int? currencyMinorUnit,
    int? pomodoroFocusSec,
    int? pomodoroShortBreakSec,
    int? pomodoroLongBreakSec,
    int? pomodoroSessionsBeforeLongBreak,
    bool? pomodoroAutoStartBreaks,
    bool? pomodoroAutoStartFocus,
    int? version,
    String? createdAt,
    String? updatedAt,
  }) => LocalProfile(
    id: id ?? this.id,
    displayName: displayName ?? this.displayName,
    avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
    timezone: timezone ?? this.timezone,
    weekStartDay: weekStartDay ?? this.weekStartDay,
    currencyCode: currencyCode ?? this.currencyCode,
    currencyMinorUnit: currencyMinorUnit ?? this.currencyMinorUnit,
    pomodoroFocusSec: pomodoroFocusSec ?? this.pomodoroFocusSec,
    pomodoroShortBreakSec: pomodoroShortBreakSec ?? this.pomodoroShortBreakSec,
    pomodoroLongBreakSec: pomodoroLongBreakSec ?? this.pomodoroLongBreakSec,
    pomodoroSessionsBeforeLongBreak:
        pomodoroSessionsBeforeLongBreak ?? this.pomodoroSessionsBeforeLongBreak,
    pomodoroAutoStartBreaks:
        pomodoroAutoStartBreaks ?? this.pomodoroAutoStartBreaks,
    pomodoroAutoStartFocus:
        pomodoroAutoStartFocus ?? this.pomodoroAutoStartFocus,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalProfile copyWithCompanion(LocalProfilesCompanion data) {
    return LocalProfile(
      id: data.id.present ? data.id.value : this.id,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      weekStartDay: data.weekStartDay.present
          ? data.weekStartDay.value
          : this.weekStartDay,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      currencyMinorUnit: data.currencyMinorUnit.present
          ? data.currencyMinorUnit.value
          : this.currencyMinorUnit,
      pomodoroFocusSec: data.pomodoroFocusSec.present
          ? data.pomodoroFocusSec.value
          : this.pomodoroFocusSec,
      pomodoroShortBreakSec: data.pomodoroShortBreakSec.present
          ? data.pomodoroShortBreakSec.value
          : this.pomodoroShortBreakSec,
      pomodoroLongBreakSec: data.pomodoroLongBreakSec.present
          ? data.pomodoroLongBreakSec.value
          : this.pomodoroLongBreakSec,
      pomodoroSessionsBeforeLongBreak:
          data.pomodoroSessionsBeforeLongBreak.present
          ? data.pomodoroSessionsBeforeLongBreak.value
          : this.pomodoroSessionsBeforeLongBreak,
      pomodoroAutoStartBreaks: data.pomodoroAutoStartBreaks.present
          ? data.pomodoroAutoStartBreaks.value
          : this.pomodoroAutoStartBreaks,
      pomodoroAutoStartFocus: data.pomodoroAutoStartFocus.present
          ? data.pomodoroAutoStartFocus.value
          : this.pomodoroAutoStartFocus,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalProfile(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('timezone: $timezone, ')
          ..write('weekStartDay: $weekStartDay, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencyMinorUnit: $currencyMinorUnit, ')
          ..write('pomodoroFocusSec: $pomodoroFocusSec, ')
          ..write('pomodoroShortBreakSec: $pomodoroShortBreakSec, ')
          ..write('pomodoroLongBreakSec: $pomodoroLongBreakSec, ')
          ..write(
            'pomodoroSessionsBeforeLongBreak: $pomodoroSessionsBeforeLongBreak, ',
          )
          ..write('pomodoroAutoStartBreaks: $pomodoroAutoStartBreaks, ')
          ..write('pomodoroAutoStartFocus: $pomodoroAutoStartFocus, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    displayName,
    avatarUrl,
    timezone,
    weekStartDay,
    currencyCode,
    currencyMinorUnit,
    pomodoroFocusSec,
    pomodoroShortBreakSec,
    pomodoroLongBreakSec,
    pomodoroSessionsBeforeLongBreak,
    pomodoroAutoStartBreaks,
    pomodoroAutoStartFocus,
    version,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalProfile &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.avatarUrl == this.avatarUrl &&
          other.timezone == this.timezone &&
          other.weekStartDay == this.weekStartDay &&
          other.currencyCode == this.currencyCode &&
          other.currencyMinorUnit == this.currencyMinorUnit &&
          other.pomodoroFocusSec == this.pomodoroFocusSec &&
          other.pomodoroShortBreakSec == this.pomodoroShortBreakSec &&
          other.pomodoroLongBreakSec == this.pomodoroLongBreakSec &&
          other.pomodoroSessionsBeforeLongBreak ==
              this.pomodoroSessionsBeforeLongBreak &&
          other.pomodoroAutoStartBreaks == this.pomodoroAutoStartBreaks &&
          other.pomodoroAutoStartFocus == this.pomodoroAutoStartFocus &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalProfilesCompanion extends UpdateCompanion<LocalProfile> {
  final Value<String> id;
  final Value<String> displayName;
  final Value<String?> avatarUrl;
  final Value<String> timezone;
  final Value<int> weekStartDay;
  final Value<String> currencyCode;
  final Value<int> currencyMinorUnit;
  final Value<int> pomodoroFocusSec;
  final Value<int> pomodoroShortBreakSec;
  final Value<int> pomodoroLongBreakSec;
  final Value<int> pomodoroSessionsBeforeLongBreak;
  final Value<bool> pomodoroAutoStartBreaks;
  final Value<bool> pomodoroAutoStartFocus;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const LocalProfilesCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.timezone = const Value.absent(),
    this.weekStartDay = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencyMinorUnit = const Value.absent(),
    this.pomodoroFocusSec = const Value.absent(),
    this.pomodoroShortBreakSec = const Value.absent(),
    this.pomodoroLongBreakSec = const Value.absent(),
    this.pomodoroSessionsBeforeLongBreak = const Value.absent(),
    this.pomodoroAutoStartBreaks = const Value.absent(),
    this.pomodoroAutoStartFocus = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalProfilesCompanion.insert({
    required String id,
    this.displayName = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.timezone = const Value.absent(),
    this.weekStartDay = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencyMinorUnit = const Value.absent(),
    this.pomodoroFocusSec = const Value.absent(),
    this.pomodoroShortBreakSec = const Value.absent(),
    this.pomodoroLongBreakSec = const Value.absent(),
    this.pomodoroSessionsBeforeLongBreak = const Value.absent(),
    this.pomodoroAutoStartBreaks = const Value.absent(),
    this.pomodoroAutoStartFocus = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalProfile> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<String>? avatarUrl,
    Expression<String>? timezone,
    Expression<int>? weekStartDay,
    Expression<String>? currencyCode,
    Expression<int>? currencyMinorUnit,
    Expression<int>? pomodoroFocusSec,
    Expression<int>? pomodoroShortBreakSec,
    Expression<int>? pomodoroLongBreakSec,
    Expression<int>? pomodoroSessionsBeforeLongBreak,
    Expression<bool>? pomodoroAutoStartBreaks,
    Expression<bool>? pomodoroAutoStartFocus,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (timezone != null) 'timezone': timezone,
      if (weekStartDay != null) 'week_start_day': weekStartDay,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (currencyMinorUnit != null) 'currency_minor_unit': currencyMinorUnit,
      if (pomodoroFocusSec != null) 'pomodoro_focus_sec': pomodoroFocusSec,
      if (pomodoroShortBreakSec != null)
        'pomodoro_short_break_sec': pomodoroShortBreakSec,
      if (pomodoroLongBreakSec != null)
        'pomodoro_long_break_sec': pomodoroLongBreakSec,
      if (pomodoroSessionsBeforeLongBreak != null)
        'pomodoro_sessions_before_long_break': pomodoroSessionsBeforeLongBreak,
      if (pomodoroAutoStartBreaks != null)
        'pomodoro_auto_start_breaks': pomodoroAutoStartBreaks,
      if (pomodoroAutoStartFocus != null)
        'pomodoro_auto_start_focus': pomodoroAutoStartFocus,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? displayName,
    Value<String?>? avatarUrl,
    Value<String>? timezone,
    Value<int>? weekStartDay,
    Value<String>? currencyCode,
    Value<int>? currencyMinorUnit,
    Value<int>? pomodoroFocusSec,
    Value<int>? pomodoroShortBreakSec,
    Value<int>? pomodoroLongBreakSec,
    Value<int>? pomodoroSessionsBeforeLongBreak,
    Value<bool>? pomodoroAutoStartBreaks,
    Value<bool>? pomodoroAutoStartFocus,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalProfilesCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      timezone: timezone ?? this.timezone,
      weekStartDay: weekStartDay ?? this.weekStartDay,
      currencyCode: currencyCode ?? this.currencyCode,
      currencyMinorUnit: currencyMinorUnit ?? this.currencyMinorUnit,
      pomodoroFocusSec: pomodoroFocusSec ?? this.pomodoroFocusSec,
      pomodoroShortBreakSec:
          pomodoroShortBreakSec ?? this.pomodoroShortBreakSec,
      pomodoroLongBreakSec: pomodoroLongBreakSec ?? this.pomodoroLongBreakSec,
      pomodoroSessionsBeforeLongBreak:
          pomodoroSessionsBeforeLongBreak ??
          this.pomodoroSessionsBeforeLongBreak,
      pomodoroAutoStartBreaks:
          pomodoroAutoStartBreaks ?? this.pomodoroAutoStartBreaks,
      pomodoroAutoStartFocus:
          pomodoroAutoStartFocus ?? this.pomodoroAutoStartFocus,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (weekStartDay.present) {
      map['week_start_day'] = Variable<int>(weekStartDay.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (currencyMinorUnit.present) {
      map['currency_minor_unit'] = Variable<int>(currencyMinorUnit.value);
    }
    if (pomodoroFocusSec.present) {
      map['pomodoro_focus_sec'] = Variable<int>(pomodoroFocusSec.value);
    }
    if (pomodoroShortBreakSec.present) {
      map['pomodoro_short_break_sec'] = Variable<int>(
        pomodoroShortBreakSec.value,
      );
    }
    if (pomodoroLongBreakSec.present) {
      map['pomodoro_long_break_sec'] = Variable<int>(
        pomodoroLongBreakSec.value,
      );
    }
    if (pomodoroSessionsBeforeLongBreak.present) {
      map['pomodoro_sessions_before_long_break'] = Variable<int>(
        pomodoroSessionsBeforeLongBreak.value,
      );
    }
    if (pomodoroAutoStartBreaks.present) {
      map['pomodoro_auto_start_breaks'] = Variable<bool>(
        pomodoroAutoStartBreaks.value,
      );
    }
    if (pomodoroAutoStartFocus.present) {
      map['pomodoro_auto_start_focus'] = Variable<bool>(
        pomodoroAutoStartFocus.value,
      );
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalProfilesCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('timezone: $timezone, ')
          ..write('weekStartDay: $weekStartDay, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencyMinorUnit: $currencyMinorUnit, ')
          ..write('pomodoroFocusSec: $pomodoroFocusSec, ')
          ..write('pomodoroShortBreakSec: $pomodoroShortBreakSec, ')
          ..write('pomodoroLongBreakSec: $pomodoroLongBreakSec, ')
          ..write(
            'pomodoroSessionsBeforeLongBreak: $pomodoroSessionsBeforeLongBreak, ',
          )
          ..write('pomodoroAutoStartBreaks: $pomodoroAutoStartBreaks, ')
          ..write('pomodoroAutoStartFocus: $pomodoroAutoStartFocus, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalUserQuotasTable extends LocalUserQuotas
    with TableInfo<$LocalUserQuotasTable, LocalUserQuota> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalUserQuotasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aiDailyRequestLimitMeta =
      const VerificationMeta('aiDailyRequestLimit');
  @override
  late final GeneratedColumn<int> aiDailyRequestLimit = GeneratedColumn<int>(
    'ai_daily_request_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(20),
  );
  static const VerificationMeta _aiDailyTokenLimitMeta = const VerificationMeta(
    'aiDailyTokenLimit',
  );
  @override
  late final GeneratedColumn<int> aiDailyTokenLimit = GeneratedColumn<int>(
    'ai_daily_token_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(150000),
  );
  static const VerificationMeta _storageBytesLimitMeta = const VerificationMeta(
    'storageBytesLimit',
  );
  @override
  late final GeneratedColumn<int> storageBytesLimit = GeneratedColumn<int>(
    'storage_bytes_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(104857600),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    aiDailyRequestLimit,
    aiDailyTokenLimit,
    storageBytesLimit,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_quotas';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalUserQuota> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('ai_daily_request_limit')) {
      context.handle(
        _aiDailyRequestLimitMeta,
        aiDailyRequestLimit.isAcceptableOrUnknown(
          data['ai_daily_request_limit']!,
          _aiDailyRequestLimitMeta,
        ),
      );
    }
    if (data.containsKey('ai_daily_token_limit')) {
      context.handle(
        _aiDailyTokenLimitMeta,
        aiDailyTokenLimit.isAcceptableOrUnknown(
          data['ai_daily_token_limit']!,
          _aiDailyTokenLimitMeta,
        ),
      );
    }
    if (data.containsKey('storage_bytes_limit')) {
      context.handle(
        _storageBytesLimitMeta,
        storageBytesLimit.isAcceptableOrUnknown(
          data['storage_bytes_limit']!,
          _storageBytesLimitMeta,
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
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  LocalUserQuota map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalUserQuota(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      aiDailyRequestLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ai_daily_request_limit'],
      )!,
      aiDailyTokenLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ai_daily_token_limit'],
      )!,
      storageBytesLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}storage_bytes_limit'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalUserQuotasTable createAlias(String alias) {
    return $LocalUserQuotasTable(attachedDatabase, alias);
  }
}

class LocalUserQuota extends DataClass implements Insertable<LocalUserQuota> {
  final String userId;
  final int aiDailyRequestLimit;
  final int aiDailyTokenLimit;
  final int storageBytesLimit;
  final String createdAt;
  final String updatedAt;
  const LocalUserQuota({
    required this.userId,
    required this.aiDailyRequestLimit,
    required this.aiDailyTokenLimit,
    required this.storageBytesLimit,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['ai_daily_request_limit'] = Variable<int>(aiDailyRequestLimit);
    map['ai_daily_token_limit'] = Variable<int>(aiDailyTokenLimit);
    map['storage_bytes_limit'] = Variable<int>(storageBytesLimit);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  LocalUserQuotasCompanion toCompanion(bool nullToAbsent) {
    return LocalUserQuotasCompanion(
      userId: Value(userId),
      aiDailyRequestLimit: Value(aiDailyRequestLimit),
      aiDailyTokenLimit: Value(aiDailyTokenLimit),
      storageBytesLimit: Value(storageBytesLimit),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalUserQuota.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalUserQuota(
      userId: serializer.fromJson<String>(json['userId']),
      aiDailyRequestLimit: serializer.fromJson<int>(
        json['aiDailyRequestLimit'],
      ),
      aiDailyTokenLimit: serializer.fromJson<int>(json['aiDailyTokenLimit']),
      storageBytesLimit: serializer.fromJson<int>(json['storageBytesLimit']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'aiDailyRequestLimit': serializer.toJson<int>(aiDailyRequestLimit),
      'aiDailyTokenLimit': serializer.toJson<int>(aiDailyTokenLimit),
      'storageBytesLimit': serializer.toJson<int>(storageBytesLimit),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  LocalUserQuota copyWith({
    String? userId,
    int? aiDailyRequestLimit,
    int? aiDailyTokenLimit,
    int? storageBytesLimit,
    String? createdAt,
    String? updatedAt,
  }) => LocalUserQuota(
    userId: userId ?? this.userId,
    aiDailyRequestLimit: aiDailyRequestLimit ?? this.aiDailyRequestLimit,
    aiDailyTokenLimit: aiDailyTokenLimit ?? this.aiDailyTokenLimit,
    storageBytesLimit: storageBytesLimit ?? this.storageBytesLimit,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalUserQuota copyWithCompanion(LocalUserQuotasCompanion data) {
    return LocalUserQuota(
      userId: data.userId.present ? data.userId.value : this.userId,
      aiDailyRequestLimit: data.aiDailyRequestLimit.present
          ? data.aiDailyRequestLimit.value
          : this.aiDailyRequestLimit,
      aiDailyTokenLimit: data.aiDailyTokenLimit.present
          ? data.aiDailyTokenLimit.value
          : this.aiDailyTokenLimit,
      storageBytesLimit: data.storageBytesLimit.present
          ? data.storageBytesLimit.value
          : this.storageBytesLimit,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalUserQuota(')
          ..write('userId: $userId, ')
          ..write('aiDailyRequestLimit: $aiDailyRequestLimit, ')
          ..write('aiDailyTokenLimit: $aiDailyTokenLimit, ')
          ..write('storageBytesLimit: $storageBytesLimit, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    aiDailyRequestLimit,
    aiDailyTokenLimit,
    storageBytesLimit,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalUserQuota &&
          other.userId == this.userId &&
          other.aiDailyRequestLimit == this.aiDailyRequestLimit &&
          other.aiDailyTokenLimit == this.aiDailyTokenLimit &&
          other.storageBytesLimit == this.storageBytesLimit &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalUserQuotasCompanion extends UpdateCompanion<LocalUserQuota> {
  final Value<String> userId;
  final Value<int> aiDailyRequestLimit;
  final Value<int> aiDailyTokenLimit;
  final Value<int> storageBytesLimit;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const LocalUserQuotasCompanion({
    this.userId = const Value.absent(),
    this.aiDailyRequestLimit = const Value.absent(),
    this.aiDailyTokenLimit = const Value.absent(),
    this.storageBytesLimit = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalUserQuotasCompanion.insert({
    required String userId,
    this.aiDailyRequestLimit = const Value.absent(),
    this.aiDailyTokenLimit = const Value.absent(),
    this.storageBytesLimit = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalUserQuota> custom({
    Expression<String>? userId,
    Expression<int>? aiDailyRequestLimit,
    Expression<int>? aiDailyTokenLimit,
    Expression<int>? storageBytesLimit,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (aiDailyRequestLimit != null)
        'ai_daily_request_limit': aiDailyRequestLimit,
      if (aiDailyTokenLimit != null) 'ai_daily_token_limit': aiDailyTokenLimit,
      if (storageBytesLimit != null) 'storage_bytes_limit': storageBytesLimit,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalUserQuotasCompanion copyWith({
    Value<String>? userId,
    Value<int>? aiDailyRequestLimit,
    Value<int>? aiDailyTokenLimit,
    Value<int>? storageBytesLimit,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalUserQuotasCompanion(
      userId: userId ?? this.userId,
      aiDailyRequestLimit: aiDailyRequestLimit ?? this.aiDailyRequestLimit,
      aiDailyTokenLimit: aiDailyTokenLimit ?? this.aiDailyTokenLimit,
      storageBytesLimit: storageBytesLimit ?? this.storageBytesLimit,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (aiDailyRequestLimit.present) {
      map['ai_daily_request_limit'] = Variable<int>(aiDailyRequestLimit.value);
    }
    if (aiDailyTokenLimit.present) {
      map['ai_daily_token_limit'] = Variable<int>(aiDailyTokenLimit.value);
    }
    if (storageBytesLimit.present) {
      map['storage_bytes_limit'] = Variable<int>(storageBytesLimit.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalUserQuotasCompanion(')
          ..write('userId: $userId, ')
          ..write('aiDailyRequestLimit: $aiDailyRequestLimit, ')
          ..write('aiDailyTokenLimit: $aiDailyTokenLimit, ')
          ..write('storageBytesLimit: $storageBytesLimit, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalNotesTable extends LocalNotes
    with TableInfo<$LocalNotesTable, LocalNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subjectMeta = const VerificationMeta(
    'subject',
  );
  @override
  late final GeneratedColumn<String> subject = GeneratedColumn<String>(
    'subject',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rawContentMeta = const VerificationMeta(
    'rawContent',
  );
  @override
  late final GeneratedColumn<String> rawContent = GeneratedColumn<String>(
    'raw_content',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storagePathMeta = const VerificationMeta(
    'storagePath',
  );
  @override
  late final GeneratedColumn<String> storagePath = GeneratedColumn<String>(
    'storage_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localFilePathMeta = const VerificationMeta(
    'localFilePath',
  );
  @override
  late final GeneratedColumn<String> localFilePath = GeneratedColumn<String>(
    'local_file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uploadStatusMeta = const VerificationMeta(
    'uploadStatus',
  );
  @override
  late final GeneratedColumn<String> uploadStatus = GeneratedColumn<String>(
    'upload_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extractionStatusMeta = const VerificationMeta(
    'extractionStatus',
  );
  @override
  late final GeneratedColumn<String> extractionStatus = GeneratedColumn<String>(
    'extraction_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _extractionErrorMeta = const VerificationMeta(
    'extractionError',
  );
  @override
  late final GeneratedColumn<String> extractionError = GeneratedColumn<String>(
    'extraction_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('auto'),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    title,
    subject,
    sourceType,
    rawContent,
    storagePath,
    localFilePath,
    uploadStatus,
    mimeType,
    fileSizeBytes,
    extractionStatus,
    extractionError,
    languageCode,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('subject')) {
      context.handle(
        _subjectMeta,
        subject.isAcceptableOrUnknown(data['subject']!, _subjectMeta),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('raw_content')) {
      context.handle(
        _rawContentMeta,
        rawContent.isAcceptableOrUnknown(data['raw_content']!, _rawContentMeta),
      );
    }
    if (data.containsKey('storage_path')) {
      context.handle(
        _storagePathMeta,
        storagePath.isAcceptableOrUnknown(
          data['storage_path']!,
          _storagePathMeta,
        ),
      );
    }
    if (data.containsKey('local_file_path')) {
      context.handle(
        _localFilePathMeta,
        localFilePath.isAcceptableOrUnknown(
          data['local_file_path']!,
          _localFilePathMeta,
        ),
      );
    }
    if (data.containsKey('upload_status')) {
      context.handle(
        _uploadStatusMeta,
        uploadStatus.isAcceptableOrUnknown(
          data['upload_status']!,
          _uploadStatusMeta,
        ),
      );
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('extraction_status')) {
      context.handle(
        _extractionStatusMeta,
        extractionStatus.isAcceptableOrUnknown(
          data['extraction_status']!,
          _extractionStatusMeta,
        ),
      );
    }
    if (data.containsKey('extraction_error')) {
      context.handle(
        _extractionErrorMeta,
        extractionError.isAcceptableOrUnknown(
          data['extraction_error']!,
          _extractionErrorMeta,
        ),
      );
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      subject: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject'],
      ),
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      rawContent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_content'],
      ),
      storagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_path'],
      ),
      localFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_file_path'],
      ),
      uploadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}upload_status'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      ),
      extractionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extraction_status'],
      )!,
      extractionError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extraction_error'],
      ),
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalNotesTable createAlias(String alias) {
    return $LocalNotesTable(attachedDatabase, alias);
  }
}

class LocalNote extends DataClass implements Insertable<LocalNote> {
  final String id;
  final String userId;
  final String title;
  final String? subject;
  final String sourceType;
  final String? rawContent;
  final String? storagePath;
  final String? localFilePath;
  final String uploadStatus;
  final String? mimeType;
  final int? fileSizeBytes;
  final String extractionStatus;
  final String? extractionError;
  final String languageCode;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalNote({
    required this.id,
    required this.userId,
    required this.title,
    this.subject,
    required this.sourceType,
    this.rawContent,
    this.storagePath,
    this.localFilePath,
    required this.uploadStatus,
    this.mimeType,
    this.fileSizeBytes,
    required this.extractionStatus,
    this.extractionError,
    required this.languageCode,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || subject != null) {
      map['subject'] = Variable<String>(subject);
    }
    map['source_type'] = Variable<String>(sourceType);
    if (!nullToAbsent || rawContent != null) {
      map['raw_content'] = Variable<String>(rawContent);
    }
    if (!nullToAbsent || storagePath != null) {
      map['storage_path'] = Variable<String>(storagePath);
    }
    if (!nullToAbsent || localFilePath != null) {
      map['local_file_path'] = Variable<String>(localFilePath);
    }
    map['upload_status'] = Variable<String>(uploadStatus);
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || fileSizeBytes != null) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    }
    map['extraction_status'] = Variable<String>(extractionStatus);
    if (!nullToAbsent || extractionError != null) {
      map['extraction_error'] = Variable<String>(extractionError);
    }
    map['language_code'] = Variable<String>(languageCode);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalNotesCompanion toCompanion(bool nullToAbsent) {
    return LocalNotesCompanion(
      id: Value(id),
      userId: Value(userId),
      title: Value(title),
      subject: subject == null && nullToAbsent
          ? const Value.absent()
          : Value(subject),
      sourceType: Value(sourceType),
      rawContent: rawContent == null && nullToAbsent
          ? const Value.absent()
          : Value(rawContent),
      storagePath: storagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(storagePath),
      localFilePath: localFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(localFilePath),
      uploadStatus: Value(uploadStatus),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      fileSizeBytes: fileSizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(fileSizeBytes),
      extractionStatus: Value(extractionStatus),
      extractionError: extractionError == null && nullToAbsent
          ? const Value.absent()
          : Value(extractionError),
      languageCode: Value(languageCode),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalNote(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      title: serializer.fromJson<String>(json['title']),
      subject: serializer.fromJson<String?>(json['subject']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      rawContent: serializer.fromJson<String?>(json['rawContent']),
      storagePath: serializer.fromJson<String?>(json['storagePath']),
      localFilePath: serializer.fromJson<String?>(json['localFilePath']),
      uploadStatus: serializer.fromJson<String>(json['uploadStatus']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      fileSizeBytes: serializer.fromJson<int?>(json['fileSizeBytes']),
      extractionStatus: serializer.fromJson<String>(json['extractionStatus']),
      extractionError: serializer.fromJson<String?>(json['extractionError']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'title': serializer.toJson<String>(title),
      'subject': serializer.toJson<String?>(subject),
      'sourceType': serializer.toJson<String>(sourceType),
      'rawContent': serializer.toJson<String?>(rawContent),
      'storagePath': serializer.toJson<String?>(storagePath),
      'localFilePath': serializer.toJson<String?>(localFilePath),
      'uploadStatus': serializer.toJson<String>(uploadStatus),
      'mimeType': serializer.toJson<String?>(mimeType),
      'fileSizeBytes': serializer.toJson<int?>(fileSizeBytes),
      'extractionStatus': serializer.toJson<String>(extractionStatus),
      'extractionError': serializer.toJson<String?>(extractionError),
      'languageCode': serializer.toJson<String>(languageCode),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalNote copyWith({
    String? id,
    String? userId,
    String? title,
    Value<String?> subject = const Value.absent(),
    String? sourceType,
    Value<String?> rawContent = const Value.absent(),
    Value<String?> storagePath = const Value.absent(),
    Value<String?> localFilePath = const Value.absent(),
    String? uploadStatus,
    Value<String?> mimeType = const Value.absent(),
    Value<int?> fileSizeBytes = const Value.absent(),
    String? extractionStatus,
    Value<String?> extractionError = const Value.absent(),
    String? languageCode,
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalNote(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    title: title ?? this.title,
    subject: subject.present ? subject.value : this.subject,
    sourceType: sourceType ?? this.sourceType,
    rawContent: rawContent.present ? rawContent.value : this.rawContent,
    storagePath: storagePath.present ? storagePath.value : this.storagePath,
    localFilePath: localFilePath.present
        ? localFilePath.value
        : this.localFilePath,
    uploadStatus: uploadStatus ?? this.uploadStatus,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
    fileSizeBytes: fileSizeBytes.present
        ? fileSizeBytes.value
        : this.fileSizeBytes,
    extractionStatus: extractionStatus ?? this.extractionStatus,
    extractionError: extractionError.present
        ? extractionError.value
        : this.extractionError,
    languageCode: languageCode ?? this.languageCode,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalNote copyWithCompanion(LocalNotesCompanion data) {
    return LocalNote(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      title: data.title.present ? data.title.value : this.title,
      subject: data.subject.present ? data.subject.value : this.subject,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      rawContent: data.rawContent.present
          ? data.rawContent.value
          : this.rawContent,
      storagePath: data.storagePath.present
          ? data.storagePath.value
          : this.storagePath,
      localFilePath: data.localFilePath.present
          ? data.localFilePath.value
          : this.localFilePath,
      uploadStatus: data.uploadStatus.present
          ? data.uploadStatus.value
          : this.uploadStatus,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      extractionStatus: data.extractionStatus.present
          ? data.extractionStatus.value
          : this.extractionStatus,
      extractionError: data.extractionError.present
          ? data.extractionError.value
          : this.extractionError,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalNote(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('title: $title, ')
          ..write('subject: $subject, ')
          ..write('sourceType: $sourceType, ')
          ..write('rawContent: $rawContent, ')
          ..write('storagePath: $storagePath, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('extractionStatus: $extractionStatus, ')
          ..write('extractionError: $extractionError, ')
          ..write('languageCode: $languageCode, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    title,
    subject,
    sourceType,
    rawContent,
    storagePath,
    localFilePath,
    uploadStatus,
    mimeType,
    fileSizeBytes,
    extractionStatus,
    extractionError,
    languageCode,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalNote &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.title == this.title &&
          other.subject == this.subject &&
          other.sourceType == this.sourceType &&
          other.rawContent == this.rawContent &&
          other.storagePath == this.storagePath &&
          other.localFilePath == this.localFilePath &&
          other.uploadStatus == this.uploadStatus &&
          other.mimeType == this.mimeType &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.extractionStatus == this.extractionStatus &&
          other.extractionError == this.extractionError &&
          other.languageCode == this.languageCode &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalNotesCompanion extends UpdateCompanion<LocalNote> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> title;
  final Value<String?> subject;
  final Value<String> sourceType;
  final Value<String?> rawContent;
  final Value<String?> storagePath;
  final Value<String?> localFilePath;
  final Value<String> uploadStatus;
  final Value<String?> mimeType;
  final Value<int?> fileSizeBytes;
  final Value<String> extractionStatus;
  final Value<String?> extractionError;
  final Value<String> languageCode;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalNotesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.title = const Value.absent(),
    this.subject = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.rawContent = const Value.absent(),
    this.storagePath = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.extractionStatus = const Value.absent(),
    this.extractionError = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalNotesCompanion.insert({
    required String id,
    required String userId,
    required String title,
    this.subject = const Value.absent(),
    required String sourceType,
    this.rawContent = const Value.absent(),
    this.storagePath = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.extractionStatus = const Value.absent(),
    this.extractionError = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       title = Value(title),
       sourceType = Value(sourceType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalNote> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? title,
    Expression<String>? subject,
    Expression<String>? sourceType,
    Expression<String>? rawContent,
    Expression<String>? storagePath,
    Expression<String>? localFilePath,
    Expression<String>? uploadStatus,
    Expression<String>? mimeType,
    Expression<int>? fileSizeBytes,
    Expression<String>? extractionStatus,
    Expression<String>? extractionError,
    Expression<String>? languageCode,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (title != null) 'title': title,
      if (subject != null) 'subject': subject,
      if (sourceType != null) 'source_type': sourceType,
      if (rawContent != null) 'raw_content': rawContent,
      if (storagePath != null) 'storage_path': storagePath,
      if (localFilePath != null) 'local_file_path': localFilePath,
      if (uploadStatus != null) 'upload_status': uploadStatus,
      if (mimeType != null) 'mime_type': mimeType,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (extractionStatus != null) 'extraction_status': extractionStatus,
      if (extractionError != null) 'extraction_error': extractionError,
      if (languageCode != null) 'language_code': languageCode,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalNotesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? title,
    Value<String?>? subject,
    Value<String>? sourceType,
    Value<String?>? rawContent,
    Value<String?>? storagePath,
    Value<String?>? localFilePath,
    Value<String>? uploadStatus,
    Value<String?>? mimeType,
    Value<int?>? fileSizeBytes,
    Value<String>? extractionStatus,
    Value<String?>? extractionError,
    Value<String>? languageCode,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalNotesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      sourceType: sourceType ?? this.sourceType,
      rawContent: rawContent ?? this.rawContent,
      storagePath: storagePath ?? this.storagePath,
      localFilePath: localFilePath ?? this.localFilePath,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      mimeType: mimeType ?? this.mimeType,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      extractionStatus: extractionStatus ?? this.extractionStatus,
      extractionError: extractionError ?? this.extractionError,
      languageCode: languageCode ?? this.languageCode,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (subject.present) {
      map['subject'] = Variable<String>(subject.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (rawContent.present) {
      map['raw_content'] = Variable<String>(rawContent.value);
    }
    if (storagePath.present) {
      map['storage_path'] = Variable<String>(storagePath.value);
    }
    if (localFilePath.present) {
      map['local_file_path'] = Variable<String>(localFilePath.value);
    }
    if (uploadStatus.present) {
      map['upload_status'] = Variable<String>(uploadStatus.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (extractionStatus.present) {
      map['extraction_status'] = Variable<String>(extractionStatus.value);
    }
    if (extractionError.present) {
      map['extraction_error'] = Variable<String>(extractionError.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalNotesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('title: $title, ')
          ..write('subject: $subject, ')
          ..write('sourceType: $sourceType, ')
          ..write('rawContent: $rawContent, ')
          ..write('storagePath: $storagePath, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('extractionStatus: $extractionStatus, ')
          ..write('extractionError: $extractionError, ')
          ..write('languageCode: $languageCode, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalNoteSummariesTable extends LocalNoteSummaries
    with TableInfo<$LocalNoteSummariesTable, LocalNoteSummary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalNoteSummariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lengthPresetMeta = const VerificationMeta(
    'lengthPreset',
  );
  @override
  late final GeneratedColumn<String> lengthPreset = GeneratedColumn<String>(
    'length_preset',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outputLanguageMeta = const VerificationMeta(
    'outputLanguage',
  );
  @override
  late final GeneratedColumn<String> outputLanguage = GeneratedColumn<String>(
    'output_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('auto'),
  );
  static const VerificationMeta _summaryMarkdownMeta = const VerificationMeta(
    'summaryMarkdown',
  );
  @override
  late final GeneratedColumn<String> summaryMarkdown = GeneratedColumn<String>(
    'summary_markdown',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyConceptsJsonMeta = const VerificationMeta(
    'keyConceptsJson',
  );
  @override
  late final GeneratedColumn<String> keyConceptsJson = GeneratedColumn<String>(
    'key_concepts_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _takeawaysJsonMeta = const VerificationMeta(
    'takeawaysJson',
  );
  @override
  late final GeneratedColumn<String> takeawaysJson = GeneratedColumn<String>(
    'takeaways_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isEditedMeta = const VerificationMeta(
    'isEdited',
  );
  @override
  late final GeneratedColumn<bool> isEdited = GeneratedColumn<bool>(
    'is_edited',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_edited" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _modelUsedMeta = const VerificationMeta(
    'modelUsed',
  );
  @override
  late final GeneratedColumn<String> modelUsed = GeneratedColumn<String>(
    'model_used',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    noteId,
    title,
    lengthPreset,
    outputLanguage,
    summaryMarkdown,
    keyConceptsJson,
    takeawaysJson,
    isEdited,
    modelUsed,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'note_summaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalNoteSummary> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_noteIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('length_preset')) {
      context.handle(
        _lengthPresetMeta,
        lengthPreset.isAcceptableOrUnknown(
          data['length_preset']!,
          _lengthPresetMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lengthPresetMeta);
    }
    if (data.containsKey('output_language')) {
      context.handle(
        _outputLanguageMeta,
        outputLanguage.isAcceptableOrUnknown(
          data['output_language']!,
          _outputLanguageMeta,
        ),
      );
    }
    if (data.containsKey('summary_markdown')) {
      context.handle(
        _summaryMarkdownMeta,
        summaryMarkdown.isAcceptableOrUnknown(
          data['summary_markdown']!,
          _summaryMarkdownMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_summaryMarkdownMeta);
    }
    if (data.containsKey('key_concepts_json')) {
      context.handle(
        _keyConceptsJsonMeta,
        keyConceptsJson.isAcceptableOrUnknown(
          data['key_concepts_json']!,
          _keyConceptsJsonMeta,
        ),
      );
    }
    if (data.containsKey('takeaways_json')) {
      context.handle(
        _takeawaysJsonMeta,
        takeawaysJson.isAcceptableOrUnknown(
          data['takeaways_json']!,
          _takeawaysJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_edited')) {
      context.handle(
        _isEditedMeta,
        isEdited.isAcceptableOrUnknown(data['is_edited']!, _isEditedMeta),
      );
    }
    if (data.containsKey('model_used')) {
      context.handle(
        _modelUsedMeta,
        modelUsed.isAcceptableOrUnknown(data['model_used']!, _modelUsedMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalNoteSummary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalNoteSummary(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      lengthPreset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}length_preset'],
      )!,
      outputLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}output_language'],
      )!,
      summaryMarkdown: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_markdown'],
      )!,
      keyConceptsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_concepts_json'],
      )!,
      takeawaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}takeaways_json'],
      )!,
      isEdited: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_edited'],
      )!,
      modelUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_used'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalNoteSummariesTable createAlias(String alias) {
    return $LocalNoteSummariesTable(attachedDatabase, alias);
  }
}

class LocalNoteSummary extends DataClass
    implements Insertable<LocalNoteSummary> {
  final String id;
  final String userId;
  final String noteId;
  final String title;
  final String lengthPreset;
  final String outputLanguage;
  final String summaryMarkdown;
  final String keyConceptsJson;
  final String takeawaysJson;
  final bool isEdited;
  final String? modelUsed;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalNoteSummary({
    required this.id,
    required this.userId,
    required this.noteId,
    required this.title,
    required this.lengthPreset,
    required this.outputLanguage,
    required this.summaryMarkdown,
    required this.keyConceptsJson,
    required this.takeawaysJson,
    required this.isEdited,
    this.modelUsed,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['note_id'] = Variable<String>(noteId);
    map['title'] = Variable<String>(title);
    map['length_preset'] = Variable<String>(lengthPreset);
    map['output_language'] = Variable<String>(outputLanguage);
    map['summary_markdown'] = Variable<String>(summaryMarkdown);
    map['key_concepts_json'] = Variable<String>(keyConceptsJson);
    map['takeaways_json'] = Variable<String>(takeawaysJson);
    map['is_edited'] = Variable<bool>(isEdited);
    if (!nullToAbsent || modelUsed != null) {
      map['model_used'] = Variable<String>(modelUsed);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalNoteSummariesCompanion toCompanion(bool nullToAbsent) {
    return LocalNoteSummariesCompanion(
      id: Value(id),
      userId: Value(userId),
      noteId: Value(noteId),
      title: Value(title),
      lengthPreset: Value(lengthPreset),
      outputLanguage: Value(outputLanguage),
      summaryMarkdown: Value(summaryMarkdown),
      keyConceptsJson: Value(keyConceptsJson),
      takeawaysJson: Value(takeawaysJson),
      isEdited: Value(isEdited),
      modelUsed: modelUsed == null && nullToAbsent
          ? const Value.absent()
          : Value(modelUsed),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalNoteSummary.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalNoteSummary(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      noteId: serializer.fromJson<String>(json['noteId']),
      title: serializer.fromJson<String>(json['title']),
      lengthPreset: serializer.fromJson<String>(json['lengthPreset']),
      outputLanguage: serializer.fromJson<String>(json['outputLanguage']),
      summaryMarkdown: serializer.fromJson<String>(json['summaryMarkdown']),
      keyConceptsJson: serializer.fromJson<String>(json['keyConceptsJson']),
      takeawaysJson: serializer.fromJson<String>(json['takeawaysJson']),
      isEdited: serializer.fromJson<bool>(json['isEdited']),
      modelUsed: serializer.fromJson<String?>(json['modelUsed']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'noteId': serializer.toJson<String>(noteId),
      'title': serializer.toJson<String>(title),
      'lengthPreset': serializer.toJson<String>(lengthPreset),
      'outputLanguage': serializer.toJson<String>(outputLanguage),
      'summaryMarkdown': serializer.toJson<String>(summaryMarkdown),
      'keyConceptsJson': serializer.toJson<String>(keyConceptsJson),
      'takeawaysJson': serializer.toJson<String>(takeawaysJson),
      'isEdited': serializer.toJson<bool>(isEdited),
      'modelUsed': serializer.toJson<String?>(modelUsed),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalNoteSummary copyWith({
    String? id,
    String? userId,
    String? noteId,
    String? title,
    String? lengthPreset,
    String? outputLanguage,
    String? summaryMarkdown,
    String? keyConceptsJson,
    String? takeawaysJson,
    bool? isEdited,
    Value<String?> modelUsed = const Value.absent(),
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalNoteSummary(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    noteId: noteId ?? this.noteId,
    title: title ?? this.title,
    lengthPreset: lengthPreset ?? this.lengthPreset,
    outputLanguage: outputLanguage ?? this.outputLanguage,
    summaryMarkdown: summaryMarkdown ?? this.summaryMarkdown,
    keyConceptsJson: keyConceptsJson ?? this.keyConceptsJson,
    takeawaysJson: takeawaysJson ?? this.takeawaysJson,
    isEdited: isEdited ?? this.isEdited,
    modelUsed: modelUsed.present ? modelUsed.value : this.modelUsed,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalNoteSummary copyWithCompanion(LocalNoteSummariesCompanion data) {
    return LocalNoteSummary(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      title: data.title.present ? data.title.value : this.title,
      lengthPreset: data.lengthPreset.present
          ? data.lengthPreset.value
          : this.lengthPreset,
      outputLanguage: data.outputLanguage.present
          ? data.outputLanguage.value
          : this.outputLanguage,
      summaryMarkdown: data.summaryMarkdown.present
          ? data.summaryMarkdown.value
          : this.summaryMarkdown,
      keyConceptsJson: data.keyConceptsJson.present
          ? data.keyConceptsJson.value
          : this.keyConceptsJson,
      takeawaysJson: data.takeawaysJson.present
          ? data.takeawaysJson.value
          : this.takeawaysJson,
      isEdited: data.isEdited.present ? data.isEdited.value : this.isEdited,
      modelUsed: data.modelUsed.present ? data.modelUsed.value : this.modelUsed,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalNoteSummary(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('noteId: $noteId, ')
          ..write('title: $title, ')
          ..write('lengthPreset: $lengthPreset, ')
          ..write('outputLanguage: $outputLanguage, ')
          ..write('summaryMarkdown: $summaryMarkdown, ')
          ..write('keyConceptsJson: $keyConceptsJson, ')
          ..write('takeawaysJson: $takeawaysJson, ')
          ..write('isEdited: $isEdited, ')
          ..write('modelUsed: $modelUsed, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    noteId,
    title,
    lengthPreset,
    outputLanguage,
    summaryMarkdown,
    keyConceptsJson,
    takeawaysJson,
    isEdited,
    modelUsed,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalNoteSummary &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.noteId == this.noteId &&
          other.title == this.title &&
          other.lengthPreset == this.lengthPreset &&
          other.outputLanguage == this.outputLanguage &&
          other.summaryMarkdown == this.summaryMarkdown &&
          other.keyConceptsJson == this.keyConceptsJson &&
          other.takeawaysJson == this.takeawaysJson &&
          other.isEdited == this.isEdited &&
          other.modelUsed == this.modelUsed &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalNoteSummariesCompanion extends UpdateCompanion<LocalNoteSummary> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> noteId;
  final Value<String> title;
  final Value<String> lengthPreset;
  final Value<String> outputLanguage;
  final Value<String> summaryMarkdown;
  final Value<String> keyConceptsJson;
  final Value<String> takeawaysJson;
  final Value<bool> isEdited;
  final Value<String?> modelUsed;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalNoteSummariesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.noteId = const Value.absent(),
    this.title = const Value.absent(),
    this.lengthPreset = const Value.absent(),
    this.outputLanguage = const Value.absent(),
    this.summaryMarkdown = const Value.absent(),
    this.keyConceptsJson = const Value.absent(),
    this.takeawaysJson = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.modelUsed = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalNoteSummariesCompanion.insert({
    required String id,
    required String userId,
    required String noteId,
    required String title,
    required String lengthPreset,
    this.outputLanguage = const Value.absent(),
    required String summaryMarkdown,
    this.keyConceptsJson = const Value.absent(),
    this.takeawaysJson = const Value.absent(),
    this.isEdited = const Value.absent(),
    this.modelUsed = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       noteId = Value(noteId),
       title = Value(title),
       lengthPreset = Value(lengthPreset),
       summaryMarkdown = Value(summaryMarkdown),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalNoteSummary> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? noteId,
    Expression<String>? title,
    Expression<String>? lengthPreset,
    Expression<String>? outputLanguage,
    Expression<String>? summaryMarkdown,
    Expression<String>? keyConceptsJson,
    Expression<String>? takeawaysJson,
    Expression<bool>? isEdited,
    Expression<String>? modelUsed,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (noteId != null) 'note_id': noteId,
      if (title != null) 'title': title,
      if (lengthPreset != null) 'length_preset': lengthPreset,
      if (outputLanguage != null) 'output_language': outputLanguage,
      if (summaryMarkdown != null) 'summary_markdown': summaryMarkdown,
      if (keyConceptsJson != null) 'key_concepts_json': keyConceptsJson,
      if (takeawaysJson != null) 'takeaways_json': takeawaysJson,
      if (isEdited != null) 'is_edited': isEdited,
      if (modelUsed != null) 'model_used': modelUsed,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalNoteSummariesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? noteId,
    Value<String>? title,
    Value<String>? lengthPreset,
    Value<String>? outputLanguage,
    Value<String>? summaryMarkdown,
    Value<String>? keyConceptsJson,
    Value<String>? takeawaysJson,
    Value<bool>? isEdited,
    Value<String?>? modelUsed,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalNoteSummariesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      noteId: noteId ?? this.noteId,
      title: title ?? this.title,
      lengthPreset: lengthPreset ?? this.lengthPreset,
      outputLanguage: outputLanguage ?? this.outputLanguage,
      summaryMarkdown: summaryMarkdown ?? this.summaryMarkdown,
      keyConceptsJson: keyConceptsJson ?? this.keyConceptsJson,
      takeawaysJson: takeawaysJson ?? this.takeawaysJson,
      isEdited: isEdited ?? this.isEdited,
      modelUsed: modelUsed ?? this.modelUsed,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (lengthPreset.present) {
      map['length_preset'] = Variable<String>(lengthPreset.value);
    }
    if (outputLanguage.present) {
      map['output_language'] = Variable<String>(outputLanguage.value);
    }
    if (summaryMarkdown.present) {
      map['summary_markdown'] = Variable<String>(summaryMarkdown.value);
    }
    if (keyConceptsJson.present) {
      map['key_concepts_json'] = Variable<String>(keyConceptsJson.value);
    }
    if (takeawaysJson.present) {
      map['takeaways_json'] = Variable<String>(takeawaysJson.value);
    }
    if (isEdited.present) {
      map['is_edited'] = Variable<bool>(isEdited.value);
    }
    if (modelUsed.present) {
      map['model_used'] = Variable<String>(modelUsed.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalNoteSummariesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('noteId: $noteId, ')
          ..write('title: $title, ')
          ..write('lengthPreset: $lengthPreset, ')
          ..write('outputLanguage: $outputLanguage, ')
          ..write('summaryMarkdown: $summaryMarkdown, ')
          ..write('keyConceptsJson: $keyConceptsJson, ')
          ..write('takeawaysJson: $takeawaysJson, ')
          ..write('isEdited: $isEdited, ')
          ..write('modelUsed: $modelUsed, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalAiUsageLogsTable extends LocalAiUsageLogs
    with TableInfo<$LocalAiUsageLogsTable, LocalAiUsageLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalAiUsageLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<String> requestId = GeneratedColumn<String>(
    'request_id',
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
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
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
  static const VerificationMeta _promptTokensMeta = const VerificationMeta(
    'promptTokens',
  );
  @override
  late final GeneratedColumn<int> promptTokens = GeneratedColumn<int>(
    'prompt_tokens',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completionTokensMeta = const VerificationMeta(
    'completionTokens',
  );
  @override
  late final GeneratedColumn<int> completionTokens = GeneratedColumn<int>(
    'completion_tokens',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _estimatedCostUsdMeta = const VerificationMeta(
    'estimatedCostUsd',
  );
  @override
  late final GeneratedColumn<String> estimatedCostUsd = GeneratedColumn<String>(
    'estimated_cost_usd',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('0'),
  );
  static const VerificationMeta _latencyMsMeta = const VerificationMeta(
    'latencyMs',
  );
  @override
  late final GeneratedColumn<int> latencyMs = GeneratedColumn<int>(
    'latency_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorCodeMeta = const VerificationMeta(
    'errorCode',
  );
  @override
  late final GeneratedColumn<String> errorCode = GeneratedColumn<String>(
    'error_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    noteId,
    requestId,
    operation,
    provider,
    model,
    status,
    promptTokens,
    completionTokens,
    estimatedCostUsd,
    latencyMs,
    errorCode,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_usage_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalAiUsageLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    }
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    } else if (isInserting) {
      context.missing(_providerMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('prompt_tokens')) {
      context.handle(
        _promptTokensMeta,
        promptTokens.isAcceptableOrUnknown(
          data['prompt_tokens']!,
          _promptTokensMeta,
        ),
      );
    }
    if (data.containsKey('completion_tokens')) {
      context.handle(
        _completionTokensMeta,
        completionTokens.isAcceptableOrUnknown(
          data['completion_tokens']!,
          _completionTokensMeta,
        ),
      );
    }
    if (data.containsKey('estimated_cost_usd')) {
      context.handle(
        _estimatedCostUsdMeta,
        estimatedCostUsd.isAcceptableOrUnknown(
          data['estimated_cost_usd']!,
          _estimatedCostUsdMeta,
        ),
      );
    }
    if (data.containsKey('latency_ms')) {
      context.handle(
        _latencyMsMeta,
        latencyMs.isAcceptableOrUnknown(data['latency_ms']!, _latencyMsMeta),
      );
    }
    if (data.containsKey('error_code')) {
      context.handle(
        _errorCodeMeta,
        errorCode.isAcceptableOrUnknown(data['error_code']!, _errorCodeMeta),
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
  LocalAiUsageLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalAiUsageLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      ),
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      promptTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prompt_tokens'],
      )!,
      completionTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completion_tokens'],
      )!,
      estimatedCostUsd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estimated_cost_usd'],
      )!,
      latencyMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}latency_ms'],
      ),
      errorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_code'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalAiUsageLogsTable createAlias(String alias) {
    return $LocalAiUsageLogsTable(attachedDatabase, alias);
  }
}

class LocalAiUsageLog extends DataClass implements Insertable<LocalAiUsageLog> {
  final String id;
  final String userId;
  final String? noteId;
  final String requestId;
  final String operation;
  final String provider;
  final String model;
  final String status;
  final int promptTokens;
  final int completionTokens;
  final String estimatedCostUsd;
  final int? latencyMs;
  final String? errorCode;
  final String createdAt;
  const LocalAiUsageLog({
    required this.id,
    required this.userId,
    this.noteId,
    required this.requestId,
    required this.operation,
    required this.provider,
    required this.model,
    required this.status,
    required this.promptTokens,
    required this.completionTokens,
    required this.estimatedCostUsd,
    this.latencyMs,
    this.errorCode,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || noteId != null) {
      map['note_id'] = Variable<String>(noteId);
    }
    map['request_id'] = Variable<String>(requestId);
    map['operation'] = Variable<String>(operation);
    map['provider'] = Variable<String>(provider);
    map['model'] = Variable<String>(model);
    map['status'] = Variable<String>(status);
    map['prompt_tokens'] = Variable<int>(promptTokens);
    map['completion_tokens'] = Variable<int>(completionTokens);
    map['estimated_cost_usd'] = Variable<String>(estimatedCostUsd);
    if (!nullToAbsent || latencyMs != null) {
      map['latency_ms'] = Variable<int>(latencyMs);
    }
    if (!nullToAbsent || errorCode != null) {
      map['error_code'] = Variable<String>(errorCode);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  LocalAiUsageLogsCompanion toCompanion(bool nullToAbsent) {
    return LocalAiUsageLogsCompanion(
      id: Value(id),
      userId: Value(userId),
      noteId: noteId == null && nullToAbsent
          ? const Value.absent()
          : Value(noteId),
      requestId: Value(requestId),
      operation: Value(operation),
      provider: Value(provider),
      model: Value(model),
      status: Value(status),
      promptTokens: Value(promptTokens),
      completionTokens: Value(completionTokens),
      estimatedCostUsd: Value(estimatedCostUsd),
      latencyMs: latencyMs == null && nullToAbsent
          ? const Value.absent()
          : Value(latencyMs),
      errorCode: errorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(errorCode),
      createdAt: Value(createdAt),
    );
  }

  factory LocalAiUsageLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalAiUsageLog(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      noteId: serializer.fromJson<String?>(json['noteId']),
      requestId: serializer.fromJson<String>(json['requestId']),
      operation: serializer.fromJson<String>(json['operation']),
      provider: serializer.fromJson<String>(json['provider']),
      model: serializer.fromJson<String>(json['model']),
      status: serializer.fromJson<String>(json['status']),
      promptTokens: serializer.fromJson<int>(json['promptTokens']),
      completionTokens: serializer.fromJson<int>(json['completionTokens']),
      estimatedCostUsd: serializer.fromJson<String>(json['estimatedCostUsd']),
      latencyMs: serializer.fromJson<int?>(json['latencyMs']),
      errorCode: serializer.fromJson<String?>(json['errorCode']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'noteId': serializer.toJson<String?>(noteId),
      'requestId': serializer.toJson<String>(requestId),
      'operation': serializer.toJson<String>(operation),
      'provider': serializer.toJson<String>(provider),
      'model': serializer.toJson<String>(model),
      'status': serializer.toJson<String>(status),
      'promptTokens': serializer.toJson<int>(promptTokens),
      'completionTokens': serializer.toJson<int>(completionTokens),
      'estimatedCostUsd': serializer.toJson<String>(estimatedCostUsd),
      'latencyMs': serializer.toJson<int?>(latencyMs),
      'errorCode': serializer.toJson<String?>(errorCode),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  LocalAiUsageLog copyWith({
    String? id,
    String? userId,
    Value<String?> noteId = const Value.absent(),
    String? requestId,
    String? operation,
    String? provider,
    String? model,
    String? status,
    int? promptTokens,
    int? completionTokens,
    String? estimatedCostUsd,
    Value<int?> latencyMs = const Value.absent(),
    Value<String?> errorCode = const Value.absent(),
    String? createdAt,
  }) => LocalAiUsageLog(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    noteId: noteId.present ? noteId.value : this.noteId,
    requestId: requestId ?? this.requestId,
    operation: operation ?? this.operation,
    provider: provider ?? this.provider,
    model: model ?? this.model,
    status: status ?? this.status,
    promptTokens: promptTokens ?? this.promptTokens,
    completionTokens: completionTokens ?? this.completionTokens,
    estimatedCostUsd: estimatedCostUsd ?? this.estimatedCostUsd,
    latencyMs: latencyMs.present ? latencyMs.value : this.latencyMs,
    errorCode: errorCode.present ? errorCode.value : this.errorCode,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalAiUsageLog copyWithCompanion(LocalAiUsageLogsCompanion data) {
    return LocalAiUsageLog(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      operation: data.operation.present ? data.operation.value : this.operation,
      provider: data.provider.present ? data.provider.value : this.provider,
      model: data.model.present ? data.model.value : this.model,
      status: data.status.present ? data.status.value : this.status,
      promptTokens: data.promptTokens.present
          ? data.promptTokens.value
          : this.promptTokens,
      completionTokens: data.completionTokens.present
          ? data.completionTokens.value
          : this.completionTokens,
      estimatedCostUsd: data.estimatedCostUsd.present
          ? data.estimatedCostUsd.value
          : this.estimatedCostUsd,
      latencyMs: data.latencyMs.present ? data.latencyMs.value : this.latencyMs,
      errorCode: data.errorCode.present ? data.errorCode.value : this.errorCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalAiUsageLog(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('noteId: $noteId, ')
          ..write('requestId: $requestId, ')
          ..write('operation: $operation, ')
          ..write('provider: $provider, ')
          ..write('model: $model, ')
          ..write('status: $status, ')
          ..write('promptTokens: $promptTokens, ')
          ..write('completionTokens: $completionTokens, ')
          ..write('estimatedCostUsd: $estimatedCostUsd, ')
          ..write('latencyMs: $latencyMs, ')
          ..write('errorCode: $errorCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    noteId,
    requestId,
    operation,
    provider,
    model,
    status,
    promptTokens,
    completionTokens,
    estimatedCostUsd,
    latencyMs,
    errorCode,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalAiUsageLog &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.noteId == this.noteId &&
          other.requestId == this.requestId &&
          other.operation == this.operation &&
          other.provider == this.provider &&
          other.model == this.model &&
          other.status == this.status &&
          other.promptTokens == this.promptTokens &&
          other.completionTokens == this.completionTokens &&
          other.estimatedCostUsd == this.estimatedCostUsd &&
          other.latencyMs == this.latencyMs &&
          other.errorCode == this.errorCode &&
          other.createdAt == this.createdAt);
}

class LocalAiUsageLogsCompanion extends UpdateCompanion<LocalAiUsageLog> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> noteId;
  final Value<String> requestId;
  final Value<String> operation;
  final Value<String> provider;
  final Value<String> model;
  final Value<String> status;
  final Value<int> promptTokens;
  final Value<int> completionTokens;
  final Value<String> estimatedCostUsd;
  final Value<int?> latencyMs;
  final Value<String?> errorCode;
  final Value<String> createdAt;
  final Value<int> rowid;
  const LocalAiUsageLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.noteId = const Value.absent(),
    this.requestId = const Value.absent(),
    this.operation = const Value.absent(),
    this.provider = const Value.absent(),
    this.model = const Value.absent(),
    this.status = const Value.absent(),
    this.promptTokens = const Value.absent(),
    this.completionTokens = const Value.absent(),
    this.estimatedCostUsd = const Value.absent(),
    this.latencyMs = const Value.absent(),
    this.errorCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalAiUsageLogsCompanion.insert({
    required String id,
    required String userId,
    this.noteId = const Value.absent(),
    required String requestId,
    required String operation,
    required String provider,
    required String model,
    required String status,
    this.promptTokens = const Value.absent(),
    this.completionTokens = const Value.absent(),
    this.estimatedCostUsd = const Value.absent(),
    this.latencyMs = const Value.absent(),
    this.errorCode = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       requestId = Value(requestId),
       operation = Value(operation),
       provider = Value(provider),
       model = Value(model),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<LocalAiUsageLog> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? noteId,
    Expression<String>? requestId,
    Expression<String>? operation,
    Expression<String>? provider,
    Expression<String>? model,
    Expression<String>? status,
    Expression<int>? promptTokens,
    Expression<int>? completionTokens,
    Expression<String>? estimatedCostUsd,
    Expression<int>? latencyMs,
    Expression<String>? errorCode,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (noteId != null) 'note_id': noteId,
      if (requestId != null) 'request_id': requestId,
      if (operation != null) 'operation': operation,
      if (provider != null) 'provider': provider,
      if (model != null) 'model': model,
      if (status != null) 'status': status,
      if (promptTokens != null) 'prompt_tokens': promptTokens,
      if (completionTokens != null) 'completion_tokens': completionTokens,
      if (estimatedCostUsd != null) 'estimated_cost_usd': estimatedCostUsd,
      if (latencyMs != null) 'latency_ms': latencyMs,
      if (errorCode != null) 'error_code': errorCode,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalAiUsageLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? noteId,
    Value<String>? requestId,
    Value<String>? operation,
    Value<String>? provider,
    Value<String>? model,
    Value<String>? status,
    Value<int>? promptTokens,
    Value<int>? completionTokens,
    Value<String>? estimatedCostUsd,
    Value<int?>? latencyMs,
    Value<String?>? errorCode,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return LocalAiUsageLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      noteId: noteId ?? this.noteId,
      requestId: requestId ?? this.requestId,
      operation: operation ?? this.operation,
      provider: provider ?? this.provider,
      model: model ?? this.model,
      status: status ?? this.status,
      promptTokens: promptTokens ?? this.promptTokens,
      completionTokens: completionTokens ?? this.completionTokens,
      estimatedCostUsd: estimatedCostUsd ?? this.estimatedCostUsd,
      latencyMs: latencyMs ?? this.latencyMs,
      errorCode: errorCode ?? this.errorCode,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<String>(requestId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (promptTokens.present) {
      map['prompt_tokens'] = Variable<int>(promptTokens.value);
    }
    if (completionTokens.present) {
      map['completion_tokens'] = Variable<int>(completionTokens.value);
    }
    if (estimatedCostUsd.present) {
      map['estimated_cost_usd'] = Variable<String>(estimatedCostUsd.value);
    }
    if (latencyMs.present) {
      map['latency_ms'] = Variable<int>(latencyMs.value);
    }
    if (errorCode.present) {
      map['error_code'] = Variable<String>(errorCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalAiUsageLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('noteId: $noteId, ')
          ..write('requestId: $requestId, ')
          ..write('operation: $operation, ')
          ..write('provider: $provider, ')
          ..write('model: $model, ')
          ..write('status: $status, ')
          ..write('promptTokens: $promptTokens, ')
          ..write('completionTokens: $completionTokens, ')
          ..write('estimatedCostUsd: $estimatedCostUsd, ')
          ..write('latencyMs: $latencyMs, ')
          ..write('errorCode: $errorCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalDecksTable extends LocalDecks
    with TableInfo<$LocalDecksTable, LocalDeck> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalDecksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subjectMeta = const VerificationMeta(
    'subject',
  );
  @override
  late final GeneratedColumn<String> subject = GeneratedColumn<String>(
    'subject',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#4F46E5'),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    noteId,
    title,
    description,
    subject,
    colorHex,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'decks';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalDeck> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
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
    if (data.containsKey('subject')) {
      context.handle(
        _subjectMeta,
        subject.isAcceptableOrUnknown(data['subject']!, _subjectMeta),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalDeck map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalDeck(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      subject: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject'],
      ),
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalDecksTable createAlias(String alias) {
    return $LocalDecksTable(attachedDatabase, alias);
  }
}

class LocalDeck extends DataClass implements Insertable<LocalDeck> {
  final String id;
  final String userId;
  final String? noteId;
  final String title;
  final String? description;
  final String? subject;
  final String colorHex;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalDeck({
    required this.id,
    required this.userId,
    this.noteId,
    required this.title,
    this.description,
    this.subject,
    required this.colorHex,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || noteId != null) {
      map['note_id'] = Variable<String>(noteId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || subject != null) {
      map['subject'] = Variable<String>(subject);
    }
    map['color_hex'] = Variable<String>(colorHex);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalDecksCompanion toCompanion(bool nullToAbsent) {
    return LocalDecksCompanion(
      id: Value(id),
      userId: Value(userId),
      noteId: noteId == null && nullToAbsent
          ? const Value.absent()
          : Value(noteId),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      subject: subject == null && nullToAbsent
          ? const Value.absent()
          : Value(subject),
      colorHex: Value(colorHex),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalDeck.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalDeck(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      noteId: serializer.fromJson<String?>(json['noteId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      subject: serializer.fromJson<String?>(json['subject']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'noteId': serializer.toJson<String?>(noteId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'subject': serializer.toJson<String?>(subject),
      'colorHex': serializer.toJson<String>(colorHex),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalDeck copyWith({
    String? id,
    String? userId,
    Value<String?> noteId = const Value.absent(),
    String? title,
    Value<String?> description = const Value.absent(),
    Value<String?> subject = const Value.absent(),
    String? colorHex,
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalDeck(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    noteId: noteId.present ? noteId.value : this.noteId,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    subject: subject.present ? subject.value : this.subject,
    colorHex: colorHex ?? this.colorHex,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalDeck copyWithCompanion(LocalDecksCompanion data) {
    return LocalDeck(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      subject: data.subject.present ? data.subject.value : this.subject,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalDeck(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('noteId: $noteId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('subject: $subject, ')
          ..write('colorHex: $colorHex, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    noteId,
    title,
    description,
    subject,
    colorHex,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalDeck &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.noteId == this.noteId &&
          other.title == this.title &&
          other.description == this.description &&
          other.subject == this.subject &&
          other.colorHex == this.colorHex &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalDecksCompanion extends UpdateCompanion<LocalDeck> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> noteId;
  final Value<String> title;
  final Value<String?> description;
  final Value<String?> subject;
  final Value<String> colorHex;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalDecksCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.noteId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.subject = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalDecksCompanion.insert({
    required String id,
    required String userId,
    this.noteId = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.subject = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalDeck> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? noteId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? subject,
    Expression<String>? colorHex,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (noteId != null) 'note_id': noteId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (subject != null) 'subject': subject,
      if (colorHex != null) 'color_hex': colorHex,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalDecksCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? noteId,
    Value<String>? title,
    Value<String?>? description,
    Value<String?>? subject,
    Value<String>? colorHex,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalDecksCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      noteId: noteId ?? this.noteId,
      title: title ?? this.title,
      description: description ?? this.description,
      subject: subject ?? this.subject,
      colorHex: colorHex ?? this.colorHex,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (subject.present) {
      map['subject'] = Variable<String>(subject.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalDecksCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('noteId: $noteId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('subject: $subject, ')
          ..write('colorHex: $colorHex, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalFlashcardsTable extends LocalFlashcards
    with TableInfo<$LocalFlashcardsTable, LocalFlashcard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalFlashcardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deckIdMeta = const VerificationMeta('deckId');
  @override
  late final GeneratedColumn<String> deckId = GeneratedColumn<String>(
    'deck_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frontTextMeta = const VerificationMeta(
    'frontText',
  );
  @override
  late final GeneratedColumn<String> frontText = GeneratedColumn<String>(
    'front_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backTextMeta = const VerificationMeta(
    'backText',
  );
  @override
  late final GeneratedColumn<String> backText = GeneratedColumn<String>(
    'back_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hintMeta = const VerificationMeta('hint');
  @override
  late final GeneratedColumn<String> hint = GeneratedColumn<String>(
    'hint',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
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
  static const VerificationMeta _lapsesMeta = const VerificationMeta('lapses');
  @override
  late final GeneratedColumn<int> lapses = GeneratedColumn<int>(
    'lapses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _learningStateMeta = const VerificationMeta(
    'learningState',
  );
  @override
  late final GeneratedColumn<String> learningState = GeneratedColumn<String>(
    'learning_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('new'),
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<String> dueAt = GeneratedColumn<String>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastReviewedAtMeta = const VerificationMeta(
    'lastReviewedAt',
  );
  @override
  late final GeneratedColumn<String> lastReviewedAt = GeneratedColumn<String>(
    'last_reviewed_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    deckId,
    frontText,
    backText,
    hint,
    position,
    source,
    repetitions,
    lapses,
    easeFactor,
    intervalDays,
    learningState,
    dueAt,
    lastReviewedAt,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flashcards';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalFlashcard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('deck_id')) {
      context.handle(
        _deckIdMeta,
        deckId.isAcceptableOrUnknown(data['deck_id']!, _deckIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deckIdMeta);
    }
    if (data.containsKey('front_text')) {
      context.handle(
        _frontTextMeta,
        frontText.isAcceptableOrUnknown(data['front_text']!, _frontTextMeta),
      );
    } else if (isInserting) {
      context.missing(_frontTextMeta);
    }
    if (data.containsKey('back_text')) {
      context.handle(
        _backTextMeta,
        backText.isAcceptableOrUnknown(data['back_text']!, _backTextMeta),
      );
    } else if (isInserting) {
      context.missing(_backTextMeta);
    }
    if (data.containsKey('hint')) {
      context.handle(
        _hintMeta,
        hint.isAcceptableOrUnknown(data['hint']!, _hintMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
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
    if (data.containsKey('lapses')) {
      context.handle(
        _lapsesMeta,
        lapses.isAcceptableOrUnknown(data['lapses']!, _lapsesMeta),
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
    if (data.containsKey('learning_state')) {
      context.handle(
        _learningStateMeta,
        learningState.isAcceptableOrUnknown(
          data['learning_state']!,
          _learningStateMeta,
        ),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('last_reviewed_at')) {
      context.handle(
        _lastReviewedAtMeta,
        lastReviewedAt.isAcceptableOrUnknown(
          data['last_reviewed_at']!,
          _lastReviewedAtMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalFlashcard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalFlashcard(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      deckId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deck_id'],
      )!,
      frontText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}front_text'],
      )!,
      backText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}back_text'],
      )!,
      hint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hint'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
      lapses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lapses'],
      )!,
      easeFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ease_factor'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      learningState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}learning_state'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_at'],
      )!,
      lastReviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_reviewed_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalFlashcardsTable createAlias(String alias) {
    return $LocalFlashcardsTable(attachedDatabase, alias);
  }
}

class LocalFlashcard extends DataClass implements Insertable<LocalFlashcard> {
  final String id;
  final String userId;
  final String deckId;
  final String frontText;
  final String backText;
  final String? hint;
  final int position;
  final String source;
  final int repetitions;
  final int lapses;
  final double easeFactor;
  final int intervalDays;
  final String learningState;
  final String dueAt;
  final String? lastReviewedAt;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalFlashcard({
    required this.id,
    required this.userId,
    required this.deckId,
    required this.frontText,
    required this.backText,
    this.hint,
    required this.position,
    required this.source,
    required this.repetitions,
    required this.lapses,
    required this.easeFactor,
    required this.intervalDays,
    required this.learningState,
    required this.dueAt,
    this.lastReviewedAt,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['deck_id'] = Variable<String>(deckId);
    map['front_text'] = Variable<String>(frontText);
    map['back_text'] = Variable<String>(backText);
    if (!nullToAbsent || hint != null) {
      map['hint'] = Variable<String>(hint);
    }
    map['position'] = Variable<int>(position);
    map['source'] = Variable<String>(source);
    map['repetitions'] = Variable<int>(repetitions);
    map['lapses'] = Variable<int>(lapses);
    map['ease_factor'] = Variable<double>(easeFactor);
    map['interval_days'] = Variable<int>(intervalDays);
    map['learning_state'] = Variable<String>(learningState);
    map['due_at'] = Variable<String>(dueAt);
    if (!nullToAbsent || lastReviewedAt != null) {
      map['last_reviewed_at'] = Variable<String>(lastReviewedAt);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalFlashcardsCompanion toCompanion(bool nullToAbsent) {
    return LocalFlashcardsCompanion(
      id: Value(id),
      userId: Value(userId),
      deckId: Value(deckId),
      frontText: Value(frontText),
      backText: Value(backText),
      hint: hint == null && nullToAbsent ? const Value.absent() : Value(hint),
      position: Value(position),
      source: Value(source),
      repetitions: Value(repetitions),
      lapses: Value(lapses),
      easeFactor: Value(easeFactor),
      intervalDays: Value(intervalDays),
      learningState: Value(learningState),
      dueAt: Value(dueAt),
      lastReviewedAt: lastReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewedAt),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalFlashcard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalFlashcard(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      deckId: serializer.fromJson<String>(json['deckId']),
      frontText: serializer.fromJson<String>(json['frontText']),
      backText: serializer.fromJson<String>(json['backText']),
      hint: serializer.fromJson<String?>(json['hint']),
      position: serializer.fromJson<int>(json['position']),
      source: serializer.fromJson<String>(json['source']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
      lapses: serializer.fromJson<int>(json['lapses']),
      easeFactor: serializer.fromJson<double>(json['easeFactor']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      learningState: serializer.fromJson<String>(json['learningState']),
      dueAt: serializer.fromJson<String>(json['dueAt']),
      lastReviewedAt: serializer.fromJson<String?>(json['lastReviewedAt']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'deckId': serializer.toJson<String>(deckId),
      'frontText': serializer.toJson<String>(frontText),
      'backText': serializer.toJson<String>(backText),
      'hint': serializer.toJson<String?>(hint),
      'position': serializer.toJson<int>(position),
      'source': serializer.toJson<String>(source),
      'repetitions': serializer.toJson<int>(repetitions),
      'lapses': serializer.toJson<int>(lapses),
      'easeFactor': serializer.toJson<double>(easeFactor),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'learningState': serializer.toJson<String>(learningState),
      'dueAt': serializer.toJson<String>(dueAt),
      'lastReviewedAt': serializer.toJson<String?>(lastReviewedAt),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalFlashcard copyWith({
    String? id,
    String? userId,
    String? deckId,
    String? frontText,
    String? backText,
    Value<String?> hint = const Value.absent(),
    int? position,
    String? source,
    int? repetitions,
    int? lapses,
    double? easeFactor,
    int? intervalDays,
    String? learningState,
    String? dueAt,
    Value<String?> lastReviewedAt = const Value.absent(),
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalFlashcard(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    deckId: deckId ?? this.deckId,
    frontText: frontText ?? this.frontText,
    backText: backText ?? this.backText,
    hint: hint.present ? hint.value : this.hint,
    position: position ?? this.position,
    source: source ?? this.source,
    repetitions: repetitions ?? this.repetitions,
    lapses: lapses ?? this.lapses,
    easeFactor: easeFactor ?? this.easeFactor,
    intervalDays: intervalDays ?? this.intervalDays,
    learningState: learningState ?? this.learningState,
    dueAt: dueAt ?? this.dueAt,
    lastReviewedAt: lastReviewedAt.present
        ? lastReviewedAt.value
        : this.lastReviewedAt,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalFlashcard copyWithCompanion(LocalFlashcardsCompanion data) {
    return LocalFlashcard(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      deckId: data.deckId.present ? data.deckId.value : this.deckId,
      frontText: data.frontText.present ? data.frontText.value : this.frontText,
      backText: data.backText.present ? data.backText.value : this.backText,
      hint: data.hint.present ? data.hint.value : this.hint,
      position: data.position.present ? data.position.value : this.position,
      source: data.source.present ? data.source.value : this.source,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
      lapses: data.lapses.present ? data.lapses.value : this.lapses,
      easeFactor: data.easeFactor.present
          ? data.easeFactor.value
          : this.easeFactor,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      learningState: data.learningState.present
          ? data.learningState.value
          : this.learningState,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      lastReviewedAt: data.lastReviewedAt.present
          ? data.lastReviewedAt.value
          : this.lastReviewedAt,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalFlashcard(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('deckId: $deckId, ')
          ..write('frontText: $frontText, ')
          ..write('backText: $backText, ')
          ..write('hint: $hint, ')
          ..write('position: $position, ')
          ..write('source: $source, ')
          ..write('repetitions: $repetitions, ')
          ..write('lapses: $lapses, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('learningState: $learningState, ')
          ..write('dueAt: $dueAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    deckId,
    frontText,
    backText,
    hint,
    position,
    source,
    repetitions,
    lapses,
    easeFactor,
    intervalDays,
    learningState,
    dueAt,
    lastReviewedAt,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalFlashcard &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.deckId == this.deckId &&
          other.frontText == this.frontText &&
          other.backText == this.backText &&
          other.hint == this.hint &&
          other.position == this.position &&
          other.source == this.source &&
          other.repetitions == this.repetitions &&
          other.lapses == this.lapses &&
          other.easeFactor == this.easeFactor &&
          other.intervalDays == this.intervalDays &&
          other.learningState == this.learningState &&
          other.dueAt == this.dueAt &&
          other.lastReviewedAt == this.lastReviewedAt &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalFlashcardsCompanion extends UpdateCompanion<LocalFlashcard> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> deckId;
  final Value<String> frontText;
  final Value<String> backText;
  final Value<String?> hint;
  final Value<int> position;
  final Value<String> source;
  final Value<int> repetitions;
  final Value<int> lapses;
  final Value<double> easeFactor;
  final Value<int> intervalDays;
  final Value<String> learningState;
  final Value<String> dueAt;
  final Value<String?> lastReviewedAt;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalFlashcardsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.deckId = const Value.absent(),
    this.frontText = const Value.absent(),
    this.backText = const Value.absent(),
    this.hint = const Value.absent(),
    this.position = const Value.absent(),
    this.source = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.lapses = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.learningState = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalFlashcardsCompanion.insert({
    required String id,
    required String userId,
    required String deckId,
    required String frontText,
    required String backText,
    this.hint = const Value.absent(),
    this.position = const Value.absent(),
    this.source = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.lapses = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.learningState = const Value.absent(),
    required String dueAt,
    this.lastReviewedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       deckId = Value(deckId),
       frontText = Value(frontText),
       backText = Value(backText),
       dueAt = Value(dueAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalFlashcard> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? deckId,
    Expression<String>? frontText,
    Expression<String>? backText,
    Expression<String>? hint,
    Expression<int>? position,
    Expression<String>? source,
    Expression<int>? repetitions,
    Expression<int>? lapses,
    Expression<double>? easeFactor,
    Expression<int>? intervalDays,
    Expression<String>? learningState,
    Expression<String>? dueAt,
    Expression<String>? lastReviewedAt,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (deckId != null) 'deck_id': deckId,
      if (frontText != null) 'front_text': frontText,
      if (backText != null) 'back_text': backText,
      if (hint != null) 'hint': hint,
      if (position != null) 'position': position,
      if (source != null) 'source': source,
      if (repetitions != null) 'repetitions': repetitions,
      if (lapses != null) 'lapses': lapses,
      if (easeFactor != null) 'ease_factor': easeFactor,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (learningState != null) 'learning_state': learningState,
      if (dueAt != null) 'due_at': dueAt,
      if (lastReviewedAt != null) 'last_reviewed_at': lastReviewedAt,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalFlashcardsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? deckId,
    Value<String>? frontText,
    Value<String>? backText,
    Value<String?>? hint,
    Value<int>? position,
    Value<String>? source,
    Value<int>? repetitions,
    Value<int>? lapses,
    Value<double>? easeFactor,
    Value<int>? intervalDays,
    Value<String>? learningState,
    Value<String>? dueAt,
    Value<String?>? lastReviewedAt,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalFlashcardsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      deckId: deckId ?? this.deckId,
      frontText: frontText ?? this.frontText,
      backText: backText ?? this.backText,
      hint: hint ?? this.hint,
      position: position ?? this.position,
      source: source ?? this.source,
      repetitions: repetitions ?? this.repetitions,
      lapses: lapses ?? this.lapses,
      easeFactor: easeFactor ?? this.easeFactor,
      intervalDays: intervalDays ?? this.intervalDays,
      learningState: learningState ?? this.learningState,
      dueAt: dueAt ?? this.dueAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (deckId.present) {
      map['deck_id'] = Variable<String>(deckId.value);
    }
    if (frontText.present) {
      map['front_text'] = Variable<String>(frontText.value);
    }
    if (backText.present) {
      map['back_text'] = Variable<String>(backText.value);
    }
    if (hint.present) {
      map['hint'] = Variable<String>(hint.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    if (lapses.present) {
      map['lapses'] = Variable<int>(lapses.value);
    }
    if (easeFactor.present) {
      map['ease_factor'] = Variable<double>(easeFactor.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (learningState.present) {
      map['learning_state'] = Variable<String>(learningState.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<String>(dueAt.value);
    }
    if (lastReviewedAt.present) {
      map['last_reviewed_at'] = Variable<String>(lastReviewedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalFlashcardsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('deckId: $deckId, ')
          ..write('frontText: $frontText, ')
          ..write('backText: $backText, ')
          ..write('hint: $hint, ')
          ..write('position: $position, ')
          ..write('source: $source, ')
          ..write('repetitions: $repetitions, ')
          ..write('lapses: $lapses, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('learningState: $learningState, ')
          ..write('dueAt: $dueAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalFlashcardReviewsTable extends LocalFlashcardReviews
    with TableInfo<$LocalFlashcardReviewsTable, LocalFlashcardReview> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalFlashcardReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _flashcardIdMeta = const VerificationMeta(
    'flashcardId',
  );
  @override
  late final GeneratedColumn<String> flashcardId = GeneratedColumn<String>(
    'flashcard_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deckIdMeta = const VerificationMeta('deckId');
  @override
  late final GeneratedColumn<String> deckId = GeneratedColumn<String>(
    'deck_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<String> rating = GeneratedColumn<String>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousIntervalDaysMeta =
      const VerificationMeta('previousIntervalDays');
  @override
  late final GeneratedColumn<int> previousIntervalDays = GeneratedColumn<int>(
    'previous_interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newIntervalDaysMeta = const VerificationMeta(
    'newIntervalDays',
  );
  @override
  late final GeneratedColumn<int> newIntervalDays = GeneratedColumn<int>(
    'new_interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newEaseFactorMeta = const VerificationMeta(
    'newEaseFactor',
  );
  @override
  late final GeneratedColumn<double> newEaseFactor = GeneratedColumn<double>(
    'new_ease_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseTimeMsMeta = const VerificationMeta(
    'responseTimeMs',
  );
  @override
  late final GeneratedColumn<int> responseTimeMs = GeneratedColumn<int>(
    'response_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<String> reviewedAt = GeneratedColumn<String>(
    'reviewed_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    flashcardId,
    deckId,
    rating,
    previousIntervalDays,
    newIntervalDays,
    newEaseFactor,
    responseTimeMs,
    reviewedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flashcard_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalFlashcardReview> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('flashcard_id')) {
      context.handle(
        _flashcardIdMeta,
        flashcardId.isAcceptableOrUnknown(
          data['flashcard_id']!,
          _flashcardIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_flashcardIdMeta);
    }
    if (data.containsKey('deck_id')) {
      context.handle(
        _deckIdMeta,
        deckId.isAcceptableOrUnknown(data['deck_id']!, _deckIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deckIdMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('previous_interval_days')) {
      context.handle(
        _previousIntervalDaysMeta,
        previousIntervalDays.isAcceptableOrUnknown(
          data['previous_interval_days']!,
          _previousIntervalDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_previousIntervalDaysMeta);
    }
    if (data.containsKey('new_interval_days')) {
      context.handle(
        _newIntervalDaysMeta,
        newIntervalDays.isAcceptableOrUnknown(
          data['new_interval_days']!,
          _newIntervalDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_newIntervalDaysMeta);
    }
    if (data.containsKey('new_ease_factor')) {
      context.handle(
        _newEaseFactorMeta,
        newEaseFactor.isAcceptableOrUnknown(
          data['new_ease_factor']!,
          _newEaseFactorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_newEaseFactorMeta);
    }
    if (data.containsKey('response_time_ms')) {
      context.handle(
        _responseTimeMsMeta,
        responseTimeMs.isAcceptableOrUnknown(
          data['response_time_ms']!,
          _responseTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalFlashcardReview map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalFlashcardReview(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      flashcardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flashcard_id'],
      )!,
      deckId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deck_id'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rating'],
      )!,
      previousIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}previous_interval_days'],
      )!,
      newIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}new_interval_days'],
      )!,
      newEaseFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}new_ease_factor'],
      )!,
      responseTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_time_ms'],
      ),
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reviewed_at'],
      )!,
    );
  }

  @override
  $LocalFlashcardReviewsTable createAlias(String alias) {
    return $LocalFlashcardReviewsTable(attachedDatabase, alias);
  }
}

class LocalFlashcardReview extends DataClass
    implements Insertable<LocalFlashcardReview> {
  final String id;
  final String userId;
  final String flashcardId;
  final String deckId;
  final String rating;
  final int previousIntervalDays;
  final int newIntervalDays;
  final double newEaseFactor;
  final int? responseTimeMs;
  final String reviewedAt;
  const LocalFlashcardReview({
    required this.id,
    required this.userId,
    required this.flashcardId,
    required this.deckId,
    required this.rating,
    required this.previousIntervalDays,
    required this.newIntervalDays,
    required this.newEaseFactor,
    this.responseTimeMs,
    required this.reviewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['flashcard_id'] = Variable<String>(flashcardId);
    map['deck_id'] = Variable<String>(deckId);
    map['rating'] = Variable<String>(rating);
    map['previous_interval_days'] = Variable<int>(previousIntervalDays);
    map['new_interval_days'] = Variable<int>(newIntervalDays);
    map['new_ease_factor'] = Variable<double>(newEaseFactor);
    if (!nullToAbsent || responseTimeMs != null) {
      map['response_time_ms'] = Variable<int>(responseTimeMs);
    }
    map['reviewed_at'] = Variable<String>(reviewedAt);
    return map;
  }

  LocalFlashcardReviewsCompanion toCompanion(bool nullToAbsent) {
    return LocalFlashcardReviewsCompanion(
      id: Value(id),
      userId: Value(userId),
      flashcardId: Value(flashcardId),
      deckId: Value(deckId),
      rating: Value(rating),
      previousIntervalDays: Value(previousIntervalDays),
      newIntervalDays: Value(newIntervalDays),
      newEaseFactor: Value(newEaseFactor),
      responseTimeMs: responseTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(responseTimeMs),
      reviewedAt: Value(reviewedAt),
    );
  }

  factory LocalFlashcardReview.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalFlashcardReview(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      flashcardId: serializer.fromJson<String>(json['flashcardId']),
      deckId: serializer.fromJson<String>(json['deckId']),
      rating: serializer.fromJson<String>(json['rating']),
      previousIntervalDays: serializer.fromJson<int>(
        json['previousIntervalDays'],
      ),
      newIntervalDays: serializer.fromJson<int>(json['newIntervalDays']),
      newEaseFactor: serializer.fromJson<double>(json['newEaseFactor']),
      responseTimeMs: serializer.fromJson<int?>(json['responseTimeMs']),
      reviewedAt: serializer.fromJson<String>(json['reviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'flashcardId': serializer.toJson<String>(flashcardId),
      'deckId': serializer.toJson<String>(deckId),
      'rating': serializer.toJson<String>(rating),
      'previousIntervalDays': serializer.toJson<int>(previousIntervalDays),
      'newIntervalDays': serializer.toJson<int>(newIntervalDays),
      'newEaseFactor': serializer.toJson<double>(newEaseFactor),
      'responseTimeMs': serializer.toJson<int?>(responseTimeMs),
      'reviewedAt': serializer.toJson<String>(reviewedAt),
    };
  }

  LocalFlashcardReview copyWith({
    String? id,
    String? userId,
    String? flashcardId,
    String? deckId,
    String? rating,
    int? previousIntervalDays,
    int? newIntervalDays,
    double? newEaseFactor,
    Value<int?> responseTimeMs = const Value.absent(),
    String? reviewedAt,
  }) => LocalFlashcardReview(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    flashcardId: flashcardId ?? this.flashcardId,
    deckId: deckId ?? this.deckId,
    rating: rating ?? this.rating,
    previousIntervalDays: previousIntervalDays ?? this.previousIntervalDays,
    newIntervalDays: newIntervalDays ?? this.newIntervalDays,
    newEaseFactor: newEaseFactor ?? this.newEaseFactor,
    responseTimeMs: responseTimeMs.present
        ? responseTimeMs.value
        : this.responseTimeMs,
    reviewedAt: reviewedAt ?? this.reviewedAt,
  );
  LocalFlashcardReview copyWithCompanion(LocalFlashcardReviewsCompanion data) {
    return LocalFlashcardReview(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      flashcardId: data.flashcardId.present
          ? data.flashcardId.value
          : this.flashcardId,
      deckId: data.deckId.present ? data.deckId.value : this.deckId,
      rating: data.rating.present ? data.rating.value : this.rating,
      previousIntervalDays: data.previousIntervalDays.present
          ? data.previousIntervalDays.value
          : this.previousIntervalDays,
      newIntervalDays: data.newIntervalDays.present
          ? data.newIntervalDays.value
          : this.newIntervalDays,
      newEaseFactor: data.newEaseFactor.present
          ? data.newEaseFactor.value
          : this.newEaseFactor,
      responseTimeMs: data.responseTimeMs.present
          ? data.responseTimeMs.value
          : this.responseTimeMs,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalFlashcardReview(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('flashcardId: $flashcardId, ')
          ..write('deckId: $deckId, ')
          ..write('rating: $rating, ')
          ..write('previousIntervalDays: $previousIntervalDays, ')
          ..write('newIntervalDays: $newIntervalDays, ')
          ..write('newEaseFactor: $newEaseFactor, ')
          ..write('responseTimeMs: $responseTimeMs, ')
          ..write('reviewedAt: $reviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    flashcardId,
    deckId,
    rating,
    previousIntervalDays,
    newIntervalDays,
    newEaseFactor,
    responseTimeMs,
    reviewedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalFlashcardReview &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.flashcardId == this.flashcardId &&
          other.deckId == this.deckId &&
          other.rating == this.rating &&
          other.previousIntervalDays == this.previousIntervalDays &&
          other.newIntervalDays == this.newIntervalDays &&
          other.newEaseFactor == this.newEaseFactor &&
          other.responseTimeMs == this.responseTimeMs &&
          other.reviewedAt == this.reviewedAt);
}

class LocalFlashcardReviewsCompanion
    extends UpdateCompanion<LocalFlashcardReview> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> flashcardId;
  final Value<String> deckId;
  final Value<String> rating;
  final Value<int> previousIntervalDays;
  final Value<int> newIntervalDays;
  final Value<double> newEaseFactor;
  final Value<int?> responseTimeMs;
  final Value<String> reviewedAt;
  final Value<int> rowid;
  const LocalFlashcardReviewsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.flashcardId = const Value.absent(),
    this.deckId = const Value.absent(),
    this.rating = const Value.absent(),
    this.previousIntervalDays = const Value.absent(),
    this.newIntervalDays = const Value.absent(),
    this.newEaseFactor = const Value.absent(),
    this.responseTimeMs = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalFlashcardReviewsCompanion.insert({
    required String id,
    required String userId,
    required String flashcardId,
    required String deckId,
    required String rating,
    required int previousIntervalDays,
    required int newIntervalDays,
    required double newEaseFactor,
    this.responseTimeMs = const Value.absent(),
    required String reviewedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       flashcardId = Value(flashcardId),
       deckId = Value(deckId),
       rating = Value(rating),
       previousIntervalDays = Value(previousIntervalDays),
       newIntervalDays = Value(newIntervalDays),
       newEaseFactor = Value(newEaseFactor),
       reviewedAt = Value(reviewedAt);
  static Insertable<LocalFlashcardReview> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? flashcardId,
    Expression<String>? deckId,
    Expression<String>? rating,
    Expression<int>? previousIntervalDays,
    Expression<int>? newIntervalDays,
    Expression<double>? newEaseFactor,
    Expression<int>? responseTimeMs,
    Expression<String>? reviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (flashcardId != null) 'flashcard_id': flashcardId,
      if (deckId != null) 'deck_id': deckId,
      if (rating != null) 'rating': rating,
      if (previousIntervalDays != null)
        'previous_interval_days': previousIntervalDays,
      if (newIntervalDays != null) 'new_interval_days': newIntervalDays,
      if (newEaseFactor != null) 'new_ease_factor': newEaseFactor,
      if (responseTimeMs != null) 'response_time_ms': responseTimeMs,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalFlashcardReviewsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? flashcardId,
    Value<String>? deckId,
    Value<String>? rating,
    Value<int>? previousIntervalDays,
    Value<int>? newIntervalDays,
    Value<double>? newEaseFactor,
    Value<int?>? responseTimeMs,
    Value<String>? reviewedAt,
    Value<int>? rowid,
  }) {
    return LocalFlashcardReviewsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      flashcardId: flashcardId ?? this.flashcardId,
      deckId: deckId ?? this.deckId,
      rating: rating ?? this.rating,
      previousIntervalDays: previousIntervalDays ?? this.previousIntervalDays,
      newIntervalDays: newIntervalDays ?? this.newIntervalDays,
      newEaseFactor: newEaseFactor ?? this.newEaseFactor,
      responseTimeMs: responseTimeMs ?? this.responseTimeMs,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (flashcardId.present) {
      map['flashcard_id'] = Variable<String>(flashcardId.value);
    }
    if (deckId.present) {
      map['deck_id'] = Variable<String>(deckId.value);
    }
    if (rating.present) {
      map['rating'] = Variable<String>(rating.value);
    }
    if (previousIntervalDays.present) {
      map['previous_interval_days'] = Variable<int>(previousIntervalDays.value);
    }
    if (newIntervalDays.present) {
      map['new_interval_days'] = Variable<int>(newIntervalDays.value);
    }
    if (newEaseFactor.present) {
      map['new_ease_factor'] = Variable<double>(newEaseFactor.value);
    }
    if (responseTimeMs.present) {
      map['response_time_ms'] = Variable<int>(responseTimeMs.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<String>(reviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalFlashcardReviewsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('flashcardId: $flashcardId, ')
          ..write('deckId: $deckId, ')
          ..write('rating: $rating, ')
          ..write('previousIntervalDays: $previousIntervalDays, ')
          ..write('newIntervalDays: $newIntervalDays, ')
          ..write('newEaseFactor: $newEaseFactor, ')
          ..write('responseTimeMs: $responseTimeMs, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalQuizzesTable extends LocalQuizzes
    with TableInfo<$LocalQuizzesTable, LocalQuizze> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalQuizzesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deckIdMeta = const VerificationMeta('deckId');
  @override
  late final GeneratedColumn<String> deckId = GeneratedColumn<String>(
    'deck_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    noteId,
    deckId,
    title,
    source,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quizzes';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalQuizze> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    }
    if (data.containsKey('deck_id')) {
      context.handle(
        _deckIdMeta,
        deckId.isAcceptableOrUnknown(data['deck_id']!, _deckIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalQuizze map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalQuizze(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      ),
      deckId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deck_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalQuizzesTable createAlias(String alias) {
    return $LocalQuizzesTable(attachedDatabase, alias);
  }
}

class LocalQuizze extends DataClass implements Insertable<LocalQuizze> {
  final String id;
  final String userId;
  final String? noteId;
  final String? deckId;
  final String title;
  final String source;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalQuizze({
    required this.id,
    required this.userId,
    this.noteId,
    this.deckId,
    required this.title,
    required this.source,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || noteId != null) {
      map['note_id'] = Variable<String>(noteId);
    }
    if (!nullToAbsent || deckId != null) {
      map['deck_id'] = Variable<String>(deckId);
    }
    map['title'] = Variable<String>(title);
    map['source'] = Variable<String>(source);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalQuizzesCompanion toCompanion(bool nullToAbsent) {
    return LocalQuizzesCompanion(
      id: Value(id),
      userId: Value(userId),
      noteId: noteId == null && nullToAbsent
          ? const Value.absent()
          : Value(noteId),
      deckId: deckId == null && nullToAbsent
          ? const Value.absent()
          : Value(deckId),
      title: Value(title),
      source: Value(source),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalQuizze.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalQuizze(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      noteId: serializer.fromJson<String?>(json['noteId']),
      deckId: serializer.fromJson<String?>(json['deckId']),
      title: serializer.fromJson<String>(json['title']),
      source: serializer.fromJson<String>(json['source']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'noteId': serializer.toJson<String?>(noteId),
      'deckId': serializer.toJson<String?>(deckId),
      'title': serializer.toJson<String>(title),
      'source': serializer.toJson<String>(source),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalQuizze copyWith({
    String? id,
    String? userId,
    Value<String?> noteId = const Value.absent(),
    Value<String?> deckId = const Value.absent(),
    String? title,
    String? source,
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalQuizze(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    noteId: noteId.present ? noteId.value : this.noteId,
    deckId: deckId.present ? deckId.value : this.deckId,
    title: title ?? this.title,
    source: source ?? this.source,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalQuizze copyWithCompanion(LocalQuizzesCompanion data) {
    return LocalQuizze(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      deckId: data.deckId.present ? data.deckId.value : this.deckId,
      title: data.title.present ? data.title.value : this.title,
      source: data.source.present ? data.source.value : this.source,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuizze(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('noteId: $noteId, ')
          ..write('deckId: $deckId, ')
          ..write('title: $title, ')
          ..write('source: $source, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    noteId,
    deckId,
    title,
    source,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalQuizze &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.noteId == this.noteId &&
          other.deckId == this.deckId &&
          other.title == this.title &&
          other.source == this.source &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalQuizzesCompanion extends UpdateCompanion<LocalQuizze> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> noteId;
  final Value<String?> deckId;
  final Value<String> title;
  final Value<String> source;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalQuizzesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.noteId = const Value.absent(),
    this.deckId = const Value.absent(),
    this.title = const Value.absent(),
    this.source = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalQuizzesCompanion.insert({
    required String id,
    required String userId,
    this.noteId = const Value.absent(),
    this.deckId = const Value.absent(),
    required String title,
    this.source = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalQuizze> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? noteId,
    Expression<String>? deckId,
    Expression<String>? title,
    Expression<String>? source,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (noteId != null) 'note_id': noteId,
      if (deckId != null) 'deck_id': deckId,
      if (title != null) 'title': title,
      if (source != null) 'source': source,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalQuizzesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? noteId,
    Value<String?>? deckId,
    Value<String>? title,
    Value<String>? source,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalQuizzesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      noteId: noteId ?? this.noteId,
      deckId: deckId ?? this.deckId,
      title: title ?? this.title,
      source: source ?? this.source,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (deckId.present) {
      map['deck_id'] = Variable<String>(deckId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuizzesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('noteId: $noteId, ')
          ..write('deckId: $deckId, ')
          ..write('title: $title, ')
          ..write('source: $source, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalQuizQuestionsTable extends LocalQuizQuestions
    with TableInfo<$LocalQuizQuestionsTable, LocalQuizQuestion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalQuizQuestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quizIdMeta = const VerificationMeta('quizId');
  @override
  late final GeneratedColumn<String> quizId = GeneratedColumn<String>(
    'quiz_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questionTypeMeta = const VerificationMeta(
    'questionType',
  );
  @override
  late final GeneratedColumn<String> questionType = GeneratedColumn<String>(
    'question_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptMeta = const VerificationMeta('prompt');
  @override
  late final GeneratedColumn<String> prompt = GeneratedColumn<String>(
    'prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _optionsJsonMeta = const VerificationMeta(
    'optionsJson',
  );
  @override
  late final GeneratedColumn<String> optionsJson = GeneratedColumn<String>(
    'options_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _correctOptionIndexMeta =
      const VerificationMeta('correctOptionIndex');
  @override
  late final GeneratedColumn<int> correctOptionIndex = GeneratedColumn<int>(
    'correct_option_index',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _acceptedAnswersJsonMeta =
      const VerificationMeta('acceptedAnswersJson');
  @override
  late final GeneratedColumn<String> acceptedAnswersJson =
      GeneratedColumn<String>(
        'accepted_answers_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _explanationMeta = const VerificationMeta(
    'explanation',
  );
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
    'explanation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    quizId,
    questionType,
    prompt,
    optionsJson,
    correctOptionIndex,
    acceptedAnswersJson,
    explanation,
    position,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quiz_questions';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalQuizQuestion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('quiz_id')) {
      context.handle(
        _quizIdMeta,
        quizId.isAcceptableOrUnknown(data['quiz_id']!, _quizIdMeta),
      );
    } else if (isInserting) {
      context.missing(_quizIdMeta);
    }
    if (data.containsKey('question_type')) {
      context.handle(
        _questionTypeMeta,
        questionType.isAcceptableOrUnknown(
          data['question_type']!,
          _questionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_questionTypeMeta);
    }
    if (data.containsKey('prompt')) {
      context.handle(
        _promptMeta,
        prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta),
      );
    } else if (isInserting) {
      context.missing(_promptMeta);
    }
    if (data.containsKey('options_json')) {
      context.handle(
        _optionsJsonMeta,
        optionsJson.isAcceptableOrUnknown(
          data['options_json']!,
          _optionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('correct_option_index')) {
      context.handle(
        _correctOptionIndexMeta,
        correctOptionIndex.isAcceptableOrUnknown(
          data['correct_option_index']!,
          _correctOptionIndexMeta,
        ),
      );
    }
    if (data.containsKey('accepted_answers_json')) {
      context.handle(
        _acceptedAnswersJsonMeta,
        acceptedAnswersJson.isAcceptableOrUnknown(
          data['accepted_answers_json']!,
          _acceptedAnswersJsonMeta,
        ),
      );
    }
    if (data.containsKey('explanation')) {
      context.handle(
        _explanationMeta,
        explanation.isAcceptableOrUnknown(
          data['explanation']!,
          _explanationMeta,
        ),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalQuizQuestion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalQuizQuestion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      quizId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiz_id'],
      )!,
      questionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_type'],
      )!,
      prompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt'],
      )!,
      optionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}options_json'],
      ),
      correctOptionIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_option_index'],
      ),
      acceptedAnswersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accepted_answers_json'],
      ),
      explanation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalQuizQuestionsTable createAlias(String alias) {
    return $LocalQuizQuestionsTable(attachedDatabase, alias);
  }
}

class LocalQuizQuestion extends DataClass
    implements Insertable<LocalQuizQuestion> {
  final String id;
  final String userId;
  final String quizId;
  final String questionType;
  final String prompt;
  final String? optionsJson;
  final int? correctOptionIndex;
  final String? acceptedAnswersJson;
  final String? explanation;
  final int position;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalQuizQuestion({
    required this.id,
    required this.userId,
    required this.quizId,
    required this.questionType,
    required this.prompt,
    this.optionsJson,
    this.correctOptionIndex,
    this.acceptedAnswersJson,
    this.explanation,
    required this.position,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['quiz_id'] = Variable<String>(quizId);
    map['question_type'] = Variable<String>(questionType);
    map['prompt'] = Variable<String>(prompt);
    if (!nullToAbsent || optionsJson != null) {
      map['options_json'] = Variable<String>(optionsJson);
    }
    if (!nullToAbsent || correctOptionIndex != null) {
      map['correct_option_index'] = Variable<int>(correctOptionIndex);
    }
    if (!nullToAbsent || acceptedAnswersJson != null) {
      map['accepted_answers_json'] = Variable<String>(acceptedAnswersJson);
    }
    if (!nullToAbsent || explanation != null) {
      map['explanation'] = Variable<String>(explanation);
    }
    map['position'] = Variable<int>(position);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalQuizQuestionsCompanion toCompanion(bool nullToAbsent) {
    return LocalQuizQuestionsCompanion(
      id: Value(id),
      userId: Value(userId),
      quizId: Value(quizId),
      questionType: Value(questionType),
      prompt: Value(prompt),
      optionsJson: optionsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(optionsJson),
      correctOptionIndex: correctOptionIndex == null && nullToAbsent
          ? const Value.absent()
          : Value(correctOptionIndex),
      acceptedAnswersJson: acceptedAnswersJson == null && nullToAbsent
          ? const Value.absent()
          : Value(acceptedAnswersJson),
      explanation: explanation == null && nullToAbsent
          ? const Value.absent()
          : Value(explanation),
      position: Value(position),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalQuizQuestion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalQuizQuestion(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      quizId: serializer.fromJson<String>(json['quizId']),
      questionType: serializer.fromJson<String>(json['questionType']),
      prompt: serializer.fromJson<String>(json['prompt']),
      optionsJson: serializer.fromJson<String?>(json['optionsJson']),
      correctOptionIndex: serializer.fromJson<int?>(json['correctOptionIndex']),
      acceptedAnswersJson: serializer.fromJson<String?>(
        json['acceptedAnswersJson'],
      ),
      explanation: serializer.fromJson<String?>(json['explanation']),
      position: serializer.fromJson<int>(json['position']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'quizId': serializer.toJson<String>(quizId),
      'questionType': serializer.toJson<String>(questionType),
      'prompt': serializer.toJson<String>(prompt),
      'optionsJson': serializer.toJson<String?>(optionsJson),
      'correctOptionIndex': serializer.toJson<int?>(correctOptionIndex),
      'acceptedAnswersJson': serializer.toJson<String?>(acceptedAnswersJson),
      'explanation': serializer.toJson<String?>(explanation),
      'position': serializer.toJson<int>(position),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalQuizQuestion copyWith({
    String? id,
    String? userId,
    String? quizId,
    String? questionType,
    String? prompt,
    Value<String?> optionsJson = const Value.absent(),
    Value<int?> correctOptionIndex = const Value.absent(),
    Value<String?> acceptedAnswersJson = const Value.absent(),
    Value<String?> explanation = const Value.absent(),
    int? position,
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalQuizQuestion(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    quizId: quizId ?? this.quizId,
    questionType: questionType ?? this.questionType,
    prompt: prompt ?? this.prompt,
    optionsJson: optionsJson.present ? optionsJson.value : this.optionsJson,
    correctOptionIndex: correctOptionIndex.present
        ? correctOptionIndex.value
        : this.correctOptionIndex,
    acceptedAnswersJson: acceptedAnswersJson.present
        ? acceptedAnswersJson.value
        : this.acceptedAnswersJson,
    explanation: explanation.present ? explanation.value : this.explanation,
    position: position ?? this.position,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalQuizQuestion copyWithCompanion(LocalQuizQuestionsCompanion data) {
    return LocalQuizQuestion(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      quizId: data.quizId.present ? data.quizId.value : this.quizId,
      questionType: data.questionType.present
          ? data.questionType.value
          : this.questionType,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      optionsJson: data.optionsJson.present
          ? data.optionsJson.value
          : this.optionsJson,
      correctOptionIndex: data.correctOptionIndex.present
          ? data.correctOptionIndex.value
          : this.correctOptionIndex,
      acceptedAnswersJson: data.acceptedAnswersJson.present
          ? data.acceptedAnswersJson.value
          : this.acceptedAnswersJson,
      explanation: data.explanation.present
          ? data.explanation.value
          : this.explanation,
      position: data.position.present ? data.position.value : this.position,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuizQuestion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('quizId: $quizId, ')
          ..write('questionType: $questionType, ')
          ..write('prompt: $prompt, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('correctOptionIndex: $correctOptionIndex, ')
          ..write('acceptedAnswersJson: $acceptedAnswersJson, ')
          ..write('explanation: $explanation, ')
          ..write('position: $position, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    quizId,
    questionType,
    prompt,
    optionsJson,
    correctOptionIndex,
    acceptedAnswersJson,
    explanation,
    position,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalQuizQuestion &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.quizId == this.quizId &&
          other.questionType == this.questionType &&
          other.prompt == this.prompt &&
          other.optionsJson == this.optionsJson &&
          other.correctOptionIndex == this.correctOptionIndex &&
          other.acceptedAnswersJson == this.acceptedAnswersJson &&
          other.explanation == this.explanation &&
          other.position == this.position &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalQuizQuestionsCompanion extends UpdateCompanion<LocalQuizQuestion> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> quizId;
  final Value<String> questionType;
  final Value<String> prompt;
  final Value<String?> optionsJson;
  final Value<int?> correctOptionIndex;
  final Value<String?> acceptedAnswersJson;
  final Value<String?> explanation;
  final Value<int> position;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalQuizQuestionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.quizId = const Value.absent(),
    this.questionType = const Value.absent(),
    this.prompt = const Value.absent(),
    this.optionsJson = const Value.absent(),
    this.correctOptionIndex = const Value.absent(),
    this.acceptedAnswersJson = const Value.absent(),
    this.explanation = const Value.absent(),
    this.position = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalQuizQuestionsCompanion.insert({
    required String id,
    required String userId,
    required String quizId,
    required String questionType,
    required String prompt,
    this.optionsJson = const Value.absent(),
    this.correctOptionIndex = const Value.absent(),
    this.acceptedAnswersJson = const Value.absent(),
    this.explanation = const Value.absent(),
    this.position = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       quizId = Value(quizId),
       questionType = Value(questionType),
       prompt = Value(prompt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalQuizQuestion> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? quizId,
    Expression<String>? questionType,
    Expression<String>? prompt,
    Expression<String>? optionsJson,
    Expression<int>? correctOptionIndex,
    Expression<String>? acceptedAnswersJson,
    Expression<String>? explanation,
    Expression<int>? position,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (quizId != null) 'quiz_id': quizId,
      if (questionType != null) 'question_type': questionType,
      if (prompt != null) 'prompt': prompt,
      if (optionsJson != null) 'options_json': optionsJson,
      if (correctOptionIndex != null)
        'correct_option_index': correctOptionIndex,
      if (acceptedAnswersJson != null)
        'accepted_answers_json': acceptedAnswersJson,
      if (explanation != null) 'explanation': explanation,
      if (position != null) 'position': position,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalQuizQuestionsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? quizId,
    Value<String>? questionType,
    Value<String>? prompt,
    Value<String?>? optionsJson,
    Value<int?>? correctOptionIndex,
    Value<String?>? acceptedAnswersJson,
    Value<String?>? explanation,
    Value<int>? position,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalQuizQuestionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      quizId: quizId ?? this.quizId,
      questionType: questionType ?? this.questionType,
      prompt: prompt ?? this.prompt,
      optionsJson: optionsJson ?? this.optionsJson,
      correctOptionIndex: correctOptionIndex ?? this.correctOptionIndex,
      acceptedAnswersJson: acceptedAnswersJson ?? this.acceptedAnswersJson,
      explanation: explanation ?? this.explanation,
      position: position ?? this.position,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (quizId.present) {
      map['quiz_id'] = Variable<String>(quizId.value);
    }
    if (questionType.present) {
      map['question_type'] = Variable<String>(questionType.value);
    }
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (optionsJson.present) {
      map['options_json'] = Variable<String>(optionsJson.value);
    }
    if (correctOptionIndex.present) {
      map['correct_option_index'] = Variable<int>(correctOptionIndex.value);
    }
    if (acceptedAnswersJson.present) {
      map['accepted_answers_json'] = Variable<String>(
        acceptedAnswersJson.value,
      );
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuizQuestionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('quizId: $quizId, ')
          ..write('questionType: $questionType, ')
          ..write('prompt: $prompt, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('correctOptionIndex: $correctOptionIndex, ')
          ..write('acceptedAnswersJson: $acceptedAnswersJson, ')
          ..write('explanation: $explanation, ')
          ..write('position: $position, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalQuizAttemptsTable extends LocalQuizAttempts
    with TableInfo<$LocalQuizAttemptsTable, LocalQuizAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalQuizAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quizIdMeta = const VerificationMeta('quizId');
  @override
  late final GeneratedColumn<String> quizId = GeneratedColumn<String>(
    'quiz_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalQuestionsMeta = const VerificationMeta(
    'totalQuestions',
  );
  @override
  late final GeneratedColumn<int> totalQuestions = GeneratedColumn<int>(
    'total_questions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctCountMeta = const VerificationMeta(
    'correctCount',
  );
  @override
  late final GeneratedColumn<int> correctCount = GeneratedColumn<int>(
    'correct_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scorePercentMeta = const VerificationMeta(
    'scorePercent',
  );
  @override
  late final GeneratedColumn<double> scorePercent = GeneratedColumn<double>(
    'score_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecMeta = const VerificationMeta(
    'durationSec',
  );
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
    'duration_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<String> startedAt = GeneratedColumn<String>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<String> completedAt = GeneratedColumn<String>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    quizId,
    totalQuestions,
    correctCount,
    scorePercent,
    durationSec,
    startedAt,
    completedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quiz_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalQuizAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('quiz_id')) {
      context.handle(
        _quizIdMeta,
        quizId.isAcceptableOrUnknown(data['quiz_id']!, _quizIdMeta),
      );
    } else if (isInserting) {
      context.missing(_quizIdMeta);
    }
    if (data.containsKey('total_questions')) {
      context.handle(
        _totalQuestionsMeta,
        totalQuestions.isAcceptableOrUnknown(
          data['total_questions']!,
          _totalQuestionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalQuestionsMeta);
    }
    if (data.containsKey('correct_count')) {
      context.handle(
        _correctCountMeta,
        correctCount.isAcceptableOrUnknown(
          data['correct_count']!,
          _correctCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correctCountMeta);
    }
    if (data.containsKey('score_percent')) {
      context.handle(
        _scorePercentMeta,
        scorePercent.isAcceptableOrUnknown(
          data['score_percent']!,
          _scorePercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scorePercentMeta);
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
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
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
  LocalQuizAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalQuizAttempt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      quizId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiz_id'],
      )!,
      totalQuestions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_questions'],
      )!,
      correctCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_count'],
      )!,
      scorePercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score_percent'],
      )!,
      durationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_sec'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}started_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalQuizAttemptsTable createAlias(String alias) {
    return $LocalQuizAttemptsTable(attachedDatabase, alias);
  }
}

class LocalQuizAttempt extends DataClass
    implements Insertable<LocalQuizAttempt> {
  final String id;
  final String userId;
  final String quizId;
  final int totalQuestions;
  final int correctCount;
  final double scorePercent;
  final int durationSec;
  final String startedAt;
  final String completedAt;
  final String createdAt;
  const LocalQuizAttempt({
    required this.id,
    required this.userId,
    required this.quizId,
    required this.totalQuestions,
    required this.correctCount,
    required this.scorePercent,
    required this.durationSec,
    required this.startedAt,
    required this.completedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['quiz_id'] = Variable<String>(quizId);
    map['total_questions'] = Variable<int>(totalQuestions);
    map['correct_count'] = Variable<int>(correctCount);
    map['score_percent'] = Variable<double>(scorePercent);
    map['duration_sec'] = Variable<int>(durationSec);
    map['started_at'] = Variable<String>(startedAt);
    map['completed_at'] = Variable<String>(completedAt);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  LocalQuizAttemptsCompanion toCompanion(bool nullToAbsent) {
    return LocalQuizAttemptsCompanion(
      id: Value(id),
      userId: Value(userId),
      quizId: Value(quizId),
      totalQuestions: Value(totalQuestions),
      correctCount: Value(correctCount),
      scorePercent: Value(scorePercent),
      durationSec: Value(durationSec),
      startedAt: Value(startedAt),
      completedAt: Value(completedAt),
      createdAt: Value(createdAt),
    );
  }

  factory LocalQuizAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalQuizAttempt(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      quizId: serializer.fromJson<String>(json['quizId']),
      totalQuestions: serializer.fromJson<int>(json['totalQuestions']),
      correctCount: serializer.fromJson<int>(json['correctCount']),
      scorePercent: serializer.fromJson<double>(json['scorePercent']),
      durationSec: serializer.fromJson<int>(json['durationSec']),
      startedAt: serializer.fromJson<String>(json['startedAt']),
      completedAt: serializer.fromJson<String>(json['completedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'quizId': serializer.toJson<String>(quizId),
      'totalQuestions': serializer.toJson<int>(totalQuestions),
      'correctCount': serializer.toJson<int>(correctCount),
      'scorePercent': serializer.toJson<double>(scorePercent),
      'durationSec': serializer.toJson<int>(durationSec),
      'startedAt': serializer.toJson<String>(startedAt),
      'completedAt': serializer.toJson<String>(completedAt),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  LocalQuizAttempt copyWith({
    String? id,
    String? userId,
    String? quizId,
    int? totalQuestions,
    int? correctCount,
    double? scorePercent,
    int? durationSec,
    String? startedAt,
    String? completedAt,
    String? createdAt,
  }) => LocalQuizAttempt(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    quizId: quizId ?? this.quizId,
    totalQuestions: totalQuestions ?? this.totalQuestions,
    correctCount: correctCount ?? this.correctCount,
    scorePercent: scorePercent ?? this.scorePercent,
    durationSec: durationSec ?? this.durationSec,
    startedAt: startedAt ?? this.startedAt,
    completedAt: completedAt ?? this.completedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalQuizAttempt copyWithCompanion(LocalQuizAttemptsCompanion data) {
    return LocalQuizAttempt(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      quizId: data.quizId.present ? data.quizId.value : this.quizId,
      totalQuestions: data.totalQuestions.present
          ? data.totalQuestions.value
          : this.totalQuestions,
      correctCount: data.correctCount.present
          ? data.correctCount.value
          : this.correctCount,
      scorePercent: data.scorePercent.present
          ? data.scorePercent.value
          : this.scorePercent,
      durationSec: data.durationSec.present
          ? data.durationSec.value
          : this.durationSec,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuizAttempt(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('quizId: $quizId, ')
          ..write('totalQuestions: $totalQuestions, ')
          ..write('correctCount: $correctCount, ')
          ..write('scorePercent: $scorePercent, ')
          ..write('durationSec: $durationSec, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    quizId,
    totalQuestions,
    correctCount,
    scorePercent,
    durationSec,
    startedAt,
    completedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalQuizAttempt &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.quizId == this.quizId &&
          other.totalQuestions == this.totalQuestions &&
          other.correctCount == this.correctCount &&
          other.scorePercent == this.scorePercent &&
          other.durationSec == this.durationSec &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.createdAt == this.createdAt);
}

class LocalQuizAttemptsCompanion extends UpdateCompanion<LocalQuizAttempt> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> quizId;
  final Value<int> totalQuestions;
  final Value<int> correctCount;
  final Value<double> scorePercent;
  final Value<int> durationSec;
  final Value<String> startedAt;
  final Value<String> completedAt;
  final Value<String> createdAt;
  final Value<int> rowid;
  const LocalQuizAttemptsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.quizId = const Value.absent(),
    this.totalQuestions = const Value.absent(),
    this.correctCount = const Value.absent(),
    this.scorePercent = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalQuizAttemptsCompanion.insert({
    required String id,
    required String userId,
    required String quizId,
    required int totalQuestions,
    required int correctCount,
    required double scorePercent,
    this.durationSec = const Value.absent(),
    required String startedAt,
    required String completedAt,
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       quizId = Value(quizId),
       totalQuestions = Value(totalQuestions),
       correctCount = Value(correctCount),
       scorePercent = Value(scorePercent),
       startedAt = Value(startedAt),
       completedAt = Value(completedAt),
       createdAt = Value(createdAt);
  static Insertable<LocalQuizAttempt> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? quizId,
    Expression<int>? totalQuestions,
    Expression<int>? correctCount,
    Expression<double>? scorePercent,
    Expression<int>? durationSec,
    Expression<String>? startedAt,
    Expression<String>? completedAt,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (quizId != null) 'quiz_id': quizId,
      if (totalQuestions != null) 'total_questions': totalQuestions,
      if (correctCount != null) 'correct_count': correctCount,
      if (scorePercent != null) 'score_percent': scorePercent,
      if (durationSec != null) 'duration_sec': durationSec,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalQuizAttemptsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? quizId,
    Value<int>? totalQuestions,
    Value<int>? correctCount,
    Value<double>? scorePercent,
    Value<int>? durationSec,
    Value<String>? startedAt,
    Value<String>? completedAt,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return LocalQuizAttemptsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      quizId: quizId ?? this.quizId,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      correctCount: correctCount ?? this.correctCount,
      scorePercent: scorePercent ?? this.scorePercent,
      durationSec: durationSec ?? this.durationSec,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (quizId.present) {
      map['quiz_id'] = Variable<String>(quizId.value);
    }
    if (totalQuestions.present) {
      map['total_questions'] = Variable<int>(totalQuestions.value);
    }
    if (correctCount.present) {
      map['correct_count'] = Variable<int>(correctCount.value);
    }
    if (scorePercent.present) {
      map['score_percent'] = Variable<double>(scorePercent.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<String>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<String>(completedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuizAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('quizId: $quizId, ')
          ..write('totalQuestions: $totalQuestions, ')
          ..write('correctCount: $correctCount, ')
          ..write('scorePercent: $scorePercent, ')
          ..write('durationSec: $durationSec, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalQuizAttemptAnswersTable extends LocalQuizAttemptAnswers
    with TableInfo<$LocalQuizAttemptAnswersTable, LocalQuizAttemptAnswer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalQuizAttemptAnswersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptIdMeta = const VerificationMeta(
    'attemptId',
  );
  @override
  late final GeneratedColumn<String> attemptId = GeneratedColumn<String>(
    'attempt_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<String> questionId = GeneratedColumn<String>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selectedOptionIndexMeta =
      const VerificationMeta('selectedOptionIndex');
  @override
  late final GeneratedColumn<int> selectedOptionIndex = GeneratedColumn<int>(
    'selected_option_index',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _answerTextMeta = const VerificationMeta(
    'answerText',
  );
  @override
  late final GeneratedColumn<String> answerText = GeneratedColumn<String>(
    'answer_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCorrectMeta = const VerificationMeta(
    'isCorrect',
  );
  @override
  late final GeneratedColumn<bool> isCorrect = GeneratedColumn<bool>(
    'is_correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    attemptId,
    questionId,
    selectedOptionIndex,
    answerText,
    isCorrect,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quiz_attempt_answers';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalQuizAttemptAnswer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('attempt_id')) {
      context.handle(
        _attemptIdMeta,
        attemptId.isAcceptableOrUnknown(data['attempt_id']!, _attemptIdMeta),
      );
    } else if (isInserting) {
      context.missing(_attemptIdMeta);
    }
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('selected_option_index')) {
      context.handle(
        _selectedOptionIndexMeta,
        selectedOptionIndex.isAcceptableOrUnknown(
          data['selected_option_index']!,
          _selectedOptionIndexMeta,
        ),
      );
    }
    if (data.containsKey('answer_text')) {
      context.handle(
        _answerTextMeta,
        answerText.isAcceptableOrUnknown(data['answer_text']!, _answerTextMeta),
      );
    }
    if (data.containsKey('is_correct')) {
      context.handle(
        _isCorrectMeta,
        isCorrect.isAcceptableOrUnknown(data['is_correct']!, _isCorrectMeta),
      );
    } else if (isInserting) {
      context.missing(_isCorrectMeta);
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
  LocalQuizAttemptAnswer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalQuizAttemptAnswer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      attemptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attempt_id'],
      )!,
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_id'],
      )!,
      selectedOptionIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_option_index'],
      ),
      answerText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer_text'],
      ),
      isCorrect: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_correct'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalQuizAttemptAnswersTable createAlias(String alias) {
    return $LocalQuizAttemptAnswersTable(attachedDatabase, alias);
  }
}

class LocalQuizAttemptAnswer extends DataClass
    implements Insertable<LocalQuizAttemptAnswer> {
  final String id;
  final String userId;
  final String attemptId;
  final String questionId;
  final int? selectedOptionIndex;
  final String? answerText;
  final bool isCorrect;
  final String createdAt;
  const LocalQuizAttemptAnswer({
    required this.id,
    required this.userId,
    required this.attemptId,
    required this.questionId,
    this.selectedOptionIndex,
    this.answerText,
    required this.isCorrect,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['attempt_id'] = Variable<String>(attemptId);
    map['question_id'] = Variable<String>(questionId);
    if (!nullToAbsent || selectedOptionIndex != null) {
      map['selected_option_index'] = Variable<int>(selectedOptionIndex);
    }
    if (!nullToAbsent || answerText != null) {
      map['answer_text'] = Variable<String>(answerText);
    }
    map['is_correct'] = Variable<bool>(isCorrect);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  LocalQuizAttemptAnswersCompanion toCompanion(bool nullToAbsent) {
    return LocalQuizAttemptAnswersCompanion(
      id: Value(id),
      userId: Value(userId),
      attemptId: Value(attemptId),
      questionId: Value(questionId),
      selectedOptionIndex: selectedOptionIndex == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedOptionIndex),
      answerText: answerText == null && nullToAbsent
          ? const Value.absent()
          : Value(answerText),
      isCorrect: Value(isCorrect),
      createdAt: Value(createdAt),
    );
  }

  factory LocalQuizAttemptAnswer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalQuizAttemptAnswer(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      attemptId: serializer.fromJson<String>(json['attemptId']),
      questionId: serializer.fromJson<String>(json['questionId']),
      selectedOptionIndex: serializer.fromJson<int?>(
        json['selectedOptionIndex'],
      ),
      answerText: serializer.fromJson<String?>(json['answerText']),
      isCorrect: serializer.fromJson<bool>(json['isCorrect']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'attemptId': serializer.toJson<String>(attemptId),
      'questionId': serializer.toJson<String>(questionId),
      'selectedOptionIndex': serializer.toJson<int?>(selectedOptionIndex),
      'answerText': serializer.toJson<String?>(answerText),
      'isCorrect': serializer.toJson<bool>(isCorrect),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  LocalQuizAttemptAnswer copyWith({
    String? id,
    String? userId,
    String? attemptId,
    String? questionId,
    Value<int?> selectedOptionIndex = const Value.absent(),
    Value<String?> answerText = const Value.absent(),
    bool? isCorrect,
    String? createdAt,
  }) => LocalQuizAttemptAnswer(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    attemptId: attemptId ?? this.attemptId,
    questionId: questionId ?? this.questionId,
    selectedOptionIndex: selectedOptionIndex.present
        ? selectedOptionIndex.value
        : this.selectedOptionIndex,
    answerText: answerText.present ? answerText.value : this.answerText,
    isCorrect: isCorrect ?? this.isCorrect,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalQuizAttemptAnswer copyWithCompanion(
    LocalQuizAttemptAnswersCompanion data,
  ) {
    return LocalQuizAttemptAnswer(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      attemptId: data.attemptId.present ? data.attemptId.value : this.attemptId,
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      selectedOptionIndex: data.selectedOptionIndex.present
          ? data.selectedOptionIndex.value
          : this.selectedOptionIndex,
      answerText: data.answerText.present
          ? data.answerText.value
          : this.answerText,
      isCorrect: data.isCorrect.present ? data.isCorrect.value : this.isCorrect,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuizAttemptAnswer(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('attemptId: $attemptId, ')
          ..write('questionId: $questionId, ')
          ..write('selectedOptionIndex: $selectedOptionIndex, ')
          ..write('answerText: $answerText, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    attemptId,
    questionId,
    selectedOptionIndex,
    answerText,
    isCorrect,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalQuizAttemptAnswer &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.attemptId == this.attemptId &&
          other.questionId == this.questionId &&
          other.selectedOptionIndex == this.selectedOptionIndex &&
          other.answerText == this.answerText &&
          other.isCorrect == this.isCorrect &&
          other.createdAt == this.createdAt);
}

class LocalQuizAttemptAnswersCompanion
    extends UpdateCompanion<LocalQuizAttemptAnswer> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> attemptId;
  final Value<String> questionId;
  final Value<int?> selectedOptionIndex;
  final Value<String?> answerText;
  final Value<bool> isCorrect;
  final Value<String> createdAt;
  final Value<int> rowid;
  const LocalQuizAttemptAnswersCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.attemptId = const Value.absent(),
    this.questionId = const Value.absent(),
    this.selectedOptionIndex = const Value.absent(),
    this.answerText = const Value.absent(),
    this.isCorrect = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalQuizAttemptAnswersCompanion.insert({
    required String id,
    required String userId,
    required String attemptId,
    required String questionId,
    this.selectedOptionIndex = const Value.absent(),
    this.answerText = const Value.absent(),
    required bool isCorrect,
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       attemptId = Value(attemptId),
       questionId = Value(questionId),
       isCorrect = Value(isCorrect),
       createdAt = Value(createdAt);
  static Insertable<LocalQuizAttemptAnswer> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? attemptId,
    Expression<String>? questionId,
    Expression<int>? selectedOptionIndex,
    Expression<String>? answerText,
    Expression<bool>? isCorrect,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (attemptId != null) 'attempt_id': attemptId,
      if (questionId != null) 'question_id': questionId,
      if (selectedOptionIndex != null)
        'selected_option_index': selectedOptionIndex,
      if (answerText != null) 'answer_text': answerText,
      if (isCorrect != null) 'is_correct': isCorrect,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalQuizAttemptAnswersCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? attemptId,
    Value<String>? questionId,
    Value<int?>? selectedOptionIndex,
    Value<String?>? answerText,
    Value<bool>? isCorrect,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return LocalQuizAttemptAnswersCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      attemptId: attemptId ?? this.attemptId,
      questionId: questionId ?? this.questionId,
      selectedOptionIndex: selectedOptionIndex ?? this.selectedOptionIndex,
      answerText: answerText ?? this.answerText,
      isCorrect: isCorrect ?? this.isCorrect,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (attemptId.present) {
      map['attempt_id'] = Variable<String>(attemptId.value);
    }
    if (questionId.present) {
      map['question_id'] = Variable<String>(questionId.value);
    }
    if (selectedOptionIndex.present) {
      map['selected_option_index'] = Variable<int>(selectedOptionIndex.value);
    }
    if (answerText.present) {
      map['answer_text'] = Variable<String>(answerText.value);
    }
    if (isCorrect.present) {
      map['is_correct'] = Variable<bool>(isCorrect.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalQuizAttemptAnswersCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('attemptId: $attemptId, ')
          ..write('questionId: $questionId, ')
          ..write('selectedOptionIndex: $selectedOptionIndex, ')
          ..write('answerText: $answerText, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalPomodoroSessionsTable extends LocalPomodoroSessions
    with TableInfo<$LocalPomodoroSessionsTable, LocalPomodoroSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPomodoroSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientSessionIdMeta = const VerificationMeta(
    'clientSessionId',
  );
  @override
  late final GeneratedColumn<String> clientSessionId = GeneratedColumn<String>(
    'client_session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionTypeMeta = const VerificationMeta(
    'sessionType',
  );
  @override
  late final GeneratedColumn<String> sessionType = GeneratedColumn<String>(
    'session_type',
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
  static const VerificationMeta _subjectMeta = const VerificationMeta(
    'subject',
  );
  @override
  late final GeneratedColumn<String> subject = GeneratedColumn<String>(
    'subject',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deckIdMeta = const VerificationMeta('deckId');
  @override
  late final GeneratedColumn<String> deckId = GeneratedColumn<String>(
    'deck_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plannedDurationSecMeta =
      const VerificationMeta('plannedDurationSec');
  @override
  late final GeneratedColumn<int> plannedDurationSec = GeneratedColumn<int>(
    'planned_duration_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualDurationSecMeta = const VerificationMeta(
    'actualDurationSec',
  );
  @override
  late final GeneratedColumn<int> actualDurationSec = GeneratedColumn<int>(
    'actual_duration_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<String> startedAt = GeneratedColumn<String>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<String> endedAt = GeneratedColumn<String>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    clientSessionId,
    sessionType,
    status,
    subject,
    noteId,
    deckId,
    plannedDurationSec,
    actualDurationSec,
    startedAt,
    endedAt,
    localDate,
    timezone,
    createdAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pomodoro_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPomodoroSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('client_session_id')) {
      context.handle(
        _clientSessionIdMeta,
        clientSessionId.isAcceptableOrUnknown(
          data['client_session_id']!,
          _clientSessionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientSessionIdMeta);
    }
    if (data.containsKey('session_type')) {
      context.handle(
        _sessionTypeMeta,
        sessionType.isAcceptableOrUnknown(
          data['session_type']!,
          _sessionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionTypeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('subject')) {
      context.handle(
        _subjectMeta,
        subject.isAcceptableOrUnknown(data['subject']!, _subjectMeta),
      );
    }
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    }
    if (data.containsKey('deck_id')) {
      context.handle(
        _deckIdMeta,
        deckId.isAcceptableOrUnknown(data['deck_id']!, _deckIdMeta),
      );
    }
    if (data.containsKey('planned_duration_sec')) {
      context.handle(
        _plannedDurationSecMeta,
        plannedDurationSec.isAcceptableOrUnknown(
          data['planned_duration_sec']!,
          _plannedDurationSecMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedDurationSecMeta);
    }
    if (data.containsKey('actual_duration_sec')) {
      context.handle(
        _actualDurationSecMeta,
        actualDurationSec.isAcceptableOrUnknown(
          data['actual_duration_sec']!,
          _actualDurationSecMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualDurationSecMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    } else if (isInserting) {
      context.missing(_timezoneMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {userId, clientSessionId},
  ];
  @override
  LocalPomodoroSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPomodoroSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      clientSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_session_id'],
      )!,
      sessionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      subject: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject'],
      ),
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      ),
      deckId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deck_id'],
      ),
      plannedDurationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_duration_sec'],
      )!,
      actualDurationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_duration_sec'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ended_at'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalPomodoroSessionsTable createAlias(String alias) {
    return $LocalPomodoroSessionsTable(attachedDatabase, alias);
  }
}

class LocalPomodoroSession extends DataClass
    implements Insertable<LocalPomodoroSession> {
  final String id;
  final String userId;
  final String clientSessionId;
  final String sessionType;
  final String status;
  final String? subject;
  final String? noteId;
  final String? deckId;
  final int plannedDurationSec;
  final int actualDurationSec;
  final String startedAt;
  final String endedAt;
  final String localDate;
  final String timezone;
  final String createdAt;
  final String? deletedAt;
  const LocalPomodoroSession({
    required this.id,
    required this.userId,
    required this.clientSessionId,
    required this.sessionType,
    required this.status,
    this.subject,
    this.noteId,
    this.deckId,
    required this.plannedDurationSec,
    required this.actualDurationSec,
    required this.startedAt,
    required this.endedAt,
    required this.localDate,
    required this.timezone,
    required this.createdAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['client_session_id'] = Variable<String>(clientSessionId);
    map['session_type'] = Variable<String>(sessionType);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || subject != null) {
      map['subject'] = Variable<String>(subject);
    }
    if (!nullToAbsent || noteId != null) {
      map['note_id'] = Variable<String>(noteId);
    }
    if (!nullToAbsent || deckId != null) {
      map['deck_id'] = Variable<String>(deckId);
    }
    map['planned_duration_sec'] = Variable<int>(plannedDurationSec);
    map['actual_duration_sec'] = Variable<int>(actualDurationSec);
    map['started_at'] = Variable<String>(startedAt);
    map['ended_at'] = Variable<String>(endedAt);
    map['local_date'] = Variable<String>(localDate);
    map['timezone'] = Variable<String>(timezone);
    map['created_at'] = Variable<String>(createdAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalPomodoroSessionsCompanion toCompanion(bool nullToAbsent) {
    return LocalPomodoroSessionsCompanion(
      id: Value(id),
      userId: Value(userId),
      clientSessionId: Value(clientSessionId),
      sessionType: Value(sessionType),
      status: Value(status),
      subject: subject == null && nullToAbsent
          ? const Value.absent()
          : Value(subject),
      noteId: noteId == null && nullToAbsent
          ? const Value.absent()
          : Value(noteId),
      deckId: deckId == null && nullToAbsent
          ? const Value.absent()
          : Value(deckId),
      plannedDurationSec: Value(plannedDurationSec),
      actualDurationSec: Value(actualDurationSec),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      localDate: Value(localDate),
      timezone: Value(timezone),
      createdAt: Value(createdAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalPomodoroSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPomodoroSession(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      clientSessionId: serializer.fromJson<String>(json['clientSessionId']),
      sessionType: serializer.fromJson<String>(json['sessionType']),
      status: serializer.fromJson<String>(json['status']),
      subject: serializer.fromJson<String?>(json['subject']),
      noteId: serializer.fromJson<String?>(json['noteId']),
      deckId: serializer.fromJson<String?>(json['deckId']),
      plannedDurationSec: serializer.fromJson<int>(json['plannedDurationSec']),
      actualDurationSec: serializer.fromJson<int>(json['actualDurationSec']),
      startedAt: serializer.fromJson<String>(json['startedAt']),
      endedAt: serializer.fromJson<String>(json['endedAt']),
      localDate: serializer.fromJson<String>(json['localDate']),
      timezone: serializer.fromJson<String>(json['timezone']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'clientSessionId': serializer.toJson<String>(clientSessionId),
      'sessionType': serializer.toJson<String>(sessionType),
      'status': serializer.toJson<String>(status),
      'subject': serializer.toJson<String?>(subject),
      'noteId': serializer.toJson<String?>(noteId),
      'deckId': serializer.toJson<String?>(deckId),
      'plannedDurationSec': serializer.toJson<int>(plannedDurationSec),
      'actualDurationSec': serializer.toJson<int>(actualDurationSec),
      'startedAt': serializer.toJson<String>(startedAt),
      'endedAt': serializer.toJson<String>(endedAt),
      'localDate': serializer.toJson<String>(localDate),
      'timezone': serializer.toJson<String>(timezone),
      'createdAt': serializer.toJson<String>(createdAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalPomodoroSession copyWith({
    String? id,
    String? userId,
    String? clientSessionId,
    String? sessionType,
    String? status,
    Value<String?> subject = const Value.absent(),
    Value<String?> noteId = const Value.absent(),
    Value<String?> deckId = const Value.absent(),
    int? plannedDurationSec,
    int? actualDurationSec,
    String? startedAt,
    String? endedAt,
    String? localDate,
    String? timezone,
    String? createdAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalPomodoroSession(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    clientSessionId: clientSessionId ?? this.clientSessionId,
    sessionType: sessionType ?? this.sessionType,
    status: status ?? this.status,
    subject: subject.present ? subject.value : this.subject,
    noteId: noteId.present ? noteId.value : this.noteId,
    deckId: deckId.present ? deckId.value : this.deckId,
    plannedDurationSec: plannedDurationSec ?? this.plannedDurationSec,
    actualDurationSec: actualDurationSec ?? this.actualDurationSec,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    localDate: localDate ?? this.localDate,
    timezone: timezone ?? this.timezone,
    createdAt: createdAt ?? this.createdAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalPomodoroSession copyWithCompanion(LocalPomodoroSessionsCompanion data) {
    return LocalPomodoroSession(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      clientSessionId: data.clientSessionId.present
          ? data.clientSessionId.value
          : this.clientSessionId,
      sessionType: data.sessionType.present
          ? data.sessionType.value
          : this.sessionType,
      status: data.status.present ? data.status.value : this.status,
      subject: data.subject.present ? data.subject.value : this.subject,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      deckId: data.deckId.present ? data.deckId.value : this.deckId,
      plannedDurationSec: data.plannedDurationSec.present
          ? data.plannedDurationSec.value
          : this.plannedDurationSec,
      actualDurationSec: data.actualDurationSec.present
          ? data.actualDurationSec.value
          : this.actualDurationSec,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPomodoroSession(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('clientSessionId: $clientSessionId, ')
          ..write('sessionType: $sessionType, ')
          ..write('status: $status, ')
          ..write('subject: $subject, ')
          ..write('noteId: $noteId, ')
          ..write('deckId: $deckId, ')
          ..write('plannedDurationSec: $plannedDurationSec, ')
          ..write('actualDurationSec: $actualDurationSec, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('localDate: $localDate, ')
          ..write('timezone: $timezone, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    clientSessionId,
    sessionType,
    status,
    subject,
    noteId,
    deckId,
    plannedDurationSec,
    actualDurationSec,
    startedAt,
    endedAt,
    localDate,
    timezone,
    createdAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPomodoroSession &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.clientSessionId == this.clientSessionId &&
          other.sessionType == this.sessionType &&
          other.status == this.status &&
          other.subject == this.subject &&
          other.noteId == this.noteId &&
          other.deckId == this.deckId &&
          other.plannedDurationSec == this.plannedDurationSec &&
          other.actualDurationSec == this.actualDurationSec &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.localDate == this.localDate &&
          other.timezone == this.timezone &&
          other.createdAt == this.createdAt &&
          other.deletedAt == this.deletedAt);
}

class LocalPomodoroSessionsCompanion
    extends UpdateCompanion<LocalPomodoroSession> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> clientSessionId;
  final Value<String> sessionType;
  final Value<String> status;
  final Value<String?> subject;
  final Value<String?> noteId;
  final Value<String?> deckId;
  final Value<int> plannedDurationSec;
  final Value<int> actualDurationSec;
  final Value<String> startedAt;
  final Value<String> endedAt;
  final Value<String> localDate;
  final Value<String> timezone;
  final Value<String> createdAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalPomodoroSessionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.clientSessionId = const Value.absent(),
    this.sessionType = const Value.absent(),
    this.status = const Value.absent(),
    this.subject = const Value.absent(),
    this.noteId = const Value.absent(),
    this.deckId = const Value.absent(),
    this.plannedDurationSec = const Value.absent(),
    this.actualDurationSec = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.localDate = const Value.absent(),
    this.timezone = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPomodoroSessionsCompanion.insert({
    required String id,
    required String userId,
    required String clientSessionId,
    required String sessionType,
    required String status,
    this.subject = const Value.absent(),
    this.noteId = const Value.absent(),
    this.deckId = const Value.absent(),
    required int plannedDurationSec,
    required int actualDurationSec,
    required String startedAt,
    required String endedAt,
    required String localDate,
    required String timezone,
    required String createdAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       clientSessionId = Value(clientSessionId),
       sessionType = Value(sessionType),
       status = Value(status),
       plannedDurationSec = Value(plannedDurationSec),
       actualDurationSec = Value(actualDurationSec),
       startedAt = Value(startedAt),
       endedAt = Value(endedAt),
       localDate = Value(localDate),
       timezone = Value(timezone),
       createdAt = Value(createdAt);
  static Insertable<LocalPomodoroSession> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? clientSessionId,
    Expression<String>? sessionType,
    Expression<String>? status,
    Expression<String>? subject,
    Expression<String>? noteId,
    Expression<String>? deckId,
    Expression<int>? plannedDurationSec,
    Expression<int>? actualDurationSec,
    Expression<String>? startedAt,
    Expression<String>? endedAt,
    Expression<String>? localDate,
    Expression<String>? timezone,
    Expression<String>? createdAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (clientSessionId != null) 'client_session_id': clientSessionId,
      if (sessionType != null) 'session_type': sessionType,
      if (status != null) 'status': status,
      if (subject != null) 'subject': subject,
      if (noteId != null) 'note_id': noteId,
      if (deckId != null) 'deck_id': deckId,
      if (plannedDurationSec != null)
        'planned_duration_sec': plannedDurationSec,
      if (actualDurationSec != null) 'actual_duration_sec': actualDurationSec,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (localDate != null) 'local_date': localDate,
      if (timezone != null) 'timezone': timezone,
      if (createdAt != null) 'created_at': createdAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPomodoroSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? clientSessionId,
    Value<String>? sessionType,
    Value<String>? status,
    Value<String?>? subject,
    Value<String?>? noteId,
    Value<String?>? deckId,
    Value<int>? plannedDurationSec,
    Value<int>? actualDurationSec,
    Value<String>? startedAt,
    Value<String>? endedAt,
    Value<String>? localDate,
    Value<String>? timezone,
    Value<String>? createdAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalPomodoroSessionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      clientSessionId: clientSessionId ?? this.clientSessionId,
      sessionType: sessionType ?? this.sessionType,
      status: status ?? this.status,
      subject: subject ?? this.subject,
      noteId: noteId ?? this.noteId,
      deckId: deckId ?? this.deckId,
      plannedDurationSec: plannedDurationSec ?? this.plannedDurationSec,
      actualDurationSec: actualDurationSec ?? this.actualDurationSec,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      localDate: localDate ?? this.localDate,
      timezone: timezone ?? this.timezone,
      createdAt: createdAt ?? this.createdAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (clientSessionId.present) {
      map['client_session_id'] = Variable<String>(clientSessionId.value);
    }
    if (sessionType.present) {
      map['session_type'] = Variable<String>(sessionType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (subject.present) {
      map['subject'] = Variable<String>(subject.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (deckId.present) {
      map['deck_id'] = Variable<String>(deckId.value);
    }
    if (plannedDurationSec.present) {
      map['planned_duration_sec'] = Variable<int>(plannedDurationSec.value);
    }
    if (actualDurationSec.present) {
      map['actual_duration_sec'] = Variable<int>(actualDurationSec.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<String>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<String>(endedAt.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalPomodoroSessionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('clientSessionId: $clientSessionId, ')
          ..write('sessionType: $sessionType, ')
          ..write('status: $status, ')
          ..write('subject: $subject, ')
          ..write('noteId: $noteId, ')
          ..write('deckId: $deckId, ')
          ..write('plannedDurationSec: $plannedDurationSec, ')
          ..write('actualDurationSec: $actualDurationSec, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('localDate: $localDate, ')
          ..write('timezone: $timezone, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalHabitsTable extends LocalHabits
    with TableInfo<$LocalHabitsTable, LocalHabit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalHabitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('check_circle'),
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#10B981'),
  );
  static const VerificationMeta _scheduleTypeMeta = const VerificationMeta(
    'scheduleType',
  );
  @override
  late final GeneratedColumn<String> scheduleType = GeneratedColumn<String>(
    'schedule_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledWeekdaysJsonMeta =
      const VerificationMeta('scheduledWeekdaysJson');
  @override
  late final GeneratedColumn<String> scheduledWeekdaysJson =
      GeneratedColumn<String>(
        'scheduled_weekdays_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _weeklyTargetCountMeta = const VerificationMeta(
    'weeklyTargetCount',
  );
  @override
  late final GeneratedColumn<int> weeklyTargetCount = GeneratedColumn<int>(
    'weekly_target_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyTargetCountMeta = const VerificationMeta(
    'dailyTargetCount',
  );
  @override
  late final GeneratedColumn<int> dailyTargetCount = GeneratedColumn<int>(
    'daily_target_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<String> reminderTime = GeneratedColumn<String>(
    'reminder_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderEnabledMeta = const VerificationMeta(
    'reminderEnabled',
  );
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
    'reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<String> archivedAt = GeneratedColumn<String>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    description,
    icon,
    colorHex,
    scheduleType,
    scheduledWeekdaysJson,
    weeklyTargetCount,
    dailyTargetCount,
    reminderTime,
    reminderEnabled,
    startDate,
    archivedAt,
    position,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habits';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalHabit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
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
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('schedule_type')) {
      context.handle(
        _scheduleTypeMeta,
        scheduleType.isAcceptableOrUnknown(
          data['schedule_type']!,
          _scheduleTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduleTypeMeta);
    }
    if (data.containsKey('scheduled_weekdays_json')) {
      context.handle(
        _scheduledWeekdaysJsonMeta,
        scheduledWeekdaysJson.isAcceptableOrUnknown(
          data['scheduled_weekdays_json']!,
          _scheduledWeekdaysJsonMeta,
        ),
      );
    }
    if (data.containsKey('weekly_target_count')) {
      context.handle(
        _weeklyTargetCountMeta,
        weeklyTargetCount.isAcceptableOrUnknown(
          data['weekly_target_count']!,
          _weeklyTargetCountMeta,
        ),
      );
    }
    if (data.containsKey('daily_target_count')) {
      context.handle(
        _dailyTargetCountMeta,
        dailyTargetCount.isAcceptableOrUnknown(
          data['daily_target_count']!,
          _dailyTargetCountMeta,
        ),
      );
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
        _reminderEnabledMeta,
        reminderEnabled.isAcceptableOrUnknown(
          data['reminder_enabled']!,
          _reminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalHabit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalHabit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      scheduleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_type'],
      )!,
      scheduledWeekdaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scheduled_weekdays_json'],
      ),
      weeklyTargetCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_target_count'],
      ),
      dailyTargetCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_target_count'],
      )!,
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_time'],
      ),
      reminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminder_enabled'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archived_at'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalHabitsTable createAlias(String alias) {
    return $LocalHabitsTable(attachedDatabase, alias);
  }
}

class LocalHabit extends DataClass implements Insertable<LocalHabit> {
  final String id;
  final String userId;
  final String name;
  final String? description;
  final String icon;
  final String colorHex;
  final String scheduleType;
  final String? scheduledWeekdaysJson;
  final int? weeklyTargetCount;
  final int dailyTargetCount;
  final String? reminderTime;
  final bool reminderEnabled;
  final String startDate;
  final String? archivedAt;
  final int position;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalHabit({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    required this.icon,
    required this.colorHex,
    required this.scheduleType,
    this.scheduledWeekdaysJson,
    this.weeklyTargetCount,
    required this.dailyTargetCount,
    this.reminderTime,
    required this.reminderEnabled,
    required this.startDate,
    this.archivedAt,
    required this.position,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['icon'] = Variable<String>(icon);
    map['color_hex'] = Variable<String>(colorHex);
    map['schedule_type'] = Variable<String>(scheduleType);
    if (!nullToAbsent || scheduledWeekdaysJson != null) {
      map['scheduled_weekdays_json'] = Variable<String>(scheduledWeekdaysJson);
    }
    if (!nullToAbsent || weeklyTargetCount != null) {
      map['weekly_target_count'] = Variable<int>(weeklyTargetCount);
    }
    map['daily_target_count'] = Variable<int>(dailyTargetCount);
    if (!nullToAbsent || reminderTime != null) {
      map['reminder_time'] = Variable<String>(reminderTime);
    }
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    map['start_date'] = Variable<String>(startDate);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<String>(archivedAt);
    }
    map['position'] = Variable<int>(position);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalHabitsCompanion toCompanion(bool nullToAbsent) {
    return LocalHabitsCompanion(
      id: Value(id),
      userId: Value(userId),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      icon: Value(icon),
      colorHex: Value(colorHex),
      scheduleType: Value(scheduleType),
      scheduledWeekdaysJson: scheduledWeekdaysJson == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledWeekdaysJson),
      weeklyTargetCount: weeklyTargetCount == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyTargetCount),
      dailyTargetCount: Value(dailyTargetCount),
      reminderTime: reminderTime == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderTime),
      reminderEnabled: Value(reminderEnabled),
      startDate: Value(startDate),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      position: Value(position),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalHabit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalHabit(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      icon: serializer.fromJson<String>(json['icon']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      scheduleType: serializer.fromJson<String>(json['scheduleType']),
      scheduledWeekdaysJson: serializer.fromJson<String?>(
        json['scheduledWeekdaysJson'],
      ),
      weeklyTargetCount: serializer.fromJson<int?>(json['weeklyTargetCount']),
      dailyTargetCount: serializer.fromJson<int>(json['dailyTargetCount']),
      reminderTime: serializer.fromJson<String?>(json['reminderTime']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
      startDate: serializer.fromJson<String>(json['startDate']),
      archivedAt: serializer.fromJson<String?>(json['archivedAt']),
      position: serializer.fromJson<int>(json['position']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'icon': serializer.toJson<String>(icon),
      'colorHex': serializer.toJson<String>(colorHex),
      'scheduleType': serializer.toJson<String>(scheduleType),
      'scheduledWeekdaysJson': serializer.toJson<String?>(
        scheduledWeekdaysJson,
      ),
      'weeklyTargetCount': serializer.toJson<int?>(weeklyTargetCount),
      'dailyTargetCount': serializer.toJson<int>(dailyTargetCount),
      'reminderTime': serializer.toJson<String?>(reminderTime),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
      'startDate': serializer.toJson<String>(startDate),
      'archivedAt': serializer.toJson<String?>(archivedAt),
      'position': serializer.toJson<int>(position),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalHabit copyWith({
    String? id,
    String? userId,
    String? name,
    Value<String?> description = const Value.absent(),
    String? icon,
    String? colorHex,
    String? scheduleType,
    Value<String?> scheduledWeekdaysJson = const Value.absent(),
    Value<int?> weeklyTargetCount = const Value.absent(),
    int? dailyTargetCount,
    Value<String?> reminderTime = const Value.absent(),
    bool? reminderEnabled,
    String? startDate,
    Value<String?> archivedAt = const Value.absent(),
    int? position,
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalHabit(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    icon: icon ?? this.icon,
    colorHex: colorHex ?? this.colorHex,
    scheduleType: scheduleType ?? this.scheduleType,
    scheduledWeekdaysJson: scheduledWeekdaysJson.present
        ? scheduledWeekdaysJson.value
        : this.scheduledWeekdaysJson,
    weeklyTargetCount: weeklyTargetCount.present
        ? weeklyTargetCount.value
        : this.weeklyTargetCount,
    dailyTargetCount: dailyTargetCount ?? this.dailyTargetCount,
    reminderTime: reminderTime.present ? reminderTime.value : this.reminderTime,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    startDate: startDate ?? this.startDate,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    position: position ?? this.position,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalHabit copyWithCompanion(LocalHabitsCompanion data) {
    return LocalHabit(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      icon: data.icon.present ? data.icon.value : this.icon,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      scheduleType: data.scheduleType.present
          ? data.scheduleType.value
          : this.scheduleType,
      scheduledWeekdaysJson: data.scheduledWeekdaysJson.present
          ? data.scheduledWeekdaysJson.value
          : this.scheduledWeekdaysJson,
      weeklyTargetCount: data.weeklyTargetCount.present
          ? data.weeklyTargetCount.value
          : this.weeklyTargetCount,
      dailyTargetCount: data.dailyTargetCount.present
          ? data.dailyTargetCount.value
          : this.dailyTargetCount,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      position: data.position.present ? data.position.value : this.position,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalHabit(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('scheduledWeekdaysJson: $scheduledWeekdaysJson, ')
          ..write('weeklyTargetCount: $weeklyTargetCount, ')
          ..write('dailyTargetCount: $dailyTargetCount, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('startDate: $startDate, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('position: $position, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    name,
    description,
    icon,
    colorHex,
    scheduleType,
    scheduledWeekdaysJson,
    weeklyTargetCount,
    dailyTargetCount,
    reminderTime,
    reminderEnabled,
    startDate,
    archivedAt,
    position,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalHabit &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.description == this.description &&
          other.icon == this.icon &&
          other.colorHex == this.colorHex &&
          other.scheduleType == this.scheduleType &&
          other.scheduledWeekdaysJson == this.scheduledWeekdaysJson &&
          other.weeklyTargetCount == this.weeklyTargetCount &&
          other.dailyTargetCount == this.dailyTargetCount &&
          other.reminderTime == this.reminderTime &&
          other.reminderEnabled == this.reminderEnabled &&
          other.startDate == this.startDate &&
          other.archivedAt == this.archivedAt &&
          other.position == this.position &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalHabitsCompanion extends UpdateCompanion<LocalHabit> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> icon;
  final Value<String> colorHex;
  final Value<String> scheduleType;
  final Value<String?> scheduledWeekdaysJson;
  final Value<int?> weeklyTargetCount;
  final Value<int> dailyTargetCount;
  final Value<String?> reminderTime;
  final Value<bool> reminderEnabled;
  final Value<String> startDate;
  final Value<String?> archivedAt;
  final Value<int> position;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalHabitsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.scheduleType = const Value.absent(),
    this.scheduledWeekdaysJson = const Value.absent(),
    this.weeklyTargetCount = const Value.absent(),
    this.dailyTargetCount = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.startDate = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.position = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalHabitsCompanion.insert({
    required String id,
    required String userId,
    required String name,
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    required String scheduleType,
    this.scheduledWeekdaysJson = const Value.absent(),
    this.weeklyTargetCount = const Value.absent(),
    this.dailyTargetCount = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    required String startDate,
    this.archivedAt = const Value.absent(),
    this.position = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       name = Value(name),
       scheduleType = Value(scheduleType),
       startDate = Value(startDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalHabit> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? icon,
    Expression<String>? colorHex,
    Expression<String>? scheduleType,
    Expression<String>? scheduledWeekdaysJson,
    Expression<int>? weeklyTargetCount,
    Expression<int>? dailyTargetCount,
    Expression<String>? reminderTime,
    Expression<bool>? reminderEnabled,
    Expression<String>? startDate,
    Expression<String>? archivedAt,
    Expression<int>? position,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (icon != null) 'icon': icon,
      if (colorHex != null) 'color_hex': colorHex,
      if (scheduleType != null) 'schedule_type': scheduleType,
      if (scheduledWeekdaysJson != null)
        'scheduled_weekdays_json': scheduledWeekdaysJson,
      if (weeklyTargetCount != null) 'weekly_target_count': weeklyTargetCount,
      if (dailyTargetCount != null) 'daily_target_count': dailyTargetCount,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (startDate != null) 'start_date': startDate,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (position != null) 'position': position,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalHabitsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? name,
    Value<String?>? description,
    Value<String>? icon,
    Value<String>? colorHex,
    Value<String>? scheduleType,
    Value<String?>? scheduledWeekdaysJson,
    Value<int?>? weeklyTargetCount,
    Value<int>? dailyTargetCount,
    Value<String?>? reminderTime,
    Value<bool>? reminderEnabled,
    Value<String>? startDate,
    Value<String?>? archivedAt,
    Value<int>? position,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalHabitsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      scheduleType: scheduleType ?? this.scheduleType,
      scheduledWeekdaysJson:
          scheduledWeekdaysJson ?? this.scheduledWeekdaysJson,
      weeklyTargetCount: weeklyTargetCount ?? this.weeklyTargetCount,
      dailyTargetCount: dailyTargetCount ?? this.dailyTargetCount,
      reminderTime: reminderTime ?? this.reminderTime,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      startDate: startDate ?? this.startDate,
      archivedAt: archivedAt ?? this.archivedAt,
      position: position ?? this.position,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (scheduleType.present) {
      map['schedule_type'] = Variable<String>(scheduleType.value);
    }
    if (scheduledWeekdaysJson.present) {
      map['scheduled_weekdays_json'] = Variable<String>(
        scheduledWeekdaysJson.value,
      );
    }
    if (weeklyTargetCount.present) {
      map['weekly_target_count'] = Variable<int>(weeklyTargetCount.value);
    }
    if (dailyTargetCount.present) {
      map['daily_target_count'] = Variable<int>(dailyTargetCount.value);
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<String>(reminderTime.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<String>(archivedAt.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalHabitsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('scheduledWeekdaysJson: $scheduledWeekdaysJson, ')
          ..write('weeklyTargetCount: $weeklyTargetCount, ')
          ..write('dailyTargetCount: $dailyTargetCount, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('startDate: $startDate, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('position: $position, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalHabitLogsTable extends LocalHabitLogs
    with TableInfo<$LocalHabitLogsTable, LocalHabitLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalHabitLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _habitIdMeta = const VerificationMeta(
    'habitId',
  );
  @override
  late final GeneratedColumn<String> habitId = GeneratedColumn<String>(
    'habit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logDateMeta = const VerificationMeta(
    'logDate',
  );
  @override
  late final GeneratedColumn<String> logDate = GeneratedColumn<String>(
    'log_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<String> loggedAt = GeneratedColumn<String>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    habitId,
    logDate,
    completedCount,
    isCompleted,
    note,
    loggedAt,
    version,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalHabitLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('habit_id')) {
      context.handle(
        _habitIdMeta,
        habitId.isAcceptableOrUnknown(data['habit_id']!, _habitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_habitIdMeta);
    }
    if (data.containsKey('log_date')) {
      context.handle(
        _logDateMeta,
        logDate.isAcceptableOrUnknown(data['log_date']!, _logDateMeta),
      );
    } else if (isInserting) {
      context.missing(_logDateMeta);
    }
    if (data.containsKey('completed_count')) {
      context.handle(
        _completedCountMeta,
        completedCount.isAcceptableOrUnknown(
          data['completed_count']!,
          _completedCountMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {habitId, logDate},
  ];
  @override
  LocalHabitLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalHabitLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      habitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habit_id'],
      )!,
      logDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_date'],
      )!,
      completedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_count'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logged_at'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalHabitLogsTable createAlias(String alias) {
    return $LocalHabitLogsTable(attachedDatabase, alias);
  }
}

class LocalHabitLog extends DataClass implements Insertable<LocalHabitLog> {
  final String id;
  final String userId;
  final String habitId;
  final String logDate;
  final int completedCount;
  final bool isCompleted;
  final String? note;
  final String loggedAt;
  final int version;
  final String updatedAt;
  final String? deletedAt;
  const LocalHabitLog({
    required this.id,
    required this.userId,
    required this.habitId,
    required this.logDate,
    required this.completedCount,
    required this.isCompleted,
    this.note,
    required this.loggedAt,
    required this.version,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['habit_id'] = Variable<String>(habitId);
    map['log_date'] = Variable<String>(logDate);
    map['completed_count'] = Variable<int>(completedCount);
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['logged_at'] = Variable<String>(loggedAt);
    map['version'] = Variable<int>(version);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalHabitLogsCompanion toCompanion(bool nullToAbsent) {
    return LocalHabitLogsCompanion(
      id: Value(id),
      userId: Value(userId),
      habitId: Value(habitId),
      logDate: Value(logDate),
      completedCount: Value(completedCount),
      isCompleted: Value(isCompleted),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      loggedAt: Value(loggedAt),
      version: Value(version),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalHabitLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalHabitLog(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      habitId: serializer.fromJson<String>(json['habitId']),
      logDate: serializer.fromJson<String>(json['logDate']),
      completedCount: serializer.fromJson<int>(json['completedCount']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      note: serializer.fromJson<String?>(json['note']),
      loggedAt: serializer.fromJson<String>(json['loggedAt']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'habitId': serializer.toJson<String>(habitId),
      'logDate': serializer.toJson<String>(logDate),
      'completedCount': serializer.toJson<int>(completedCount),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'note': serializer.toJson<String?>(note),
      'loggedAt': serializer.toJson<String>(loggedAt),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalHabitLog copyWith({
    String? id,
    String? userId,
    String? habitId,
    String? logDate,
    int? completedCount,
    bool? isCompleted,
    Value<String?> note = const Value.absent(),
    String? loggedAt,
    int? version,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalHabitLog(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    habitId: habitId ?? this.habitId,
    logDate: logDate ?? this.logDate,
    completedCount: completedCount ?? this.completedCount,
    isCompleted: isCompleted ?? this.isCompleted,
    note: note.present ? note.value : this.note,
    loggedAt: loggedAt ?? this.loggedAt,
    version: version ?? this.version,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalHabitLog copyWithCompanion(LocalHabitLogsCompanion data) {
    return LocalHabitLog(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      habitId: data.habitId.present ? data.habitId.value : this.habitId,
      logDate: data.logDate.present ? data.logDate.value : this.logDate,
      completedCount: data.completedCount.present
          ? data.completedCount.value
          : this.completedCount,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      note: data.note.present ? data.note.value : this.note,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalHabitLog(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('habitId: $habitId, ')
          ..write('logDate: $logDate, ')
          ..write('completedCount: $completedCount, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('note: $note, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    habitId,
    logDate,
    completedCount,
    isCompleted,
    note,
    loggedAt,
    version,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalHabitLog &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.habitId == this.habitId &&
          other.logDate == this.logDate &&
          other.completedCount == this.completedCount &&
          other.isCompleted == this.isCompleted &&
          other.note == this.note &&
          other.loggedAt == this.loggedAt &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalHabitLogsCompanion extends UpdateCompanion<LocalHabitLog> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> habitId;
  final Value<String> logDate;
  final Value<int> completedCount;
  final Value<bool> isCompleted;
  final Value<String?> note;
  final Value<String> loggedAt;
  final Value<int> version;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalHabitLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.habitId = const Value.absent(),
    this.logDate = const Value.absent(),
    this.completedCount = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.note = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalHabitLogsCompanion.insert({
    required String id,
    required String userId,
    required String habitId,
    required String logDate,
    this.completedCount = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.note = const Value.absent(),
    required String loggedAt,
    this.version = const Value.absent(),
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       habitId = Value(habitId),
       logDate = Value(logDate),
       loggedAt = Value(loggedAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalHabitLog> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? habitId,
    Expression<String>? logDate,
    Expression<int>? completedCount,
    Expression<bool>? isCompleted,
    Expression<String>? note,
    Expression<String>? loggedAt,
    Expression<int>? version,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (habitId != null) 'habit_id': habitId,
      if (logDate != null) 'log_date': logDate,
      if (completedCount != null) 'completed_count': completedCount,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (note != null) 'note': note,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalHabitLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? habitId,
    Value<String>? logDate,
    Value<int>? completedCount,
    Value<bool>? isCompleted,
    Value<String?>? note,
    Value<String>? loggedAt,
    Value<int>? version,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalHabitLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      habitId: habitId ?? this.habitId,
      logDate: logDate ?? this.logDate,
      completedCount: completedCount ?? this.completedCount,
      isCompleted: isCompleted ?? this.isCompleted,
      note: note ?? this.note,
      loggedAt: loggedAt ?? this.loggedAt,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (habitId.present) {
      map['habit_id'] = Variable<String>(habitId.value);
    }
    if (logDate.present) {
      map['log_date'] = Variable<String>(logDate.value);
    }
    if (completedCount.present) {
      map['completed_count'] = Variable<int>(completedCount.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<String>(loggedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalHabitLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('habitId: $habitId, ')
          ..write('logDate: $logDate, ')
          ..write('completedCount: $completedCount, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('note: $note, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalExpenseCategoriesTable extends LocalExpenseCategories
    with TableInfo<$LocalExpenseCategoriesTable, LocalExpenseCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalExpenseCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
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
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('expense'),
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('category'),
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#6366F1'),
  );
  static const VerificationMeta _isSystemDefaultMeta = const VerificationMeta(
    'isSystemDefault',
  );
  @override
  late final GeneratedColumn<bool> isSystemDefault = GeneratedColumn<bool>(
    'is_system_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<String> archivedAt = GeneratedColumn<String>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    kind,
    icon,
    colorHex,
    isSystemDefault,
    archivedAt,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalExpenseCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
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
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('is_system_default')) {
      context.handle(
        _isSystemDefaultMeta,
        isSystemDefault.isAcceptableOrUnknown(
          data['is_system_default']!,
          _isSystemDefaultMeta,
        ),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalExpenseCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalExpenseCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      isSystemDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system_default'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archived_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalExpenseCategoriesTable createAlias(String alias) {
    return $LocalExpenseCategoriesTable(attachedDatabase, alias);
  }
}

class LocalExpenseCategory extends DataClass
    implements Insertable<LocalExpenseCategory> {
  final String id;
  final String userId;
  final String name;
  final String kind;
  final String icon;
  final String colorHex;
  final bool isSystemDefault;
  final String? archivedAt;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalExpenseCategory({
    required this.id,
    required this.userId,
    required this.name,
    required this.kind,
    required this.icon,
    required this.colorHex,
    required this.isSystemDefault,
    this.archivedAt,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    map['icon'] = Variable<String>(icon);
    map['color_hex'] = Variable<String>(colorHex);
    map['is_system_default'] = Variable<bool>(isSystemDefault);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<String>(archivedAt);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalExpenseCategoriesCompanion toCompanion(bool nullToAbsent) {
    return LocalExpenseCategoriesCompanion(
      id: Value(id),
      userId: Value(userId),
      name: Value(name),
      kind: Value(kind),
      icon: Value(icon),
      colorHex: Value(colorHex),
      isSystemDefault: Value(isSystemDefault),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalExpenseCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalExpenseCategory(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      icon: serializer.fromJson<String>(json['icon']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      isSystemDefault: serializer.fromJson<bool>(json['isSystemDefault']),
      archivedAt: serializer.fromJson<String?>(json['archivedAt']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'icon': serializer.toJson<String>(icon),
      'colorHex': serializer.toJson<String>(colorHex),
      'isSystemDefault': serializer.toJson<bool>(isSystemDefault),
      'archivedAt': serializer.toJson<String?>(archivedAt),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalExpenseCategory copyWith({
    String? id,
    String? userId,
    String? name,
    String? kind,
    String? icon,
    String? colorHex,
    bool? isSystemDefault,
    Value<String?> archivedAt = const Value.absent(),
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalExpenseCategory(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    icon: icon ?? this.icon,
    colorHex: colorHex ?? this.colorHex,
    isSystemDefault: isSystemDefault ?? this.isSystemDefault,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalExpenseCategory copyWithCompanion(LocalExpenseCategoriesCompanion data) {
    return LocalExpenseCategory(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      icon: data.icon.present ? data.icon.value : this.icon,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      isSystemDefault: data.isSystemDefault.present
          ? data.isSystemDefault.value
          : this.isSystemDefault,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalExpenseCategory(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('isSystemDefault: $isSystemDefault, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    name,
    kind,
    icon,
    colorHex,
    isSystemDefault,
    archivedAt,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalExpenseCategory &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.icon == this.icon &&
          other.colorHex == this.colorHex &&
          other.isSystemDefault == this.isSystemDefault &&
          other.archivedAt == this.archivedAt &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalExpenseCategoriesCompanion
    extends UpdateCompanion<LocalExpenseCategory> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> name;
  final Value<String> kind;
  final Value<String> icon;
  final Value<String> colorHex;
  final Value<bool> isSystemDefault;
  final Value<String?> archivedAt;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalExpenseCategoriesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.isSystemDefault = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalExpenseCategoriesCompanion.insert({
    required String id,
    required String userId,
    required String name,
    this.kind = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.isSystemDefault = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalExpenseCategory> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<String>? icon,
    Expression<String>? colorHex,
    Expression<bool>? isSystemDefault,
    Expression<String>? archivedAt,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (icon != null) 'icon': icon,
      if (colorHex != null) 'color_hex': colorHex,
      if (isSystemDefault != null) 'is_system_default': isSystemDefault,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalExpenseCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? name,
    Value<String>? kind,
    Value<String>? icon,
    Value<String>? colorHex,
    Value<bool>? isSystemDefault,
    Value<String?>? archivedAt,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalExpenseCategoriesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      isSystemDefault: isSystemDefault ?? this.isSystemDefault,
      archivedAt: archivedAt ?? this.archivedAt,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (isSystemDefault.present) {
      map['is_system_default'] = Variable<bool>(isSystemDefault.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<String>(archivedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalExpenseCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('icon: $icon, ')
          ..write('colorHex: $colorHex, ')
          ..write('isSystemDefault: $isSystemDefault, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalPaymentMethodsTable extends LocalPaymentMethods
    with TableInfo<$LocalPaymentMethodsTable, LocalPaymentMethod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPaymentMethodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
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
  static const VerificationMeta _methodTypeMeta = const VerificationMeta(
    'methodType',
  );
  @override
  late final GeneratedColumn<String> methodType = GeneratedColumn<String>(
    'method_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<String> archivedAt = GeneratedColumn<String>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    methodType,
    isDefault,
    archivedAt,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_methods';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPaymentMethod> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('method_type')) {
      context.handle(
        _methodTypeMeta,
        methodType.isAcceptableOrUnknown(data['method_type']!, _methodTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_methodTypeMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalPaymentMethod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPaymentMethod(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      methodType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method_type'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archived_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalPaymentMethodsTable createAlias(String alias) {
    return $LocalPaymentMethodsTable(attachedDatabase, alias);
  }
}

class LocalPaymentMethod extends DataClass
    implements Insertable<LocalPaymentMethod> {
  final String id;
  final String userId;
  final String name;
  final String methodType;
  final bool isDefault;
  final String? archivedAt;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalPaymentMethod({
    required this.id,
    required this.userId,
    required this.name,
    required this.methodType,
    required this.isDefault,
    this.archivedAt,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    map['method_type'] = Variable<String>(methodType);
    map['is_default'] = Variable<bool>(isDefault);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<String>(archivedAt);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalPaymentMethodsCompanion toCompanion(bool nullToAbsent) {
    return LocalPaymentMethodsCompanion(
      id: Value(id),
      userId: Value(userId),
      name: Value(name),
      methodType: Value(methodType),
      isDefault: Value(isDefault),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalPaymentMethod.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPaymentMethod(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      methodType: serializer.fromJson<String>(json['methodType']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      archivedAt: serializer.fromJson<String?>(json['archivedAt']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'methodType': serializer.toJson<String>(methodType),
      'isDefault': serializer.toJson<bool>(isDefault),
      'archivedAt': serializer.toJson<String?>(archivedAt),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalPaymentMethod copyWith({
    String? id,
    String? userId,
    String? name,
    String? methodType,
    bool? isDefault,
    Value<String?> archivedAt = const Value.absent(),
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalPaymentMethod(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    methodType: methodType ?? this.methodType,
    isDefault: isDefault ?? this.isDefault,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalPaymentMethod copyWithCompanion(LocalPaymentMethodsCompanion data) {
    return LocalPaymentMethod(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      methodType: data.methodType.present
          ? data.methodType.value
          : this.methodType,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPaymentMethod(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('methodType: $methodType, ')
          ..write('isDefault: $isDefault, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    name,
    methodType,
    isDefault,
    archivedAt,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPaymentMethod &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.methodType == this.methodType &&
          other.isDefault == this.isDefault &&
          other.archivedAt == this.archivedAt &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalPaymentMethodsCompanion extends UpdateCompanion<LocalPaymentMethod> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> name;
  final Value<String> methodType;
  final Value<bool> isDefault;
  final Value<String?> archivedAt;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalPaymentMethodsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.methodType = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPaymentMethodsCompanion.insert({
    required String id,
    required String userId,
    required String name,
    required String methodType,
    this.isDefault = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       name = Value(name),
       methodType = Value(methodType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalPaymentMethod> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? methodType,
    Expression<bool>? isDefault,
    Expression<String>? archivedAt,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (methodType != null) 'method_type': methodType,
      if (isDefault != null) 'is_default': isDefault,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPaymentMethodsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? name,
    Value<String>? methodType,
    Value<bool>? isDefault,
    Value<String?>? archivedAt,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalPaymentMethodsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      methodType: methodType ?? this.methodType,
      isDefault: isDefault ?? this.isDefault,
      archivedAt: archivedAt ?? this.archivedAt,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (methodType.present) {
      map['method_type'] = Variable<String>(methodType.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<String>(archivedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalPaymentMethodsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('methodType: $methodType, ')
          ..write('isDefault: $isDefault, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalBudgetsTable extends LocalBudgets
    with TableInfo<$LocalBudgetsTable, LocalBudget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalBudgetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodMonthMeta = const VerificationMeta(
    'periodMonth',
  );
  @override
  late final GeneratedColumn<String> periodMonth = GeneratedColumn<String>(
    'period_month',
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
  static const VerificationMeta _limitAmountMinorMeta = const VerificationMeta(
    'limitAmountMinor',
  );
  @override
  late final GeneratedColumn<int> limitAmountMinor = GeneratedColumn<int>(
    'limit_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alertThresholdPctMeta = const VerificationMeta(
    'alertThresholdPct',
  );
  @override
  late final GeneratedColumn<int> alertThresholdPct = GeneratedColumn<int>(
    'alert_threshold_pct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(80),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    periodMonth,
    categoryId,
    limitAmountMinor,
    currencyCode,
    alertThresholdPct,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budgets';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalBudget> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('period_month')) {
      context.handle(
        _periodMonthMeta,
        periodMonth.isAcceptableOrUnknown(
          data['period_month']!,
          _periodMonthMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_periodMonthMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('limit_amount_minor')) {
      context.handle(
        _limitAmountMinorMeta,
        limitAmountMinor.isAcceptableOrUnknown(
          data['limit_amount_minor']!,
          _limitAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_limitAmountMinorMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('alert_threshold_pct')) {
      context.handle(
        _alertThresholdPctMeta,
        alertThresholdPct.isAcceptableOrUnknown(
          data['alert_threshold_pct']!,
          _alertThresholdPctMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalBudget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalBudget(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      periodMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_month'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      limitAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}limit_amount_minor'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      alertThresholdPct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}alert_threshold_pct'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalBudgetsTable createAlias(String alias) {
    return $LocalBudgetsTable(attachedDatabase, alias);
  }
}

class LocalBudget extends DataClass implements Insertable<LocalBudget> {
  final String id;
  final String userId;
  final String periodMonth;
  final String? categoryId;
  final int limitAmountMinor;
  final String currencyCode;
  final int alertThresholdPct;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalBudget({
    required this.id,
    required this.userId,
    required this.periodMonth,
    this.categoryId,
    required this.limitAmountMinor,
    required this.currencyCode,
    required this.alertThresholdPct,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['period_month'] = Variable<String>(periodMonth);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    map['limit_amount_minor'] = Variable<int>(limitAmountMinor);
    map['currency_code'] = Variable<String>(currencyCode);
    map['alert_threshold_pct'] = Variable<int>(alertThresholdPct);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalBudgetsCompanion toCompanion(bool nullToAbsent) {
    return LocalBudgetsCompanion(
      id: Value(id),
      userId: Value(userId),
      periodMonth: Value(periodMonth),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      limitAmountMinor: Value(limitAmountMinor),
      currencyCode: Value(currencyCode),
      alertThresholdPct: Value(alertThresholdPct),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalBudget.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalBudget(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      periodMonth: serializer.fromJson<String>(json['periodMonth']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      limitAmountMinor: serializer.fromJson<int>(json['limitAmountMinor']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      alertThresholdPct: serializer.fromJson<int>(json['alertThresholdPct']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'periodMonth': serializer.toJson<String>(periodMonth),
      'categoryId': serializer.toJson<String?>(categoryId),
      'limitAmountMinor': serializer.toJson<int>(limitAmountMinor),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'alertThresholdPct': serializer.toJson<int>(alertThresholdPct),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalBudget copyWith({
    String? id,
    String? userId,
    String? periodMonth,
    Value<String?> categoryId = const Value.absent(),
    int? limitAmountMinor,
    String? currencyCode,
    int? alertThresholdPct,
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalBudget(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    periodMonth: periodMonth ?? this.periodMonth,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    limitAmountMinor: limitAmountMinor ?? this.limitAmountMinor,
    currencyCode: currencyCode ?? this.currencyCode,
    alertThresholdPct: alertThresholdPct ?? this.alertThresholdPct,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalBudget copyWithCompanion(LocalBudgetsCompanion data) {
    return LocalBudget(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      periodMonth: data.periodMonth.present
          ? data.periodMonth.value
          : this.periodMonth,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      limitAmountMinor: data.limitAmountMinor.present
          ? data.limitAmountMinor.value
          : this.limitAmountMinor,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      alertThresholdPct: data.alertThresholdPct.present
          ? data.alertThresholdPct.value
          : this.alertThresholdPct,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalBudget(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('periodMonth: $periodMonth, ')
          ..write('categoryId: $categoryId, ')
          ..write('limitAmountMinor: $limitAmountMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('alertThresholdPct: $alertThresholdPct, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    periodMonth,
    categoryId,
    limitAmountMinor,
    currencyCode,
    alertThresholdPct,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalBudget &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.periodMonth == this.periodMonth &&
          other.categoryId == this.categoryId &&
          other.limitAmountMinor == this.limitAmountMinor &&
          other.currencyCode == this.currencyCode &&
          other.alertThresholdPct == this.alertThresholdPct &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalBudgetsCompanion extends UpdateCompanion<LocalBudget> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> periodMonth;
  final Value<String?> categoryId;
  final Value<int> limitAmountMinor;
  final Value<String> currencyCode;
  final Value<int> alertThresholdPct;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalBudgetsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.periodMonth = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.limitAmountMinor = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.alertThresholdPct = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalBudgetsCompanion.insert({
    required String id,
    required String userId,
    required String periodMonth,
    this.categoryId = const Value.absent(),
    required int limitAmountMinor,
    required String currencyCode,
    this.alertThresholdPct = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       periodMonth = Value(periodMonth),
       limitAmountMinor = Value(limitAmountMinor),
       currencyCode = Value(currencyCode),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalBudget> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? periodMonth,
    Expression<String>? categoryId,
    Expression<int>? limitAmountMinor,
    Expression<String>? currencyCode,
    Expression<int>? alertThresholdPct,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (periodMonth != null) 'period_month': periodMonth,
      if (categoryId != null) 'category_id': categoryId,
      if (limitAmountMinor != null) 'limit_amount_minor': limitAmountMinor,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (alertThresholdPct != null) 'alert_threshold_pct': alertThresholdPct,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalBudgetsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? periodMonth,
    Value<String?>? categoryId,
    Value<int>? limitAmountMinor,
    Value<String>? currencyCode,
    Value<int>? alertThresholdPct,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalBudgetsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      periodMonth: periodMonth ?? this.periodMonth,
      categoryId: categoryId ?? this.categoryId,
      limitAmountMinor: limitAmountMinor ?? this.limitAmountMinor,
      currencyCode: currencyCode ?? this.currencyCode,
      alertThresholdPct: alertThresholdPct ?? this.alertThresholdPct,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (periodMonth.present) {
      map['period_month'] = Variable<String>(periodMonth.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (limitAmountMinor.present) {
      map['limit_amount_minor'] = Variable<int>(limitAmountMinor.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (alertThresholdPct.present) {
      map['alert_threshold_pct'] = Variable<int>(alertThresholdPct.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalBudgetsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('periodMonth: $periodMonth, ')
          ..write('categoryId: $categoryId, ')
          ..write('limitAmountMinor: $limitAmountMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('alertThresholdPct: $alertThresholdPct, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalRecurringRulesTable extends LocalRecurringRules
    with TableInfo<$LocalRecurringRulesTable, LocalRecurringRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalRecurringRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('expense'),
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
  static const VerificationMeta _paymentMethodIdMeta = const VerificationMeta(
    'paymentMethodId',
  );
  @override
  late final GeneratedColumn<String> paymentMethodId = GeneratedColumn<String>(
    'payment_method_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayOfMonthMeta = const VerificationMeta(
    'dayOfMonth',
  );
  @override
  late final GeneratedColumn<int> dayOfMonth = GeneratedColumn<int>(
    'day_of_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextRunDateMeta = const VerificationMeta(
    'nextRunDate',
  );
  @override
  late final GeneratedColumn<String> nextRunDate = GeneratedColumn<String>(
    'next_run_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoCreateMeta = const VerificationMeta(
    'autoCreate',
  );
  @override
  late final GeneratedColumn<bool> autoCreate = GeneratedColumn<bool>(
    'auto_create',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_create" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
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
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    transactionType,
    categoryId,
    paymentMethodId,
    amountMinor,
    currencyCode,
    title,
    frequency,
    dayOfMonth,
    nextRunDate,
    endDate,
    autoCreate,
    isActive,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalRecurringRule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('payment_method_id')) {
      context.handle(
        _paymentMethodIdMeta,
        paymentMethodId.isAcceptableOrUnknown(
          data['payment_method_id']!,
          _paymentMethodIdMeta,
        ),
      );
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('day_of_month')) {
      context.handle(
        _dayOfMonthMeta,
        dayOfMonth.isAcceptableOrUnknown(
          data['day_of_month']!,
          _dayOfMonthMeta,
        ),
      );
    }
    if (data.containsKey('next_run_date')) {
      context.handle(
        _nextRunDateMeta,
        nextRunDate.isAcceptableOrUnknown(
          data['next_run_date']!,
          _nextRunDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextRunDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('auto_create')) {
      context.handle(
        _autoCreateMeta,
        autoCreate.isAcceptableOrUnknown(data['auto_create']!, _autoCreateMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalRecurringRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalRecurringRule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      paymentMethodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method_id'],
      ),
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      dayOfMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_of_month'],
      ),
      nextRunDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_run_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      ),
      autoCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_create'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalRecurringRulesTable createAlias(String alias) {
    return $LocalRecurringRulesTable(attachedDatabase, alias);
  }
}

class LocalRecurringRule extends DataClass
    implements Insertable<LocalRecurringRule> {
  final String id;
  final String userId;
  final String transactionType;
  final String categoryId;
  final String? paymentMethodId;
  final int amountMinor;
  final String currencyCode;
  final String title;
  final String frequency;
  final int? dayOfMonth;
  final String nextRunDate;
  final String? endDate;
  final bool autoCreate;
  final bool isActive;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalRecurringRule({
    required this.id,
    required this.userId,
    required this.transactionType,
    required this.categoryId,
    this.paymentMethodId,
    required this.amountMinor,
    required this.currencyCode,
    required this.title,
    required this.frequency,
    this.dayOfMonth,
    required this.nextRunDate,
    this.endDate,
    required this.autoCreate,
    required this.isActive,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['transaction_type'] = Variable<String>(transactionType);
    map['category_id'] = Variable<String>(categoryId);
    if (!nullToAbsent || paymentMethodId != null) {
      map['payment_method_id'] = Variable<String>(paymentMethodId);
    }
    map['amount_minor'] = Variable<int>(amountMinor);
    map['currency_code'] = Variable<String>(currencyCode);
    map['title'] = Variable<String>(title);
    map['frequency'] = Variable<String>(frequency);
    if (!nullToAbsent || dayOfMonth != null) {
      map['day_of_month'] = Variable<int>(dayOfMonth);
    }
    map['next_run_date'] = Variable<String>(nextRunDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<String>(endDate);
    }
    map['auto_create'] = Variable<bool>(autoCreate);
    map['is_active'] = Variable<bool>(isActive);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalRecurringRulesCompanion toCompanion(bool nullToAbsent) {
    return LocalRecurringRulesCompanion(
      id: Value(id),
      userId: Value(userId),
      transactionType: Value(transactionType),
      categoryId: Value(categoryId),
      paymentMethodId: paymentMethodId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethodId),
      amountMinor: Value(amountMinor),
      currencyCode: Value(currencyCode),
      title: Value(title),
      frequency: Value(frequency),
      dayOfMonth: dayOfMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(dayOfMonth),
      nextRunDate: Value(nextRunDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      autoCreate: Value(autoCreate),
      isActive: Value(isActive),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalRecurringRule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalRecurringRule(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      paymentMethodId: serializer.fromJson<String?>(json['paymentMethodId']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      title: serializer.fromJson<String>(json['title']),
      frequency: serializer.fromJson<String>(json['frequency']),
      dayOfMonth: serializer.fromJson<int?>(json['dayOfMonth']),
      nextRunDate: serializer.fromJson<String>(json['nextRunDate']),
      endDate: serializer.fromJson<String?>(json['endDate']),
      autoCreate: serializer.fromJson<bool>(json['autoCreate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'transactionType': serializer.toJson<String>(transactionType),
      'categoryId': serializer.toJson<String>(categoryId),
      'paymentMethodId': serializer.toJson<String?>(paymentMethodId),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'title': serializer.toJson<String>(title),
      'frequency': serializer.toJson<String>(frequency),
      'dayOfMonth': serializer.toJson<int?>(dayOfMonth),
      'nextRunDate': serializer.toJson<String>(nextRunDate),
      'endDate': serializer.toJson<String?>(endDate),
      'autoCreate': serializer.toJson<bool>(autoCreate),
      'isActive': serializer.toJson<bool>(isActive),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalRecurringRule copyWith({
    String? id,
    String? userId,
    String? transactionType,
    String? categoryId,
    Value<String?> paymentMethodId = const Value.absent(),
    int? amountMinor,
    String? currencyCode,
    String? title,
    String? frequency,
    Value<int?> dayOfMonth = const Value.absent(),
    String? nextRunDate,
    Value<String?> endDate = const Value.absent(),
    bool? autoCreate,
    bool? isActive,
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalRecurringRule(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    transactionType: transactionType ?? this.transactionType,
    categoryId: categoryId ?? this.categoryId,
    paymentMethodId: paymentMethodId.present
        ? paymentMethodId.value
        : this.paymentMethodId,
    amountMinor: amountMinor ?? this.amountMinor,
    currencyCode: currencyCode ?? this.currencyCode,
    title: title ?? this.title,
    frequency: frequency ?? this.frequency,
    dayOfMonth: dayOfMonth.present ? dayOfMonth.value : this.dayOfMonth,
    nextRunDate: nextRunDate ?? this.nextRunDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    autoCreate: autoCreate ?? this.autoCreate,
    isActive: isActive ?? this.isActive,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalRecurringRule copyWithCompanion(LocalRecurringRulesCompanion data) {
    return LocalRecurringRule(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      paymentMethodId: data.paymentMethodId.present
          ? data.paymentMethodId.value
          : this.paymentMethodId,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      title: data.title.present ? data.title.value : this.title,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      dayOfMonth: data.dayOfMonth.present
          ? data.dayOfMonth.value
          : this.dayOfMonth,
      nextRunDate: data.nextRunDate.present
          ? data.nextRunDate.value
          : this.nextRunDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      autoCreate: data.autoCreate.present
          ? data.autoCreate.value
          : this.autoCreate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalRecurringRule(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('transactionType: $transactionType, ')
          ..write('categoryId: $categoryId, ')
          ..write('paymentMethodId: $paymentMethodId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('title: $title, ')
          ..write('frequency: $frequency, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('nextRunDate: $nextRunDate, ')
          ..write('endDate: $endDate, ')
          ..write('autoCreate: $autoCreate, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    transactionType,
    categoryId,
    paymentMethodId,
    amountMinor,
    currencyCode,
    title,
    frequency,
    dayOfMonth,
    nextRunDate,
    endDate,
    autoCreate,
    isActive,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalRecurringRule &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.transactionType == this.transactionType &&
          other.categoryId == this.categoryId &&
          other.paymentMethodId == this.paymentMethodId &&
          other.amountMinor == this.amountMinor &&
          other.currencyCode == this.currencyCode &&
          other.title == this.title &&
          other.frequency == this.frequency &&
          other.dayOfMonth == this.dayOfMonth &&
          other.nextRunDate == this.nextRunDate &&
          other.endDate == this.endDate &&
          other.autoCreate == this.autoCreate &&
          other.isActive == this.isActive &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalRecurringRulesCompanion extends UpdateCompanion<LocalRecurringRule> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> transactionType;
  final Value<String> categoryId;
  final Value<String?> paymentMethodId;
  final Value<int> amountMinor;
  final Value<String> currencyCode;
  final Value<String> title;
  final Value<String> frequency;
  final Value<int?> dayOfMonth;
  final Value<String> nextRunDate;
  final Value<String?> endDate;
  final Value<bool> autoCreate;
  final Value<bool> isActive;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalRecurringRulesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.paymentMethodId = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.title = const Value.absent(),
    this.frequency = const Value.absent(),
    this.dayOfMonth = const Value.absent(),
    this.nextRunDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.autoCreate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalRecurringRulesCompanion.insert({
    required String id,
    required String userId,
    this.transactionType = const Value.absent(),
    required String categoryId,
    this.paymentMethodId = const Value.absent(),
    required int amountMinor,
    required String currencyCode,
    required String title,
    required String frequency,
    this.dayOfMonth = const Value.absent(),
    required String nextRunDate,
    this.endDate = const Value.absent(),
    this.autoCreate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       categoryId = Value(categoryId),
       amountMinor = Value(amountMinor),
       currencyCode = Value(currencyCode),
       title = Value(title),
       frequency = Value(frequency),
       nextRunDate = Value(nextRunDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalRecurringRule> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? transactionType,
    Expression<String>? categoryId,
    Expression<String>? paymentMethodId,
    Expression<int>? amountMinor,
    Expression<String>? currencyCode,
    Expression<String>? title,
    Expression<String>? frequency,
    Expression<int>? dayOfMonth,
    Expression<String>? nextRunDate,
    Expression<String>? endDate,
    Expression<bool>? autoCreate,
    Expression<bool>? isActive,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (transactionType != null) 'transaction_type': transactionType,
      if (categoryId != null) 'category_id': categoryId,
      if (paymentMethodId != null) 'payment_method_id': paymentMethodId,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (title != null) 'title': title,
      if (frequency != null) 'frequency': frequency,
      if (dayOfMonth != null) 'day_of_month': dayOfMonth,
      if (nextRunDate != null) 'next_run_date': nextRunDate,
      if (endDate != null) 'end_date': endDate,
      if (autoCreate != null) 'auto_create': autoCreate,
      if (isActive != null) 'is_active': isActive,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalRecurringRulesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? transactionType,
    Value<String>? categoryId,
    Value<String?>? paymentMethodId,
    Value<int>? amountMinor,
    Value<String>? currencyCode,
    Value<String>? title,
    Value<String>? frequency,
    Value<int?>? dayOfMonth,
    Value<String>? nextRunDate,
    Value<String?>? endDate,
    Value<bool>? autoCreate,
    Value<bool>? isActive,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalRecurringRulesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      transactionType: transactionType ?? this.transactionType,
      categoryId: categoryId ?? this.categoryId,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      amountMinor: amountMinor ?? this.amountMinor,
      currencyCode: currencyCode ?? this.currencyCode,
      title: title ?? this.title,
      frequency: frequency ?? this.frequency,
      dayOfMonth: dayOfMonth ?? this.dayOfMonth,
      nextRunDate: nextRunDate ?? this.nextRunDate,
      endDate: endDate ?? this.endDate,
      autoCreate: autoCreate ?? this.autoCreate,
      isActive: isActive ?? this.isActive,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (paymentMethodId.present) {
      map['payment_method_id'] = Variable<String>(paymentMethodId.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (dayOfMonth.present) {
      map['day_of_month'] = Variable<int>(dayOfMonth.value);
    }
    if (nextRunDate.present) {
      map['next_run_date'] = Variable<String>(nextRunDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (autoCreate.present) {
      map['auto_create'] = Variable<bool>(autoCreate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalRecurringRulesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('transactionType: $transactionType, ')
          ..write('categoryId: $categoryId, ')
          ..write('paymentMethodId: $paymentMethodId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('title: $title, ')
          ..write('frequency: $frequency, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('nextRunDate: $nextRunDate, ')
          ..write('endDate: $endDate, ')
          ..write('autoCreate: $autoCreate, ')
          ..write('isActive: $isActive, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalTransactionsTable extends LocalTransactions
    with TableInfo<$LocalTransactionsTable, LocalTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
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
  static const VerificationMeta _paymentMethodIdMeta = const VerificationMeta(
    'paymentMethodId',
  );
  @override
  late final GeneratedColumn<String> paymentMethodId = GeneratedColumn<String>(
    'payment_method_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _destinationPaymentMethodIdMeta =
      const VerificationMeta('destinationPaymentMethodId');
  @override
  late final GeneratedColumn<String> destinationPaymentMethodId =
      GeneratedColumn<String>(
        'destination_payment_method_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _refundOfTransactionIdMeta =
      const VerificationMeta('refundOfTransactionId');
  @override
  late final GeneratedColumn<String> refundOfTransactionId =
      GeneratedColumn<String>(
        'refund_of_transaction_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _recurringRuleIdMeta = const VerificationMeta(
    'recurringRuleId',
  );
  @override
  late final GeneratedColumn<String> recurringRuleId = GeneratedColumn<String>(
    'recurring_rule_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recurringOccurrenceDateMeta =
      const VerificationMeta('recurringOccurrenceDate');
  @override
  late final GeneratedColumn<String> recurringOccurrenceDate =
      GeneratedColumn<String>(
        'recurring_occurrence_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<String> transactionDate = GeneratedColumn<String>(
    'transaction_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _merchantOrTitleMeta = const VerificationMeta(
    'merchantOrTitle',
  );
  @override
  late final GeneratedColumn<String> merchantOrTitle = GeneratedColumn<String>(
    'merchant_or_title',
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
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    transactionType,
    categoryId,
    paymentMethodId,
    destinationPaymentMethodId,
    refundOfTransactionId,
    recurringRuleId,
    recurringOccurrenceDate,
    amountMinor,
    currencyCode,
    transactionDate,
    merchantOrTitle,
    note,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('payment_method_id')) {
      context.handle(
        _paymentMethodIdMeta,
        paymentMethodId.isAcceptableOrUnknown(
          data['payment_method_id']!,
          _paymentMethodIdMeta,
        ),
      );
    }
    if (data.containsKey('destination_payment_method_id')) {
      context.handle(
        _destinationPaymentMethodIdMeta,
        destinationPaymentMethodId.isAcceptableOrUnknown(
          data['destination_payment_method_id']!,
          _destinationPaymentMethodIdMeta,
        ),
      );
    }
    if (data.containsKey('refund_of_transaction_id')) {
      context.handle(
        _refundOfTransactionIdMeta,
        refundOfTransactionId.isAcceptableOrUnknown(
          data['refund_of_transaction_id']!,
          _refundOfTransactionIdMeta,
        ),
      );
    }
    if (data.containsKey('recurring_rule_id')) {
      context.handle(
        _recurringRuleIdMeta,
        recurringRuleId.isAcceptableOrUnknown(
          data['recurring_rule_id']!,
          _recurringRuleIdMeta,
        ),
      );
    }
    if (data.containsKey('recurring_occurrence_date')) {
      context.handle(
        _recurringOccurrenceDateMeta,
        recurringOccurrenceDate.isAcceptableOrUnknown(
          data['recurring_occurrence_date']!,
          _recurringOccurrenceDateMeta,
        ),
      );
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('merchant_or_title')) {
      context.handle(
        _merchantOrTitleMeta,
        merchantOrTitle.isAcceptableOrUnknown(
          data['merchant_or_title']!,
          _merchantOrTitleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_merchantOrTitleMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  LocalTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      paymentMethodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method_id'],
      ),
      destinationPaymentMethodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_payment_method_id'],
      ),
      refundOfTransactionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}refund_of_transaction_id'],
      ),
      recurringRuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurring_rule_id'],
      ),
      recurringOccurrenceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurring_occurrence_date'],
      ),
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_date'],
      )!,
      merchantOrTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}merchant_or_title'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LocalTransactionsTable createAlias(String alias) {
    return $LocalTransactionsTable(attachedDatabase, alias);
  }
}

class LocalTransaction extends DataClass
    implements Insertable<LocalTransaction> {
  final String id;
  final String userId;
  final String transactionType;
  final String? categoryId;
  final String? paymentMethodId;
  final String? destinationPaymentMethodId;
  final String? refundOfTransactionId;
  final String? recurringRuleId;
  final String? recurringOccurrenceDate;
  final int amountMinor;
  final String currencyCode;
  final String transactionDate;
  final String merchantOrTitle;
  final String? note;
  final int version;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const LocalTransaction({
    required this.id,
    required this.userId,
    required this.transactionType,
    this.categoryId,
    this.paymentMethodId,
    this.destinationPaymentMethodId,
    this.refundOfTransactionId,
    this.recurringRuleId,
    this.recurringOccurrenceDate,
    required this.amountMinor,
    required this.currencyCode,
    required this.transactionDate,
    required this.merchantOrTitle,
    this.note,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['transaction_type'] = Variable<String>(transactionType);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    if (!nullToAbsent || paymentMethodId != null) {
      map['payment_method_id'] = Variable<String>(paymentMethodId);
    }
    if (!nullToAbsent || destinationPaymentMethodId != null) {
      map['destination_payment_method_id'] = Variable<String>(
        destinationPaymentMethodId,
      );
    }
    if (!nullToAbsent || refundOfTransactionId != null) {
      map['refund_of_transaction_id'] = Variable<String>(refundOfTransactionId);
    }
    if (!nullToAbsent || recurringRuleId != null) {
      map['recurring_rule_id'] = Variable<String>(recurringRuleId);
    }
    if (!nullToAbsent || recurringOccurrenceDate != null) {
      map['recurring_occurrence_date'] = Variable<String>(
        recurringOccurrenceDate,
      );
    }
    map['amount_minor'] = Variable<int>(amountMinor);
    map['currency_code'] = Variable<String>(currencyCode);
    map['transaction_date'] = Variable<String>(transactionDate);
    map['merchant_or_title'] = Variable<String>(merchantOrTitle);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  LocalTransactionsCompanion toCompanion(bool nullToAbsent) {
    return LocalTransactionsCompanion(
      id: Value(id),
      userId: Value(userId),
      transactionType: Value(transactionType),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      paymentMethodId: paymentMethodId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethodId),
      destinationPaymentMethodId:
          destinationPaymentMethodId == null && nullToAbsent
          ? const Value.absent()
          : Value(destinationPaymentMethodId),
      refundOfTransactionId: refundOfTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(refundOfTransactionId),
      recurringRuleId: recurringRuleId == null && nullToAbsent
          ? const Value.absent()
          : Value(recurringRuleId),
      recurringOccurrenceDate: recurringOccurrenceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(recurringOccurrenceDate),
      amountMinor: Value(amountMinor),
      currencyCode: Value(currencyCode),
      transactionDate: Value(transactionDate),
      merchantOrTitle: Value(merchantOrTitle),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LocalTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalTransaction(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      paymentMethodId: serializer.fromJson<String?>(json['paymentMethodId']),
      destinationPaymentMethodId: serializer.fromJson<String?>(
        json['destinationPaymentMethodId'],
      ),
      refundOfTransactionId: serializer.fromJson<String?>(
        json['refundOfTransactionId'],
      ),
      recurringRuleId: serializer.fromJson<String?>(json['recurringRuleId']),
      recurringOccurrenceDate: serializer.fromJson<String?>(
        json['recurringOccurrenceDate'],
      ),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      transactionDate: serializer.fromJson<String>(json['transactionDate']),
      merchantOrTitle: serializer.fromJson<String>(json['merchantOrTitle']),
      note: serializer.fromJson<String?>(json['note']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'transactionType': serializer.toJson<String>(transactionType),
      'categoryId': serializer.toJson<String?>(categoryId),
      'paymentMethodId': serializer.toJson<String?>(paymentMethodId),
      'destinationPaymentMethodId': serializer.toJson<String?>(
        destinationPaymentMethodId,
      ),
      'refundOfTransactionId': serializer.toJson<String?>(
        refundOfTransactionId,
      ),
      'recurringRuleId': serializer.toJson<String?>(recurringRuleId),
      'recurringOccurrenceDate': serializer.toJson<String?>(
        recurringOccurrenceDate,
      ),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'transactionDate': serializer.toJson<String>(transactionDate),
      'merchantOrTitle': serializer.toJson<String>(merchantOrTitle),
      'note': serializer.toJson<String?>(note),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  LocalTransaction copyWith({
    String? id,
    String? userId,
    String? transactionType,
    Value<String?> categoryId = const Value.absent(),
    Value<String?> paymentMethodId = const Value.absent(),
    Value<String?> destinationPaymentMethodId = const Value.absent(),
    Value<String?> refundOfTransactionId = const Value.absent(),
    Value<String?> recurringRuleId = const Value.absent(),
    Value<String?> recurringOccurrenceDate = const Value.absent(),
    int? amountMinor,
    String? currencyCode,
    String? transactionDate,
    String? merchantOrTitle,
    Value<String?> note = const Value.absent(),
    int? version,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => LocalTransaction(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    transactionType: transactionType ?? this.transactionType,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    paymentMethodId: paymentMethodId.present
        ? paymentMethodId.value
        : this.paymentMethodId,
    destinationPaymentMethodId: destinationPaymentMethodId.present
        ? destinationPaymentMethodId.value
        : this.destinationPaymentMethodId,
    refundOfTransactionId: refundOfTransactionId.present
        ? refundOfTransactionId.value
        : this.refundOfTransactionId,
    recurringRuleId: recurringRuleId.present
        ? recurringRuleId.value
        : this.recurringRuleId,
    recurringOccurrenceDate: recurringOccurrenceDate.present
        ? recurringOccurrenceDate.value
        : this.recurringOccurrenceDate,
    amountMinor: amountMinor ?? this.amountMinor,
    currencyCode: currencyCode ?? this.currencyCode,
    transactionDate: transactionDate ?? this.transactionDate,
    merchantOrTitle: merchantOrTitle ?? this.merchantOrTitle,
    note: note.present ? note.value : this.note,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LocalTransaction copyWithCompanion(LocalTransactionsCompanion data) {
    return LocalTransaction(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      paymentMethodId: data.paymentMethodId.present
          ? data.paymentMethodId.value
          : this.paymentMethodId,
      destinationPaymentMethodId: data.destinationPaymentMethodId.present
          ? data.destinationPaymentMethodId.value
          : this.destinationPaymentMethodId,
      refundOfTransactionId: data.refundOfTransactionId.present
          ? data.refundOfTransactionId.value
          : this.refundOfTransactionId,
      recurringRuleId: data.recurringRuleId.present
          ? data.recurringRuleId.value
          : this.recurringRuleId,
      recurringOccurrenceDate: data.recurringOccurrenceDate.present
          ? data.recurringOccurrenceDate.value
          : this.recurringOccurrenceDate,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      merchantOrTitle: data.merchantOrTitle.present
          ? data.merchantOrTitle.value
          : this.merchantOrTitle,
      note: data.note.present ? data.note.value : this.note,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalTransaction(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('transactionType: $transactionType, ')
          ..write('categoryId: $categoryId, ')
          ..write('paymentMethodId: $paymentMethodId, ')
          ..write('destinationPaymentMethodId: $destinationPaymentMethodId, ')
          ..write('refundOfTransactionId: $refundOfTransactionId, ')
          ..write('recurringRuleId: $recurringRuleId, ')
          ..write('recurringOccurrenceDate: $recurringOccurrenceDate, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('merchantOrTitle: $merchantOrTitle, ')
          ..write('note: $note, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    transactionType,
    categoryId,
    paymentMethodId,
    destinationPaymentMethodId,
    refundOfTransactionId,
    recurringRuleId,
    recurringOccurrenceDate,
    amountMinor,
    currencyCode,
    transactionDate,
    merchantOrTitle,
    note,
    version,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalTransaction &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.transactionType == this.transactionType &&
          other.categoryId == this.categoryId &&
          other.paymentMethodId == this.paymentMethodId &&
          other.destinationPaymentMethodId == this.destinationPaymentMethodId &&
          other.refundOfTransactionId == this.refundOfTransactionId &&
          other.recurringRuleId == this.recurringRuleId &&
          other.recurringOccurrenceDate == this.recurringOccurrenceDate &&
          other.amountMinor == this.amountMinor &&
          other.currencyCode == this.currencyCode &&
          other.transactionDate == this.transactionDate &&
          other.merchantOrTitle == this.merchantOrTitle &&
          other.note == this.note &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LocalTransactionsCompanion extends UpdateCompanion<LocalTransaction> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> transactionType;
  final Value<String?> categoryId;
  final Value<String?> paymentMethodId;
  final Value<String?> destinationPaymentMethodId;
  final Value<String?> refundOfTransactionId;
  final Value<String?> recurringRuleId;
  final Value<String?> recurringOccurrenceDate;
  final Value<int> amountMinor;
  final Value<String> currencyCode;
  final Value<String> transactionDate;
  final Value<String> merchantOrTitle;
  final Value<String?> note;
  final Value<int> version;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const LocalTransactionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.paymentMethodId = const Value.absent(),
    this.destinationPaymentMethodId = const Value.absent(),
    this.refundOfTransactionId = const Value.absent(),
    this.recurringRuleId = const Value.absent(),
    this.recurringOccurrenceDate = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.merchantOrTitle = const Value.absent(),
    this.note = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalTransactionsCompanion.insert({
    required String id,
    required String userId,
    required String transactionType,
    this.categoryId = const Value.absent(),
    this.paymentMethodId = const Value.absent(),
    this.destinationPaymentMethodId = const Value.absent(),
    this.refundOfTransactionId = const Value.absent(),
    this.recurringRuleId = const Value.absent(),
    this.recurringOccurrenceDate = const Value.absent(),
    required int amountMinor,
    required String currencyCode,
    required String transactionDate,
    required String merchantOrTitle,
    this.note = const Value.absent(),
    this.version = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       transactionType = Value(transactionType),
       amountMinor = Value(amountMinor),
       currencyCode = Value(currencyCode),
       transactionDate = Value(transactionDate),
       merchantOrTitle = Value(merchantOrTitle),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LocalTransaction> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? transactionType,
    Expression<String>? categoryId,
    Expression<String>? paymentMethodId,
    Expression<String>? destinationPaymentMethodId,
    Expression<String>? refundOfTransactionId,
    Expression<String>? recurringRuleId,
    Expression<String>? recurringOccurrenceDate,
    Expression<int>? amountMinor,
    Expression<String>? currencyCode,
    Expression<String>? transactionDate,
    Expression<String>? merchantOrTitle,
    Expression<String>? note,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (transactionType != null) 'transaction_type': transactionType,
      if (categoryId != null) 'category_id': categoryId,
      if (paymentMethodId != null) 'payment_method_id': paymentMethodId,
      if (destinationPaymentMethodId != null)
        'destination_payment_method_id': destinationPaymentMethodId,
      if (refundOfTransactionId != null)
        'refund_of_transaction_id': refundOfTransactionId,
      if (recurringRuleId != null) 'recurring_rule_id': recurringRuleId,
      if (recurringOccurrenceDate != null)
        'recurring_occurrence_date': recurringOccurrenceDate,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (merchantOrTitle != null) 'merchant_or_title': merchantOrTitle,
      if (note != null) 'note': note,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalTransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? transactionType,
    Value<String?>? categoryId,
    Value<String?>? paymentMethodId,
    Value<String?>? destinationPaymentMethodId,
    Value<String?>? refundOfTransactionId,
    Value<String?>? recurringRuleId,
    Value<String?>? recurringOccurrenceDate,
    Value<int>? amountMinor,
    Value<String>? currencyCode,
    Value<String>? transactionDate,
    Value<String>? merchantOrTitle,
    Value<String?>? note,
    Value<int>? version,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LocalTransactionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      transactionType: transactionType ?? this.transactionType,
      categoryId: categoryId ?? this.categoryId,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      destinationPaymentMethodId:
          destinationPaymentMethodId ?? this.destinationPaymentMethodId,
      refundOfTransactionId:
          refundOfTransactionId ?? this.refundOfTransactionId,
      recurringRuleId: recurringRuleId ?? this.recurringRuleId,
      recurringOccurrenceDate:
          recurringOccurrenceDate ?? this.recurringOccurrenceDate,
      amountMinor: amountMinor ?? this.amountMinor,
      currencyCode: currencyCode ?? this.currencyCode,
      transactionDate: transactionDate ?? this.transactionDate,
      merchantOrTitle: merchantOrTitle ?? this.merchantOrTitle,
      note: note ?? this.note,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (paymentMethodId.present) {
      map['payment_method_id'] = Variable<String>(paymentMethodId.value);
    }
    if (destinationPaymentMethodId.present) {
      map['destination_payment_method_id'] = Variable<String>(
        destinationPaymentMethodId.value,
      );
    }
    if (refundOfTransactionId.present) {
      map['refund_of_transaction_id'] = Variable<String>(
        refundOfTransactionId.value,
      );
    }
    if (recurringRuleId.present) {
      map['recurring_rule_id'] = Variable<String>(recurringRuleId.value);
    }
    if (recurringOccurrenceDate.present) {
      map['recurring_occurrence_date'] = Variable<String>(
        recurringOccurrenceDate.value,
      );
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<String>(transactionDate.value);
    }
    if (merchantOrTitle.present) {
      map['merchant_or_title'] = Variable<String>(merchantOrTitle.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('transactionType: $transactionType, ')
          ..write('categoryId: $categoryId, ')
          ..write('paymentMethodId: $paymentMethodId, ')
          ..write('destinationPaymentMethodId: $destinationPaymentMethodId, ')
          ..write('refundOfTransactionId: $refundOfTransactionId, ')
          ..write('recurringRuleId: $recurringRuleId, ')
          ..write('recurringOccurrenceDate: $recurringOccurrenceDate, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('merchantOrTitle: $merchantOrTitle, ')
          ..write('note: $note, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxTable extends SyncOutbox
    with TableInfo<$SyncOutboxTable, SyncOutboxData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localSeqMeta = const VerificationMeta(
    'localSeq',
  );
  @override
  late final GeneratedColumn<int> localSeq = GeneratedColumn<int>(
    'local_seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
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
  static const VerificationMeta _baseVersionMeta = const VerificationMeta(
    'baseVersion',
  );
  @override
  late final GeneratedColumn<int> baseVersion = GeneratedColumn<int>(
    'base_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdLocallyMeta = const VerificationMeta(
    'createdLocally',
  );
  @override
  late final GeneratedColumn<bool> createdLocally = GeneratedColumn<bool>(
    'created_locally',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("created_locally" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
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
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final GeneratedColumn<String> nextRetryAt = GeneratedColumn<String>(
    'next_retry_at',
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
    defaultValue: const Constant('pending'),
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    localSeq,
    entityType,
    entityId,
    operation,
    payloadJson,
    baseVersion,
    createdLocally,
    idempotencyKey,
    retryCount,
    nextRetryAt,
    status,
    lastError,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncOutboxData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_seq')) {
      context.handle(
        _localSeqMeta,
        localSeq.isAcceptableOrUnknown(data['local_seq']!, _localSeqMeta),
      );
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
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
    if (data.containsKey('base_version')) {
      context.handle(
        _baseVersionMeta,
        baseVersion.isAcceptableOrUnknown(
          data['base_version']!,
          _baseVersionMeta,
        ),
      );
    }
    if (data.containsKey('created_locally')) {
      context.handle(
        _createdLocallyMeta,
        createdLocally.isAcceptableOrUnknown(
          data['created_locally']!,
          _createdLocallyMeta,
        ),
      );
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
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
  Set<GeneratedColumn> get $primaryKey => {localSeq};
  @override
  SyncOutboxData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxData(
      localSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_seq'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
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
      baseVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_version'],
      )!,
      createdLocally: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}created_locally'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_retry_at'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SyncOutboxTable createAlias(String alias) {
    return $SyncOutboxTable(attachedDatabase, alias);
  }
}

class SyncOutboxData extends DataClass implements Insertable<SyncOutboxData> {
  final int localSeq;
  final String entityType;
  final String entityId;
  final String operation;
  final String payloadJson;
  final int baseVersion;
  final bool createdLocally;
  final String idempotencyKey;
  final int retryCount;
  final String? nextRetryAt;
  final String status;
  final String? lastError;
  final String createdAt;
  const SyncOutboxData({
    required this.localSeq,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.payloadJson,
    required this.baseVersion,
    required this.createdLocally,
    required this.idempotencyKey,
    required this.retryCount,
    this.nextRetryAt,
    required this.status,
    this.lastError,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_seq'] = Variable<int>(localSeq);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['base_version'] = Variable<int>(baseVersion);
    map['created_locally'] = Variable<bool>(createdLocally);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<String>(nextRetryAt);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  SyncOutboxCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxCompanion(
      localSeq: Value(localSeq),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      baseVersion: Value(baseVersion),
      createdLocally: Value(createdLocally),
      idempotencyKey: Value(idempotencyKey),
      retryCount: Value(retryCount),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
      status: Value(status),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
    );
  }

  factory SyncOutboxData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxData(
      localSeq: serializer.fromJson<int>(json['localSeq']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      baseVersion: serializer.fromJson<int>(json['baseVersion']),
      createdLocally: serializer.fromJson<bool>(json['createdLocally']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      nextRetryAt: serializer.fromJson<String?>(json['nextRetryAt']),
      status: serializer.fromJson<String>(json['status']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localSeq': serializer.toJson<int>(localSeq),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'baseVersion': serializer.toJson<int>(baseVersion),
      'createdLocally': serializer.toJson<bool>(createdLocally),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'retryCount': serializer.toJson<int>(retryCount),
      'nextRetryAt': serializer.toJson<String?>(nextRetryAt),
      'status': serializer.toJson<String>(status),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  SyncOutboxData copyWith({
    int? localSeq,
    String? entityType,
    String? entityId,
    String? operation,
    String? payloadJson,
    int? baseVersion,
    bool? createdLocally,
    String? idempotencyKey,
    int? retryCount,
    Value<String?> nextRetryAt = const Value.absent(),
    String? status,
    Value<String?> lastError = const Value.absent(),
    String? createdAt,
  }) => SyncOutboxData(
    localSeq: localSeq ?? this.localSeq,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    baseVersion: baseVersion ?? this.baseVersion,
    createdLocally: createdLocally ?? this.createdLocally,
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    retryCount: retryCount ?? this.retryCount,
    nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
    status: status ?? this.status,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncOutboxData copyWithCompanion(SyncOutboxCompanion data) {
    return SyncOutboxData(
      localSeq: data.localSeq.present ? data.localSeq.value : this.localSeq,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      baseVersion: data.baseVersion.present
          ? data.baseVersion.value
          : this.baseVersion,
      createdLocally: data.createdLocally.present
          ? data.createdLocally.value
          : this.createdLocally,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
      status: data.status.present ? data.status.value : this.status,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxData(')
          ..write('localSeq: $localSeq, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('createdLocally: $createdLocally, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    localSeq,
    entityType,
    entityId,
    operation,
    payloadJson,
    baseVersion,
    createdLocally,
    idempotencyKey,
    retryCount,
    nextRetryAt,
    status,
    lastError,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxData &&
          other.localSeq == this.localSeq &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.baseVersion == this.baseVersion &&
          other.createdLocally == this.createdLocally &&
          other.idempotencyKey == this.idempotencyKey &&
          other.retryCount == this.retryCount &&
          other.nextRetryAt == this.nextRetryAt &&
          other.status == this.status &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt);
}

class SyncOutboxCompanion extends UpdateCompanion<SyncOutboxData> {
  final Value<int> localSeq;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<int> baseVersion;
  final Value<bool> createdLocally;
  final Value<String> idempotencyKey;
  final Value<int> retryCount;
  final Value<String?> nextRetryAt;
  final Value<String> status;
  final Value<String?> lastError;
  final Value<String> createdAt;
  const SyncOutboxCompanion({
    this.localSeq = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.baseVersion = const Value.absent(),
    this.createdLocally = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SyncOutboxCompanion.insert({
    this.localSeq = const Value.absent(),
    required String entityType,
    required String entityId,
    required String operation,
    required String payloadJson,
    this.baseVersion = const Value.absent(),
    this.createdLocally = const Value.absent(),
    required String idempotencyKey,
    this.retryCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    required String createdAt,
  }) : entityType = Value(entityType),
       entityId = Value(entityId),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       idempotencyKey = Value(idempotencyKey),
       createdAt = Value(createdAt);
  static Insertable<SyncOutboxData> custom({
    Expression<int>? localSeq,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<int>? baseVersion,
    Expression<bool>? createdLocally,
    Expression<String>? idempotencyKey,
    Expression<int>? retryCount,
    Expression<String>? nextRetryAt,
    Expression<String>? status,
    Expression<String>? lastError,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (localSeq != null) 'local_seq': localSeq,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (baseVersion != null) 'base_version': baseVersion,
      if (createdLocally != null) 'created_locally': createdLocally,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (retryCount != null) 'retry_count': retryCount,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (status != null) 'status': status,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SyncOutboxCompanion copyWith({
    Value<int>? localSeq,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<int>? baseVersion,
    Value<bool>? createdLocally,
    Value<String>? idempotencyKey,
    Value<int>? retryCount,
    Value<String?>? nextRetryAt,
    Value<String>? status,
    Value<String?>? lastError,
    Value<String>? createdAt,
  }) {
    return SyncOutboxCompanion(
      localSeq: localSeq ?? this.localSeq,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      baseVersion: baseVersion ?? this.baseVersion,
      createdLocally: createdLocally ?? this.createdLocally,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      retryCount: retryCount ?? this.retryCount,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      status: status ?? this.status,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localSeq.present) {
      map['local_seq'] = Variable<int>(localSeq.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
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
    if (baseVersion.present) {
      map['base_version'] = Variable<int>(baseVersion.value);
    }
    if (createdLocally.present) {
      map['created_locally'] = Variable<bool>(createdLocally.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<String>(nextRetryAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxCompanion(')
          ..write('localSeq: $localSeq, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('createdLocally: $createdLocally, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SyncCheckpointsTable extends SyncCheckpoints
    with TableInfo<$SyncCheckpointsTable, SyncCheckpoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCheckpointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastPulledAtMeta = const VerificationMeta(
    'lastPulledAt',
  );
  @override
  late final GeneratedColumn<String> lastPulledAt = GeneratedColumn<String>(
    'last_pulled_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [entityType, lastPulledAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_checkpoints';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCheckpoint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('last_pulled_at')) {
      context.handle(
        _lastPulledAtMeta,
        lastPulledAt.isAcceptableOrUnknown(
          data['last_pulled_at']!,
          _lastPulledAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastPulledAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entityType};
  @override
  SyncCheckpoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCheckpoint(
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      lastPulledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_pulled_at'],
      )!,
    );
  }

  @override
  $SyncCheckpointsTable createAlias(String alias) {
    return $SyncCheckpointsTable(attachedDatabase, alias);
  }
}

class SyncCheckpoint extends DataClass implements Insertable<SyncCheckpoint> {
  final String entityType;
  final String lastPulledAt;
  const SyncCheckpoint({required this.entityType, required this.lastPulledAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entity_type'] = Variable<String>(entityType);
    map['last_pulled_at'] = Variable<String>(lastPulledAt);
    return map;
  }

  SyncCheckpointsCompanion toCompanion(bool nullToAbsent) {
    return SyncCheckpointsCompanion(
      entityType: Value(entityType),
      lastPulledAt: Value(lastPulledAt),
    );
  }

  factory SyncCheckpoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCheckpoint(
      entityType: serializer.fromJson<String>(json['entityType']),
      lastPulledAt: serializer.fromJson<String>(json['lastPulledAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entityType': serializer.toJson<String>(entityType),
      'lastPulledAt': serializer.toJson<String>(lastPulledAt),
    };
  }

  SyncCheckpoint copyWith({String? entityType, String? lastPulledAt}) =>
      SyncCheckpoint(
        entityType: entityType ?? this.entityType,
        lastPulledAt: lastPulledAt ?? this.lastPulledAt,
      );
  SyncCheckpoint copyWithCompanion(SyncCheckpointsCompanion data) {
    return SyncCheckpoint(
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      lastPulledAt: data.lastPulledAt.present
          ? data.lastPulledAt.value
          : this.lastPulledAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCheckpoint(')
          ..write('entityType: $entityType, ')
          ..write('lastPulledAt: $lastPulledAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entityType, lastPulledAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCheckpoint &&
          other.entityType == this.entityType &&
          other.lastPulledAt == this.lastPulledAt);
}

class SyncCheckpointsCompanion extends UpdateCompanion<SyncCheckpoint> {
  final Value<String> entityType;
  final Value<String> lastPulledAt;
  final Value<int> rowid;
  const SyncCheckpointsCompanion({
    this.entityType = const Value.absent(),
    this.lastPulledAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncCheckpointsCompanion.insert({
    required String entityType,
    required String lastPulledAt,
    this.rowid = const Value.absent(),
  }) : entityType = Value(entityType),
       lastPulledAt = Value(lastPulledAt);
  static Insertable<SyncCheckpoint> custom({
    Expression<String>? entityType,
    Expression<String>? lastPulledAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entityType != null) 'entity_type': entityType,
      if (lastPulledAt != null) 'last_pulled_at': lastPulledAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncCheckpointsCompanion copyWith({
    Value<String>? entityType,
    Value<String>? lastPulledAt,
    Value<int>? rowid,
  }) {
    return SyncCheckpointsCompanion(
      entityType: entityType ?? this.entityType,
      lastPulledAt: lastPulledAt ?? this.lastPulledAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (lastPulledAt.present) {
      map['last_pulled_at'] = Variable<String>(lastPulledAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCheckpointsCompanion(')
          ..write('entityType: $entityType, ')
          ..write('lastPulledAt: $lastPulledAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActivePomodoroStatesTable extends ActivePomodoroStates
    with TableInfo<$ActivePomodoroStatesTable, ActivePomodoroState> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivePomodoroStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientSessionIdMeta = const VerificationMeta(
    'clientSessionId',
  );
  @override
  late final GeneratedColumn<String> clientSessionId = GeneratedColumn<String>(
    'client_session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionTypeMeta = const VerificationMeta(
    'sessionType',
  );
  @override
  late final GeneratedColumn<String> sessionType = GeneratedColumn<String>(
    'session_type',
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
  static const VerificationMeta _plannedDurationSecMeta =
      const VerificationMeta('plannedDurationSec');
  @override
  late final GeneratedColumn<int> plannedDurationSec = GeneratedColumn<int>(
    'planned_duration_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accumulatedElapsedSecMeta =
      const VerificationMeta('accumulatedElapsedSec');
  @override
  late final GeneratedColumn<int> accumulatedElapsedSec = GeneratedColumn<int>(
    'accumulated_elapsed_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedFocusCyclesMeta =
      const VerificationMeta('completedFocusCycles');
  @override
  late final GeneratedColumn<int> completedFocusCycles = GeneratedColumn<int>(
    'completed_focus_cycles',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sessionStartedUtcMeta = const VerificationMeta(
    'sessionStartedUtc',
  );
  @override
  late final GeneratedColumn<String> sessionStartedUtc =
      GeneratedColumn<String>(
        'session_started_utc',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _segmentStartedUtcMeta = const VerificationMeta(
    'segmentStartedUtc',
  );
  @override
  late final GeneratedColumn<String> segmentStartedUtc =
      GeneratedColumn<String>(
        'segment_started_utc',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _segmentStartedMonotonicMsMeta =
      const VerificationMeta('segmentStartedMonotonicMs');
  @override
  late final GeneratedColumn<int> segmentStartedMonotonicMs =
      GeneratedColumn<int>(
        'segment_started_monotonic_ms',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _subjectMeta = const VerificationMeta(
    'subject',
  );
  @override
  late final GeneratedColumn<String> subject = GeneratedColumn<String>(
    'subject',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deckIdMeta = const VerificationMeta('deckId');
  @override
  late final GeneratedColumn<String> deckId = GeneratedColumn<String>(
    'deck_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientSessionId,
    sessionType,
    status,
    plannedDurationSec,
    accumulatedElapsedSec,
    completedFocusCycles,
    sessionStartedUtc,
    segmentStartedUtc,
    segmentStartedMonotonicMs,
    subject,
    noteId,
    deckId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_pomodoro_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActivePomodoroState> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_session_id')) {
      context.handle(
        _clientSessionIdMeta,
        clientSessionId.isAcceptableOrUnknown(
          data['client_session_id']!,
          _clientSessionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientSessionIdMeta);
    }
    if (data.containsKey('session_type')) {
      context.handle(
        _sessionTypeMeta,
        sessionType.isAcceptableOrUnknown(
          data['session_type']!,
          _sessionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionTypeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('planned_duration_sec')) {
      context.handle(
        _plannedDurationSecMeta,
        plannedDurationSec.isAcceptableOrUnknown(
          data['planned_duration_sec']!,
          _plannedDurationSecMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedDurationSecMeta);
    }
    if (data.containsKey('accumulated_elapsed_sec')) {
      context.handle(
        _accumulatedElapsedSecMeta,
        accumulatedElapsedSec.isAcceptableOrUnknown(
          data['accumulated_elapsed_sec']!,
          _accumulatedElapsedSecMeta,
        ),
      );
    }
    if (data.containsKey('completed_focus_cycles')) {
      context.handle(
        _completedFocusCyclesMeta,
        completedFocusCycles.isAcceptableOrUnknown(
          data['completed_focus_cycles']!,
          _completedFocusCyclesMeta,
        ),
      );
    }
    if (data.containsKey('session_started_utc')) {
      context.handle(
        _sessionStartedUtcMeta,
        sessionStartedUtc.isAcceptableOrUnknown(
          data['session_started_utc']!,
          _sessionStartedUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionStartedUtcMeta);
    }
    if (data.containsKey('segment_started_utc')) {
      context.handle(
        _segmentStartedUtcMeta,
        segmentStartedUtc.isAcceptableOrUnknown(
          data['segment_started_utc']!,
          _segmentStartedUtcMeta,
        ),
      );
    }
    if (data.containsKey('segment_started_monotonic_ms')) {
      context.handle(
        _segmentStartedMonotonicMsMeta,
        segmentStartedMonotonicMs.isAcceptableOrUnknown(
          data['segment_started_monotonic_ms']!,
          _segmentStartedMonotonicMsMeta,
        ),
      );
    }
    if (data.containsKey('subject')) {
      context.handle(
        _subjectMeta,
        subject.isAcceptableOrUnknown(data['subject']!, _subjectMeta),
      );
    }
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    }
    if (data.containsKey('deck_id')) {
      context.handle(
        _deckIdMeta,
        deckId.isAcceptableOrUnknown(data['deck_id']!, _deckIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActivePomodoroState map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivePomodoroState(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clientSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_session_id'],
      )!,
      sessionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      plannedDurationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_duration_sec'],
      )!,
      accumulatedElapsedSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accumulated_elapsed_sec'],
      )!,
      completedFocusCycles: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_focus_cycles'],
      )!,
      sessionStartedUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_started_utc'],
      )!,
      segmentStartedUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}segment_started_utc'],
      ),
      segmentStartedMonotonicMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}segment_started_monotonic_ms'],
      ),
      subject: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject'],
      ),
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      ),
      deckId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deck_id'],
      ),
    );
  }

  @override
  $ActivePomodoroStatesTable createAlias(String alias) {
    return $ActivePomodoroStatesTable(attachedDatabase, alias);
  }
}

class ActivePomodoroState extends DataClass
    implements Insertable<ActivePomodoroState> {
  final int id;
  final String clientSessionId;
  final String sessionType;
  final String status;
  final int plannedDurationSec;
  final int accumulatedElapsedSec;
  final int completedFocusCycles;
  final String sessionStartedUtc;
  final String? segmentStartedUtc;
  final int? segmentStartedMonotonicMs;
  final String? subject;
  final String? noteId;
  final String? deckId;
  const ActivePomodoroState({
    required this.id,
    required this.clientSessionId,
    required this.sessionType,
    required this.status,
    required this.plannedDurationSec,
    required this.accumulatedElapsedSec,
    required this.completedFocusCycles,
    required this.sessionStartedUtc,
    this.segmentStartedUtc,
    this.segmentStartedMonotonicMs,
    this.subject,
    this.noteId,
    this.deckId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_session_id'] = Variable<String>(clientSessionId);
    map['session_type'] = Variable<String>(sessionType);
    map['status'] = Variable<String>(status);
    map['planned_duration_sec'] = Variable<int>(plannedDurationSec);
    map['accumulated_elapsed_sec'] = Variable<int>(accumulatedElapsedSec);
    map['completed_focus_cycles'] = Variable<int>(completedFocusCycles);
    map['session_started_utc'] = Variable<String>(sessionStartedUtc);
    if (!nullToAbsent || segmentStartedUtc != null) {
      map['segment_started_utc'] = Variable<String>(segmentStartedUtc);
    }
    if (!nullToAbsent || segmentStartedMonotonicMs != null) {
      map['segment_started_monotonic_ms'] = Variable<int>(
        segmentStartedMonotonicMs,
      );
    }
    if (!nullToAbsent || subject != null) {
      map['subject'] = Variable<String>(subject);
    }
    if (!nullToAbsent || noteId != null) {
      map['note_id'] = Variable<String>(noteId);
    }
    if (!nullToAbsent || deckId != null) {
      map['deck_id'] = Variable<String>(deckId);
    }
    return map;
  }

  ActivePomodoroStatesCompanion toCompanion(bool nullToAbsent) {
    return ActivePomodoroStatesCompanion(
      id: Value(id),
      clientSessionId: Value(clientSessionId),
      sessionType: Value(sessionType),
      status: Value(status),
      plannedDurationSec: Value(plannedDurationSec),
      accumulatedElapsedSec: Value(accumulatedElapsedSec),
      completedFocusCycles: Value(completedFocusCycles),
      sessionStartedUtc: Value(sessionStartedUtc),
      segmentStartedUtc: segmentStartedUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(segmentStartedUtc),
      segmentStartedMonotonicMs:
          segmentStartedMonotonicMs == null && nullToAbsent
          ? const Value.absent()
          : Value(segmentStartedMonotonicMs),
      subject: subject == null && nullToAbsent
          ? const Value.absent()
          : Value(subject),
      noteId: noteId == null && nullToAbsent
          ? const Value.absent()
          : Value(noteId),
      deckId: deckId == null && nullToAbsent
          ? const Value.absent()
          : Value(deckId),
    );
  }

  factory ActivePomodoroState.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivePomodoroState(
      id: serializer.fromJson<int>(json['id']),
      clientSessionId: serializer.fromJson<String>(json['clientSessionId']),
      sessionType: serializer.fromJson<String>(json['sessionType']),
      status: serializer.fromJson<String>(json['status']),
      plannedDurationSec: serializer.fromJson<int>(json['plannedDurationSec']),
      accumulatedElapsedSec: serializer.fromJson<int>(
        json['accumulatedElapsedSec'],
      ),
      completedFocusCycles: serializer.fromJson<int>(
        json['completedFocusCycles'],
      ),
      sessionStartedUtc: serializer.fromJson<String>(json['sessionStartedUtc']),
      segmentStartedUtc: serializer.fromJson<String?>(
        json['segmentStartedUtc'],
      ),
      segmentStartedMonotonicMs: serializer.fromJson<int?>(
        json['segmentStartedMonotonicMs'],
      ),
      subject: serializer.fromJson<String?>(json['subject']),
      noteId: serializer.fromJson<String?>(json['noteId']),
      deckId: serializer.fromJson<String?>(json['deckId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientSessionId': serializer.toJson<String>(clientSessionId),
      'sessionType': serializer.toJson<String>(sessionType),
      'status': serializer.toJson<String>(status),
      'plannedDurationSec': serializer.toJson<int>(plannedDurationSec),
      'accumulatedElapsedSec': serializer.toJson<int>(accumulatedElapsedSec),
      'completedFocusCycles': serializer.toJson<int>(completedFocusCycles),
      'sessionStartedUtc': serializer.toJson<String>(sessionStartedUtc),
      'segmentStartedUtc': serializer.toJson<String?>(segmentStartedUtc),
      'segmentStartedMonotonicMs': serializer.toJson<int?>(
        segmentStartedMonotonicMs,
      ),
      'subject': serializer.toJson<String?>(subject),
      'noteId': serializer.toJson<String?>(noteId),
      'deckId': serializer.toJson<String?>(deckId),
    };
  }

  ActivePomodoroState copyWith({
    int? id,
    String? clientSessionId,
    String? sessionType,
    String? status,
    int? plannedDurationSec,
    int? accumulatedElapsedSec,
    int? completedFocusCycles,
    String? sessionStartedUtc,
    Value<String?> segmentStartedUtc = const Value.absent(),
    Value<int?> segmentStartedMonotonicMs = const Value.absent(),
    Value<String?> subject = const Value.absent(),
    Value<String?> noteId = const Value.absent(),
    Value<String?> deckId = const Value.absent(),
  }) => ActivePomodoroState(
    id: id ?? this.id,
    clientSessionId: clientSessionId ?? this.clientSessionId,
    sessionType: sessionType ?? this.sessionType,
    status: status ?? this.status,
    plannedDurationSec: plannedDurationSec ?? this.plannedDurationSec,
    accumulatedElapsedSec: accumulatedElapsedSec ?? this.accumulatedElapsedSec,
    completedFocusCycles: completedFocusCycles ?? this.completedFocusCycles,
    sessionStartedUtc: sessionStartedUtc ?? this.sessionStartedUtc,
    segmentStartedUtc: segmentStartedUtc.present
        ? segmentStartedUtc.value
        : this.segmentStartedUtc,
    segmentStartedMonotonicMs: segmentStartedMonotonicMs.present
        ? segmentStartedMonotonicMs.value
        : this.segmentStartedMonotonicMs,
    subject: subject.present ? subject.value : this.subject,
    noteId: noteId.present ? noteId.value : this.noteId,
    deckId: deckId.present ? deckId.value : this.deckId,
  );
  ActivePomodoroState copyWithCompanion(ActivePomodoroStatesCompanion data) {
    return ActivePomodoroState(
      id: data.id.present ? data.id.value : this.id,
      clientSessionId: data.clientSessionId.present
          ? data.clientSessionId.value
          : this.clientSessionId,
      sessionType: data.sessionType.present
          ? data.sessionType.value
          : this.sessionType,
      status: data.status.present ? data.status.value : this.status,
      plannedDurationSec: data.plannedDurationSec.present
          ? data.plannedDurationSec.value
          : this.plannedDurationSec,
      accumulatedElapsedSec: data.accumulatedElapsedSec.present
          ? data.accumulatedElapsedSec.value
          : this.accumulatedElapsedSec,
      completedFocusCycles: data.completedFocusCycles.present
          ? data.completedFocusCycles.value
          : this.completedFocusCycles,
      sessionStartedUtc: data.sessionStartedUtc.present
          ? data.sessionStartedUtc.value
          : this.sessionStartedUtc,
      segmentStartedUtc: data.segmentStartedUtc.present
          ? data.segmentStartedUtc.value
          : this.segmentStartedUtc,
      segmentStartedMonotonicMs: data.segmentStartedMonotonicMs.present
          ? data.segmentStartedMonotonicMs.value
          : this.segmentStartedMonotonicMs,
      subject: data.subject.present ? data.subject.value : this.subject,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      deckId: data.deckId.present ? data.deckId.value : this.deckId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivePomodoroState(')
          ..write('id: $id, ')
          ..write('clientSessionId: $clientSessionId, ')
          ..write('sessionType: $sessionType, ')
          ..write('status: $status, ')
          ..write('plannedDurationSec: $plannedDurationSec, ')
          ..write('accumulatedElapsedSec: $accumulatedElapsedSec, ')
          ..write('completedFocusCycles: $completedFocusCycles, ')
          ..write('sessionStartedUtc: $sessionStartedUtc, ')
          ..write('segmentStartedUtc: $segmentStartedUtc, ')
          ..write('segmentStartedMonotonicMs: $segmentStartedMonotonicMs, ')
          ..write('subject: $subject, ')
          ..write('noteId: $noteId, ')
          ..write('deckId: $deckId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientSessionId,
    sessionType,
    status,
    plannedDurationSec,
    accumulatedElapsedSec,
    completedFocusCycles,
    sessionStartedUtc,
    segmentStartedUtc,
    segmentStartedMonotonicMs,
    subject,
    noteId,
    deckId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivePomodoroState &&
          other.id == this.id &&
          other.clientSessionId == this.clientSessionId &&
          other.sessionType == this.sessionType &&
          other.status == this.status &&
          other.plannedDurationSec == this.plannedDurationSec &&
          other.accumulatedElapsedSec == this.accumulatedElapsedSec &&
          other.completedFocusCycles == this.completedFocusCycles &&
          other.sessionStartedUtc == this.sessionStartedUtc &&
          other.segmentStartedUtc == this.segmentStartedUtc &&
          other.segmentStartedMonotonicMs == this.segmentStartedMonotonicMs &&
          other.subject == this.subject &&
          other.noteId == this.noteId &&
          other.deckId == this.deckId);
}

class ActivePomodoroStatesCompanion
    extends UpdateCompanion<ActivePomodoroState> {
  final Value<int> id;
  final Value<String> clientSessionId;
  final Value<String> sessionType;
  final Value<String> status;
  final Value<int> plannedDurationSec;
  final Value<int> accumulatedElapsedSec;
  final Value<int> completedFocusCycles;
  final Value<String> sessionStartedUtc;
  final Value<String?> segmentStartedUtc;
  final Value<int?> segmentStartedMonotonicMs;
  final Value<String?> subject;
  final Value<String?> noteId;
  final Value<String?> deckId;
  const ActivePomodoroStatesCompanion({
    this.id = const Value.absent(),
    this.clientSessionId = const Value.absent(),
    this.sessionType = const Value.absent(),
    this.status = const Value.absent(),
    this.plannedDurationSec = const Value.absent(),
    this.accumulatedElapsedSec = const Value.absent(),
    this.completedFocusCycles = const Value.absent(),
    this.sessionStartedUtc = const Value.absent(),
    this.segmentStartedUtc = const Value.absent(),
    this.segmentStartedMonotonicMs = const Value.absent(),
    this.subject = const Value.absent(),
    this.noteId = const Value.absent(),
    this.deckId = const Value.absent(),
  });
  ActivePomodoroStatesCompanion.insert({
    this.id = const Value.absent(),
    required String clientSessionId,
    required String sessionType,
    required String status,
    required int plannedDurationSec,
    this.accumulatedElapsedSec = const Value.absent(),
    this.completedFocusCycles = const Value.absent(),
    required String sessionStartedUtc,
    this.segmentStartedUtc = const Value.absent(),
    this.segmentStartedMonotonicMs = const Value.absent(),
    this.subject = const Value.absent(),
    this.noteId = const Value.absent(),
    this.deckId = const Value.absent(),
  }) : clientSessionId = Value(clientSessionId),
       sessionType = Value(sessionType),
       status = Value(status),
       plannedDurationSec = Value(plannedDurationSec),
       sessionStartedUtc = Value(sessionStartedUtc);
  static Insertable<ActivePomodoroState> custom({
    Expression<int>? id,
    Expression<String>? clientSessionId,
    Expression<String>? sessionType,
    Expression<String>? status,
    Expression<int>? plannedDurationSec,
    Expression<int>? accumulatedElapsedSec,
    Expression<int>? completedFocusCycles,
    Expression<String>? sessionStartedUtc,
    Expression<String>? segmentStartedUtc,
    Expression<int>? segmentStartedMonotonicMs,
    Expression<String>? subject,
    Expression<String>? noteId,
    Expression<String>? deckId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientSessionId != null) 'client_session_id': clientSessionId,
      if (sessionType != null) 'session_type': sessionType,
      if (status != null) 'status': status,
      if (plannedDurationSec != null)
        'planned_duration_sec': plannedDurationSec,
      if (accumulatedElapsedSec != null)
        'accumulated_elapsed_sec': accumulatedElapsedSec,
      if (completedFocusCycles != null)
        'completed_focus_cycles': completedFocusCycles,
      if (sessionStartedUtc != null) 'session_started_utc': sessionStartedUtc,
      if (segmentStartedUtc != null) 'segment_started_utc': segmentStartedUtc,
      if (segmentStartedMonotonicMs != null)
        'segment_started_monotonic_ms': segmentStartedMonotonicMs,
      if (subject != null) 'subject': subject,
      if (noteId != null) 'note_id': noteId,
      if (deckId != null) 'deck_id': deckId,
    });
  }

  ActivePomodoroStatesCompanion copyWith({
    Value<int>? id,
    Value<String>? clientSessionId,
    Value<String>? sessionType,
    Value<String>? status,
    Value<int>? plannedDurationSec,
    Value<int>? accumulatedElapsedSec,
    Value<int>? completedFocusCycles,
    Value<String>? sessionStartedUtc,
    Value<String?>? segmentStartedUtc,
    Value<int?>? segmentStartedMonotonicMs,
    Value<String?>? subject,
    Value<String?>? noteId,
    Value<String?>? deckId,
  }) {
    return ActivePomodoroStatesCompanion(
      id: id ?? this.id,
      clientSessionId: clientSessionId ?? this.clientSessionId,
      sessionType: sessionType ?? this.sessionType,
      status: status ?? this.status,
      plannedDurationSec: plannedDurationSec ?? this.plannedDurationSec,
      accumulatedElapsedSec:
          accumulatedElapsedSec ?? this.accumulatedElapsedSec,
      completedFocusCycles: completedFocusCycles ?? this.completedFocusCycles,
      sessionStartedUtc: sessionStartedUtc ?? this.sessionStartedUtc,
      segmentStartedUtc: segmentStartedUtc ?? this.segmentStartedUtc,
      segmentStartedMonotonicMs:
          segmentStartedMonotonicMs ?? this.segmentStartedMonotonicMs,
      subject: subject ?? this.subject,
      noteId: noteId ?? this.noteId,
      deckId: deckId ?? this.deckId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientSessionId.present) {
      map['client_session_id'] = Variable<String>(clientSessionId.value);
    }
    if (sessionType.present) {
      map['session_type'] = Variable<String>(sessionType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (plannedDurationSec.present) {
      map['planned_duration_sec'] = Variable<int>(plannedDurationSec.value);
    }
    if (accumulatedElapsedSec.present) {
      map['accumulated_elapsed_sec'] = Variable<int>(
        accumulatedElapsedSec.value,
      );
    }
    if (completedFocusCycles.present) {
      map['completed_focus_cycles'] = Variable<int>(completedFocusCycles.value);
    }
    if (sessionStartedUtc.present) {
      map['session_started_utc'] = Variable<String>(sessionStartedUtc.value);
    }
    if (segmentStartedUtc.present) {
      map['segment_started_utc'] = Variable<String>(segmentStartedUtc.value);
    }
    if (segmentStartedMonotonicMs.present) {
      map['segment_started_monotonic_ms'] = Variable<int>(
        segmentStartedMonotonicMs.value,
      );
    }
    if (subject.present) {
      map['subject'] = Variable<String>(subject.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (deckId.present) {
      map['deck_id'] = Variable<String>(deckId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivePomodoroStatesCompanion(')
          ..write('id: $id, ')
          ..write('clientSessionId: $clientSessionId, ')
          ..write('sessionType: $sessionType, ')
          ..write('status: $status, ')
          ..write('plannedDurationSec: $plannedDurationSec, ')
          ..write('accumulatedElapsedSec: $accumulatedElapsedSec, ')
          ..write('completedFocusCycles: $completedFocusCycles, ')
          ..write('sessionStartedUtc: $sessionStartedUtc, ')
          ..write('segmentStartedUtc: $segmentStartedUtc, ')
          ..write('segmentStartedMonotonicMs: $segmentStartedMonotonicMs, ')
          ..write('subject: $subject, ')
          ..write('noteId: $noteId, ')
          ..write('deckId: $deckId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalProfilesTable localProfiles = $LocalProfilesTable(this);
  late final $LocalUserQuotasTable localUserQuotas = $LocalUserQuotasTable(
    this,
  );
  late final $LocalNotesTable localNotes = $LocalNotesTable(this);
  late final $LocalNoteSummariesTable localNoteSummaries =
      $LocalNoteSummariesTable(this);
  late final $LocalAiUsageLogsTable localAiUsageLogs = $LocalAiUsageLogsTable(
    this,
  );
  late final $LocalDecksTable localDecks = $LocalDecksTable(this);
  late final $LocalFlashcardsTable localFlashcards = $LocalFlashcardsTable(
    this,
  );
  late final $LocalFlashcardReviewsTable localFlashcardReviews =
      $LocalFlashcardReviewsTable(this);
  late final $LocalQuizzesTable localQuizzes = $LocalQuizzesTable(this);
  late final $LocalQuizQuestionsTable localQuizQuestions =
      $LocalQuizQuestionsTable(this);
  late final $LocalQuizAttemptsTable localQuizAttempts =
      $LocalQuizAttemptsTable(this);
  late final $LocalQuizAttemptAnswersTable localQuizAttemptAnswers =
      $LocalQuizAttemptAnswersTable(this);
  late final $LocalPomodoroSessionsTable localPomodoroSessions =
      $LocalPomodoroSessionsTable(this);
  late final $LocalHabitsTable localHabits = $LocalHabitsTable(this);
  late final $LocalHabitLogsTable localHabitLogs = $LocalHabitLogsTable(this);
  late final $LocalExpenseCategoriesTable localExpenseCategories =
      $LocalExpenseCategoriesTable(this);
  late final $LocalPaymentMethodsTable localPaymentMethods =
      $LocalPaymentMethodsTable(this);
  late final $LocalBudgetsTable localBudgets = $LocalBudgetsTable(this);
  late final $LocalRecurringRulesTable localRecurringRules =
      $LocalRecurringRulesTable(this);
  late final $LocalTransactionsTable localTransactions =
      $LocalTransactionsTable(this);
  late final $SyncOutboxTable syncOutbox = $SyncOutboxTable(this);
  late final $SyncCheckpointsTable syncCheckpoints = $SyncCheckpointsTable(
    this,
  );
  late final $ActivePomodoroStatesTable activePomodoroStates =
      $ActivePomodoroStatesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localProfiles,
    localUserQuotas,
    localNotes,
    localNoteSummaries,
    localAiUsageLogs,
    localDecks,
    localFlashcards,
    localFlashcardReviews,
    localQuizzes,
    localQuizQuestions,
    localQuizAttempts,
    localQuizAttemptAnswers,
    localPomodoroSessions,
    localHabits,
    localHabitLogs,
    localExpenseCategories,
    localPaymentMethods,
    localBudgets,
    localRecurringRules,
    localTransactions,
    syncOutbox,
    syncCheckpoints,
    activePomodoroStates,
  ];
}

typedef $$LocalProfilesTableCreateCompanionBuilder =
    LocalProfilesCompanion Function({
      required String id,
      Value<String> displayName,
      Value<String?> avatarUrl,
      Value<String> timezone,
      Value<int> weekStartDay,
      Value<String> currencyCode,
      Value<int> currencyMinorUnit,
      Value<int> pomodoroFocusSec,
      Value<int> pomodoroShortBreakSec,
      Value<int> pomodoroLongBreakSec,
      Value<int> pomodoroSessionsBeforeLongBreak,
      Value<bool> pomodoroAutoStartBreaks,
      Value<bool> pomodoroAutoStartFocus,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$LocalProfilesTableUpdateCompanionBuilder =
    LocalProfilesCompanion Function({
      Value<String> id,
      Value<String> displayName,
      Value<String?> avatarUrl,
      Value<String> timezone,
      Value<int> weekStartDay,
      Value<String> currencyCode,
      Value<int> currencyMinorUnit,
      Value<int> pomodoroFocusSec,
      Value<int> pomodoroShortBreakSec,
      Value<int> pomodoroLongBreakSec,
      Value<int> pomodoroSessionsBeforeLongBreak,
      Value<bool> pomodoroAutoStartBreaks,
      Value<bool> pomodoroAutoStartFocus,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$LocalProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableFilterComposer({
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

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekStartDay => $composableBuilder(
    column: $table.weekStartDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currencyMinorUnit => $composableBuilder(
    column: $table.currencyMinorUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pomodoroFocusSec => $composableBuilder(
    column: $table.pomodoroFocusSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pomodoroShortBreakSec => $composableBuilder(
    column: $table.pomodoroShortBreakSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pomodoroLongBreakSec => $composableBuilder(
    column: $table.pomodoroLongBreakSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pomodoroSessionsBeforeLongBreak => $composableBuilder(
    column: $table.pomodoroSessionsBeforeLongBreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pomodoroAutoStartBreaks => $composableBuilder(
    column: $table.pomodoroAutoStartBreaks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pomodoroAutoStartFocus => $composableBuilder(
    column: $table.pomodoroAutoStartFocus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekStartDay => $composableBuilder(
    column: $table.weekStartDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currencyMinorUnit => $composableBuilder(
    column: $table.currencyMinorUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pomodoroFocusSec => $composableBuilder(
    column: $table.pomodoroFocusSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pomodoroShortBreakSec => $composableBuilder(
    column: $table.pomodoroShortBreakSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pomodoroLongBreakSec => $composableBuilder(
    column: $table.pomodoroLongBreakSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pomodoroSessionsBeforeLongBreak =>
      $composableBuilder(
        column: $table.pomodoroSessionsBeforeLongBreak,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<bool> get pomodoroAutoStartBreaks => $composableBuilder(
    column: $table.pomodoroAutoStartBreaks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pomodoroAutoStartFocus => $composableBuilder(
    column: $table.pomodoroAutoStartFocus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<int> get weekStartDay => $composableBuilder(
    column: $table.weekStartDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currencyMinorUnit => $composableBuilder(
    column: $table.currencyMinorUnit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pomodoroFocusSec => $composableBuilder(
    column: $table.pomodoroFocusSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pomodoroShortBreakSec => $composableBuilder(
    column: $table.pomodoroShortBreakSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pomodoroLongBreakSec => $composableBuilder(
    column: $table.pomodoroLongBreakSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pomodoroSessionsBeforeLongBreak =>
      $composableBuilder(
        column: $table.pomodoroSessionsBeforeLongBreak,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get pomodoroAutoStartBreaks => $composableBuilder(
    column: $table.pomodoroAutoStartBreaks,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pomodoroAutoStartFocus => $composableBuilder(
    column: $table.pomodoroAutoStartFocus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalProfilesTable,
          LocalProfile,
          $$LocalProfilesTableFilterComposer,
          $$LocalProfilesTableOrderingComposer,
          $$LocalProfilesTableAnnotationComposer,
          $$LocalProfilesTableCreateCompanionBuilder,
          $$LocalProfilesTableUpdateCompanionBuilder,
          (
            LocalProfile,
            BaseReferences<_$AppDatabase, $LocalProfilesTable, LocalProfile>,
          ),
          LocalProfile,
          PrefetchHooks Function()
        > {
  $$LocalProfilesTableTableManager(_$AppDatabase db, $LocalProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<int> weekStartDay = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> currencyMinorUnit = const Value.absent(),
                Value<int> pomodoroFocusSec = const Value.absent(),
                Value<int> pomodoroShortBreakSec = const Value.absent(),
                Value<int> pomodoroLongBreakSec = const Value.absent(),
                Value<int> pomodoroSessionsBeforeLongBreak =
                    const Value.absent(),
                Value<bool> pomodoroAutoStartBreaks = const Value.absent(),
                Value<bool> pomodoroAutoStartFocus = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalProfilesCompanion(
                id: id,
                displayName: displayName,
                avatarUrl: avatarUrl,
                timezone: timezone,
                weekStartDay: weekStartDay,
                currencyCode: currencyCode,
                currencyMinorUnit: currencyMinorUnit,
                pomodoroFocusSec: pomodoroFocusSec,
                pomodoroShortBreakSec: pomodoroShortBreakSec,
                pomodoroLongBreakSec: pomodoroLongBreakSec,
                pomodoroSessionsBeforeLongBreak:
                    pomodoroSessionsBeforeLongBreak,
                pomodoroAutoStartBreaks: pomodoroAutoStartBreaks,
                pomodoroAutoStartFocus: pomodoroAutoStartFocus,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> displayName = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<int> weekStartDay = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> currencyMinorUnit = const Value.absent(),
                Value<int> pomodoroFocusSec = const Value.absent(),
                Value<int> pomodoroShortBreakSec = const Value.absent(),
                Value<int> pomodoroLongBreakSec = const Value.absent(),
                Value<int> pomodoroSessionsBeforeLongBreak =
                    const Value.absent(),
                Value<bool> pomodoroAutoStartBreaks = const Value.absent(),
                Value<bool> pomodoroAutoStartFocus = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalProfilesCompanion.insert(
                id: id,
                displayName: displayName,
                avatarUrl: avatarUrl,
                timezone: timezone,
                weekStartDay: weekStartDay,
                currencyCode: currencyCode,
                currencyMinorUnit: currencyMinorUnit,
                pomodoroFocusSec: pomodoroFocusSec,
                pomodoroShortBreakSec: pomodoroShortBreakSec,
                pomodoroLongBreakSec: pomodoroLongBreakSec,
                pomodoroSessionsBeforeLongBreak:
                    pomodoroSessionsBeforeLongBreak,
                pomodoroAutoStartBreaks: pomodoroAutoStartBreaks,
                pomodoroAutoStartFocus: pomodoroAutoStartFocus,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalProfilesTable, LocalProfile>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalProfilesTable,
                    LocalProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalProfilesTable,
      LocalProfile,
      $$LocalProfilesTableFilterComposer,
      $$LocalProfilesTableOrderingComposer,
      $$LocalProfilesTableAnnotationComposer,
      $$LocalProfilesTableCreateCompanionBuilder,
      $$LocalProfilesTableUpdateCompanionBuilder,
      (
        LocalProfile,
        BaseReferences<_$AppDatabase, $LocalProfilesTable, LocalProfile>,
      ),
      LocalProfile,
      PrefetchHooks Function()
    >;
typedef $$LocalUserQuotasTableCreateCompanionBuilder =
    LocalUserQuotasCompanion Function({
      required String userId,
      Value<int> aiDailyRequestLimit,
      Value<int> aiDailyTokenLimit,
      Value<int> storageBytesLimit,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$LocalUserQuotasTableUpdateCompanionBuilder =
    LocalUserQuotasCompanion Function({
      Value<String> userId,
      Value<int> aiDailyRequestLimit,
      Value<int> aiDailyTokenLimit,
      Value<int> storageBytesLimit,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$LocalUserQuotasTableFilterComposer
    extends Composer<_$AppDatabase, $LocalUserQuotasTable> {
  $$LocalUserQuotasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aiDailyRequestLimit => $composableBuilder(
    column: $table.aiDailyRequestLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aiDailyTokenLimit => $composableBuilder(
    column: $table.aiDailyTokenLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get storageBytesLimit => $composableBuilder(
    column: $table.storageBytesLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalUserQuotasTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalUserQuotasTable> {
  $$LocalUserQuotasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aiDailyRequestLimit => $composableBuilder(
    column: $table.aiDailyRequestLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aiDailyTokenLimit => $composableBuilder(
    column: $table.aiDailyTokenLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get storageBytesLimit => $composableBuilder(
    column: $table.storageBytesLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalUserQuotasTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalUserQuotasTable> {
  $$LocalUserQuotasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get aiDailyRequestLimit => $composableBuilder(
    column: $table.aiDailyRequestLimit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get aiDailyTokenLimit => $composableBuilder(
    column: $table.aiDailyTokenLimit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get storageBytesLimit => $composableBuilder(
    column: $table.storageBytesLimit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalUserQuotasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalUserQuotasTable,
          LocalUserQuota,
          $$LocalUserQuotasTableFilterComposer,
          $$LocalUserQuotasTableOrderingComposer,
          $$LocalUserQuotasTableAnnotationComposer,
          $$LocalUserQuotasTableCreateCompanionBuilder,
          $$LocalUserQuotasTableUpdateCompanionBuilder,
          (
            LocalUserQuota,
            BaseReferences<
              _$AppDatabase,
              $LocalUserQuotasTable,
              LocalUserQuota
            >,
          ),
          LocalUserQuota,
          PrefetchHooks Function()
        > {
  $$LocalUserQuotasTableTableManager(
    _$AppDatabase db,
    $LocalUserQuotasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalUserQuotasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalUserQuotasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalUserQuotasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<int> aiDailyRequestLimit = const Value.absent(),
                Value<int> aiDailyTokenLimit = const Value.absent(),
                Value<int> storageBytesLimit = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalUserQuotasCompanion(
                userId: userId,
                aiDailyRequestLimit: aiDailyRequestLimit,
                aiDailyTokenLimit: aiDailyTokenLimit,
                storageBytesLimit: storageBytesLimit,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                Value<int> aiDailyRequestLimit = const Value.absent(),
                Value<int> aiDailyTokenLimit = const Value.absent(),
                Value<int> storageBytesLimit = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalUserQuotasCompanion.insert(
                userId: userId,
                aiDailyRequestLimit: aiDailyRequestLimit,
                aiDailyTokenLimit: aiDailyTokenLimit,
                storageBytesLimit: storageBytesLimit,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalUserQuotasTable, LocalUserQuota>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalUserQuotasTable,
                    LocalUserQuota
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalUserQuotasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalUserQuotasTable,
      LocalUserQuota,
      $$LocalUserQuotasTableFilterComposer,
      $$LocalUserQuotasTableOrderingComposer,
      $$LocalUserQuotasTableAnnotationComposer,
      $$LocalUserQuotasTableCreateCompanionBuilder,
      $$LocalUserQuotasTableUpdateCompanionBuilder,
      (
        LocalUserQuota,
        BaseReferences<_$AppDatabase, $LocalUserQuotasTable, LocalUserQuota>,
      ),
      LocalUserQuota,
      PrefetchHooks Function()
    >;
typedef $$LocalNotesTableCreateCompanionBuilder = LocalNotesCompanion Function({
  required String id,
  required String userId,
  required String title,
  Value<String?> subject,
  required String sourceType,
  Value<String?> rawContent,
  Value<String?> storagePath,
  Value<String?> localFilePath,
  Value<String> uploadStatus,
  Value<String?> mimeType,
  Value<int?> fileSizeBytes,
  Value<String> extractionStatus,
  Value<String?> extractionError,
  Value<String> languageCode,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$LocalNotesTableUpdateCompanionBuilder = LocalNotesCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> title,
  Value<String?> subject,
  Value<String> sourceType,
  Value<String?> rawContent,
  Value<String?> storagePath,
  Value<String?> localFilePath,
  Value<String> uploadStatus,
  Value<String?> mimeType,
  Value<int?> fileSizeBytes,
  Value<String> extractionStatus,
  Value<String?> extractionError,
  Value<String> languageCode,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

class $$LocalNotesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalNotesTable> {
  $$LocalNotesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawContent => $composableBuilder(
    column: $table.rawContent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extractionStatus => $composableBuilder(
    column: $table.extractionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extractionError => $composableBuilder(
    column: $table.extractionError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalNotesTable> {
  $$LocalNotesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawContent => $composableBuilder(
    column: $table.rawContent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extractionStatus => $composableBuilder(
    column: $table.extractionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extractionError => $composableBuilder(
    column: $table.extractionError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalNotesTable> {
  $$LocalNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get subject =>
      $composableBuilder(column: $table.subject, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rawContent => $composableBuilder(
    column: $table.rawContent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storagePath => $composableBuilder(
    column: $table.storagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get extractionStatus => $composableBuilder(
    column: $table.extractionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get extractionError => $composableBuilder(
    column: $table.extractionError,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalNotesTable,
          LocalNote,
          $$LocalNotesTableFilterComposer,
          $$LocalNotesTableOrderingComposer,
          $$LocalNotesTableAnnotationComposer,
          $$LocalNotesTableCreateCompanionBuilder,
          $$LocalNotesTableUpdateCompanionBuilder,
          (
            LocalNote,
            BaseReferences<_$AppDatabase, $LocalNotesTable, LocalNote>,
          ),
          LocalNote,
          PrefetchHooks Function()
        > {
  $$LocalNotesTableTableManager(_$AppDatabase db, $LocalNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> subject = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String?> rawContent = const Value.absent(),
                Value<String?> storagePath = const Value.absent(),
                Value<String?> localFilePath = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> fileSizeBytes = const Value.absent(),
                Value<String> extractionStatus = const Value.absent(),
                Value<String?> extractionError = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalNotesCompanion(
                id: id,
                userId: userId,
                title: title,
                subject: subject,
                sourceType: sourceType,
                rawContent: rawContent,
                storagePath: storagePath,
                localFilePath: localFilePath,
                uploadStatus: uploadStatus,
                mimeType: mimeType,
                fileSizeBytes: fileSizeBytes,
                extractionStatus: extractionStatus,
                extractionError: extractionError,
                languageCode: languageCode,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String title,
                Value<String?> subject = const Value.absent(),
                required String sourceType,
                Value<String?> rawContent = const Value.absent(),
                Value<String?> storagePath = const Value.absent(),
                Value<String?> localFilePath = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> fileSizeBytes = const Value.absent(),
                Value<String> extractionStatus = const Value.absent(),
                Value<String?> extractionError = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalNotesCompanion.insert(
                id: id,
                userId: userId,
                title: title,
                subject: subject,
                sourceType: sourceType,
                rawContent: rawContent,
                storagePath: storagePath,
                localFilePath: localFilePath,
                uploadStatus: uploadStatus,
                mimeType: mimeType,
                fileSizeBytes: fileSizeBytes,
                extractionStatus: extractionStatus,
                extractionError: extractionError,
                languageCode: languageCode,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalNotesTable, LocalNote>(table),
                  BaseReferences<_$AppDatabase, $LocalNotesTable, LocalNote>(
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

typedef $$LocalNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalNotesTable,
      LocalNote,
      $$LocalNotesTableFilterComposer,
      $$LocalNotesTableOrderingComposer,
      $$LocalNotesTableAnnotationComposer,
      $$LocalNotesTableCreateCompanionBuilder,
      $$LocalNotesTableUpdateCompanionBuilder,
      (LocalNote, BaseReferences<_$AppDatabase, $LocalNotesTable, LocalNote>),
      LocalNote,
      PrefetchHooks Function()
    >;
typedef $$LocalNoteSummariesTableCreateCompanionBuilder =
    LocalNoteSummariesCompanion Function({
      required String id,
      required String userId,
      required String noteId,
      required String title,
      required String lengthPreset,
      Value<String> outputLanguage,
      required String summaryMarkdown,
      Value<String> keyConceptsJson,
      Value<String> takeawaysJson,
      Value<bool> isEdited,
      Value<String?> modelUsed,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalNoteSummariesTableUpdateCompanionBuilder =
    LocalNoteSummariesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> noteId,
      Value<String> title,
      Value<String> lengthPreset,
      Value<String> outputLanguage,
      Value<String> summaryMarkdown,
      Value<String> keyConceptsJson,
      Value<String> takeawaysJson,
      Value<bool> isEdited,
      Value<String?> modelUsed,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalNoteSummariesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalNoteSummariesTable> {
  $$LocalNoteSummariesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lengthPreset => $composableBuilder(
    column: $table.lengthPreset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outputLanguage => $composableBuilder(
    column: $table.outputLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryMarkdown => $composableBuilder(
    column: $table.summaryMarkdown,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyConceptsJson => $composableBuilder(
    column: $table.keyConceptsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get takeawaysJson => $composableBuilder(
    column: $table.takeawaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEdited => $composableBuilder(
    column: $table.isEdited,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelUsed => $composableBuilder(
    column: $table.modelUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalNoteSummariesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalNoteSummariesTable> {
  $$LocalNoteSummariesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lengthPreset => $composableBuilder(
    column: $table.lengthPreset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outputLanguage => $composableBuilder(
    column: $table.outputLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryMarkdown => $composableBuilder(
    column: $table.summaryMarkdown,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyConceptsJson => $composableBuilder(
    column: $table.keyConceptsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get takeawaysJson => $composableBuilder(
    column: $table.takeawaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEdited => $composableBuilder(
    column: $table.isEdited,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelUsed => $composableBuilder(
    column: $table.modelUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalNoteSummariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalNoteSummariesTable> {
  $$LocalNoteSummariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get lengthPreset => $composableBuilder(
    column: $table.lengthPreset,
    builder: (column) => column,
  );

  GeneratedColumn<String> get outputLanguage => $composableBuilder(
    column: $table.outputLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summaryMarkdown => $composableBuilder(
    column: $table.summaryMarkdown,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keyConceptsJson => $composableBuilder(
    column: $table.keyConceptsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get takeawaysJson => $composableBuilder(
    column: $table.takeawaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEdited =>
      $composableBuilder(column: $table.isEdited, builder: (column) => column);

  GeneratedColumn<String> get modelUsed =>
      $composableBuilder(column: $table.modelUsed, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalNoteSummariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalNoteSummariesTable,
          LocalNoteSummary,
          $$LocalNoteSummariesTableFilterComposer,
          $$LocalNoteSummariesTableOrderingComposer,
          $$LocalNoteSummariesTableAnnotationComposer,
          $$LocalNoteSummariesTableCreateCompanionBuilder,
          $$LocalNoteSummariesTableUpdateCompanionBuilder,
          (
            LocalNoteSummary,
            BaseReferences<
              _$AppDatabase,
              $LocalNoteSummariesTable,
              LocalNoteSummary
            >,
          ),
          LocalNoteSummary,
          PrefetchHooks Function()
        > {
  $$LocalNoteSummariesTableTableManager(
    _$AppDatabase db,
    $LocalNoteSummariesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalNoteSummariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalNoteSummariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalNoteSummariesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> noteId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> lengthPreset = const Value.absent(),
                Value<String> outputLanguage = const Value.absent(),
                Value<String> summaryMarkdown = const Value.absent(),
                Value<String> keyConceptsJson = const Value.absent(),
                Value<String> takeawaysJson = const Value.absent(),
                Value<bool> isEdited = const Value.absent(),
                Value<String?> modelUsed = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalNoteSummariesCompanion(
                id: id,
                userId: userId,
                noteId: noteId,
                title: title,
                lengthPreset: lengthPreset,
                outputLanguage: outputLanguage,
                summaryMarkdown: summaryMarkdown,
                keyConceptsJson: keyConceptsJson,
                takeawaysJson: takeawaysJson,
                isEdited: isEdited,
                modelUsed: modelUsed,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String noteId,
                required String title,
                required String lengthPreset,
                Value<String> outputLanguage = const Value.absent(),
                required String summaryMarkdown,
                Value<String> keyConceptsJson = const Value.absent(),
                Value<String> takeawaysJson = const Value.absent(),
                Value<bool> isEdited = const Value.absent(),
                Value<String?> modelUsed = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalNoteSummariesCompanion.insert(
                id: id,
                userId: userId,
                noteId: noteId,
                title: title,
                lengthPreset: lengthPreset,
                outputLanguage: outputLanguage,
                summaryMarkdown: summaryMarkdown,
                keyConceptsJson: keyConceptsJson,
                takeawaysJson: takeawaysJson,
                isEdited: isEdited,
                modelUsed: modelUsed,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalNoteSummariesTable, LocalNoteSummary>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalNoteSummariesTable,
                    LocalNoteSummary
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalNoteSummariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalNoteSummariesTable,
      LocalNoteSummary,
      $$LocalNoteSummariesTableFilterComposer,
      $$LocalNoteSummariesTableOrderingComposer,
      $$LocalNoteSummariesTableAnnotationComposer,
      $$LocalNoteSummariesTableCreateCompanionBuilder,
      $$LocalNoteSummariesTableUpdateCompanionBuilder,
      (
        LocalNoteSummary,
        BaseReferences<
          _$AppDatabase,
          $LocalNoteSummariesTable,
          LocalNoteSummary
        >,
      ),
      LocalNoteSummary,
      PrefetchHooks Function()
    >;
typedef $$LocalAiUsageLogsTableCreateCompanionBuilder =
    LocalAiUsageLogsCompanion Function({
      required String id,
      required String userId,
      Value<String?> noteId,
      required String requestId,
      required String operation,
      required String provider,
      required String model,
      required String status,
      Value<int> promptTokens,
      Value<int> completionTokens,
      Value<String> estimatedCostUsd,
      Value<int?> latencyMs,
      Value<String?> errorCode,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$LocalAiUsageLogsTableUpdateCompanionBuilder =
    LocalAiUsageLogsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String?> noteId,
      Value<String> requestId,
      Value<String> operation,
      Value<String> provider,
      Value<String> model,
      Value<String> status,
      Value<int> promptTokens,
      Value<int> completionTokens,
      Value<String> estimatedCostUsd,
      Value<int?> latencyMs,
      Value<String?> errorCode,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$LocalAiUsageLogsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalAiUsageLogsTable> {
  $$LocalAiUsageLogsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get promptTokens => $composableBuilder(
    column: $table.promptTokens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completionTokens => $composableBuilder(
    column: $table.completionTokens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estimatedCostUsd => $composableBuilder(
    column: $table.estimatedCostUsd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latencyMs => $composableBuilder(
    column: $table.latencyMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorCode => $composableBuilder(
    column: $table.errorCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalAiUsageLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalAiUsageLogsTable> {
  $$LocalAiUsageLogsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get promptTokens => $composableBuilder(
    column: $table.promptTokens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completionTokens => $composableBuilder(
    column: $table.completionTokens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimatedCostUsd => $composableBuilder(
    column: $table.estimatedCostUsd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latencyMs => $composableBuilder(
    column: $table.latencyMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorCode => $composableBuilder(
    column: $table.errorCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalAiUsageLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalAiUsageLogsTable> {
  $$LocalAiUsageLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<String> get requestId =>
      $composableBuilder(column: $table.requestId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get promptTokens => $composableBuilder(
    column: $table.promptTokens,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completionTokens => $composableBuilder(
    column: $table.completionTokens,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estimatedCostUsd => $composableBuilder(
    column: $table.estimatedCostUsd,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latencyMs =>
      $composableBuilder(column: $table.latencyMs, builder: (column) => column);

  GeneratedColumn<String> get errorCode =>
      $composableBuilder(column: $table.errorCode, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalAiUsageLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalAiUsageLogsTable,
          LocalAiUsageLog,
          $$LocalAiUsageLogsTableFilterComposer,
          $$LocalAiUsageLogsTableOrderingComposer,
          $$LocalAiUsageLogsTableAnnotationComposer,
          $$LocalAiUsageLogsTableCreateCompanionBuilder,
          $$LocalAiUsageLogsTableUpdateCompanionBuilder,
          (
            LocalAiUsageLog,
            BaseReferences<
              _$AppDatabase,
              $LocalAiUsageLogsTable,
              LocalAiUsageLog
            >,
          ),
          LocalAiUsageLog,
          PrefetchHooks Function()
        > {
  $$LocalAiUsageLogsTableTableManager(
    _$AppDatabase db,
    $LocalAiUsageLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalAiUsageLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalAiUsageLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalAiUsageLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> noteId = const Value.absent(),
                Value<String> requestId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> provider = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> promptTokens = const Value.absent(),
                Value<int> completionTokens = const Value.absent(),
                Value<String> estimatedCostUsd = const Value.absent(),
                Value<int?> latencyMs = const Value.absent(),
                Value<String?> errorCode = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalAiUsageLogsCompanion(
                id: id,
                userId: userId,
                noteId: noteId,
                requestId: requestId,
                operation: operation,
                provider: provider,
                model: model,
                status: status,
                promptTokens: promptTokens,
                completionTokens: completionTokens,
                estimatedCostUsd: estimatedCostUsd,
                latencyMs: latencyMs,
                errorCode: errorCode,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> noteId = const Value.absent(),
                required String requestId,
                required String operation,
                required String provider,
                required String model,
                required String status,
                Value<int> promptTokens = const Value.absent(),
                Value<int> completionTokens = const Value.absent(),
                Value<String> estimatedCostUsd = const Value.absent(),
                Value<int?> latencyMs = const Value.absent(),
                Value<String?> errorCode = const Value.absent(),
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalAiUsageLogsCompanion.insert(
                id: id,
                userId: userId,
                noteId: noteId,
                requestId: requestId,
                operation: operation,
                provider: provider,
                model: model,
                status: status,
                promptTokens: promptTokens,
                completionTokens: completionTokens,
                estimatedCostUsd: estimatedCostUsd,
                latencyMs: latencyMs,
                errorCode: errorCode,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalAiUsageLogsTable, LocalAiUsageLog>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalAiUsageLogsTable,
                    LocalAiUsageLog
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalAiUsageLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalAiUsageLogsTable,
      LocalAiUsageLog,
      $$LocalAiUsageLogsTableFilterComposer,
      $$LocalAiUsageLogsTableOrderingComposer,
      $$LocalAiUsageLogsTableAnnotationComposer,
      $$LocalAiUsageLogsTableCreateCompanionBuilder,
      $$LocalAiUsageLogsTableUpdateCompanionBuilder,
      (
        LocalAiUsageLog,
        BaseReferences<_$AppDatabase, $LocalAiUsageLogsTable, LocalAiUsageLog>,
      ),
      LocalAiUsageLog,
      PrefetchHooks Function()
    >;
typedef $$LocalDecksTableCreateCompanionBuilder = LocalDecksCompanion Function({
  required String id,
  required String userId,
  Value<String?> noteId,
  required String title,
  Value<String?> description,
  Value<String?> subject,
  Value<String> colorHex,
  Value<int> version,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$LocalDecksTableUpdateCompanionBuilder = LocalDecksCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String?> noteId,
  Value<String> title,
  Value<String?> description,
  Value<String?> subject,
  Value<String> colorHex,
  Value<int> version,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

class $$LocalDecksTableFilterComposer
    extends Composer<_$AppDatabase, $LocalDecksTable> {
  $$LocalDecksTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalDecksTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalDecksTable> {
  $$LocalDecksTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalDecksTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalDecksTable> {
  $$LocalDecksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subject =>
      $composableBuilder(column: $table.subject, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalDecksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalDecksTable,
          LocalDeck,
          $$LocalDecksTableFilterComposer,
          $$LocalDecksTableOrderingComposer,
          $$LocalDecksTableAnnotationComposer,
          $$LocalDecksTableCreateCompanionBuilder,
          $$LocalDecksTableUpdateCompanionBuilder,
          (
            LocalDeck,
            BaseReferences<_$AppDatabase, $LocalDecksTable, LocalDeck>,
          ),
          LocalDeck,
          PrefetchHooks Function()
        > {
  $$LocalDecksTableTableManager(_$AppDatabase db, $LocalDecksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalDecksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalDecksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalDecksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> noteId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> subject = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalDecksCompanion(
                id: id,
                userId: userId,
                noteId: noteId,
                title: title,
                description: description,
                subject: subject,
                colorHex: colorHex,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> noteId = const Value.absent(),
                required String title,
                Value<String?> description = const Value.absent(),
                Value<String?> subject = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalDecksCompanion.insert(
                id: id,
                userId: userId,
                noteId: noteId,
                title: title,
                description: description,
                subject: subject,
                colorHex: colorHex,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalDecksTable, LocalDeck>(table),
                  BaseReferences<_$AppDatabase, $LocalDecksTable, LocalDeck>(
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

typedef $$LocalDecksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalDecksTable,
      LocalDeck,
      $$LocalDecksTableFilterComposer,
      $$LocalDecksTableOrderingComposer,
      $$LocalDecksTableAnnotationComposer,
      $$LocalDecksTableCreateCompanionBuilder,
      $$LocalDecksTableUpdateCompanionBuilder,
      (LocalDeck, BaseReferences<_$AppDatabase, $LocalDecksTable, LocalDeck>),
      LocalDeck,
      PrefetchHooks Function()
    >;
typedef $$LocalFlashcardsTableCreateCompanionBuilder =
    LocalFlashcardsCompanion Function({
      required String id,
      required String userId,
      required String deckId,
      required String frontText,
      required String backText,
      Value<String?> hint,
      Value<int> position,
      Value<String> source,
      Value<int> repetitions,
      Value<int> lapses,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<String> learningState,
      required String dueAt,
      Value<String?> lastReviewedAt,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalFlashcardsTableUpdateCompanionBuilder =
    LocalFlashcardsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> deckId,
      Value<String> frontText,
      Value<String> backText,
      Value<String?> hint,
      Value<int> position,
      Value<String> source,
      Value<int> repetitions,
      Value<int> lapses,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<String> learningState,
      Value<String> dueAt,
      Value<String?> lastReviewedAt,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalFlashcardsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalFlashcardsTable> {
  $$LocalFlashcardsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frontText => $composableBuilder(
    column: $table.frontText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backText => $composableBuilder(
    column: $table.backText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hint => $composableBuilder(
    column: $table.hint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lapses => $composableBuilder(
    column: $table.lapses,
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

  ColumnFilters<String> get learningState => $composableBuilder(
    column: $table.learningState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalFlashcardsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalFlashcardsTable> {
  $$LocalFlashcardsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frontText => $composableBuilder(
    column: $table.frontText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backText => $composableBuilder(
    column: $table.backText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hint => $composableBuilder(
    column: $table.hint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lapses => $composableBuilder(
    column: $table.lapses,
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

  ColumnOrderings<String> get learningState => $composableBuilder(
    column: $table.learningState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalFlashcardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalFlashcardsTable> {
  $$LocalFlashcardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get deckId =>
      $composableBuilder(column: $table.deckId, builder: (column) => column);

  GeneratedColumn<String> get frontText =>
      $composableBuilder(column: $table.frontText, builder: (column) => column);

  GeneratedColumn<String> get backText =>
      $composableBuilder(column: $table.backText, builder: (column) => column);

  GeneratedColumn<String> get hint =>
      $composableBuilder(column: $table.hint, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lapses =>
      $composableBuilder(column: $table.lapses, builder: (column) => column);

  GeneratedColumn<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get learningState => $composableBuilder(
    column: $table.learningState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<String> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalFlashcardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalFlashcardsTable,
          LocalFlashcard,
          $$LocalFlashcardsTableFilterComposer,
          $$LocalFlashcardsTableOrderingComposer,
          $$LocalFlashcardsTableAnnotationComposer,
          $$LocalFlashcardsTableCreateCompanionBuilder,
          $$LocalFlashcardsTableUpdateCompanionBuilder,
          (
            LocalFlashcard,
            BaseReferences<
              _$AppDatabase,
              $LocalFlashcardsTable,
              LocalFlashcard
            >,
          ),
          LocalFlashcard,
          PrefetchHooks Function()
        > {
  $$LocalFlashcardsTableTableManager(
    _$AppDatabase db,
    $LocalFlashcardsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalFlashcardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalFlashcardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalFlashcardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> deckId = const Value.absent(),
                Value<String> frontText = const Value.absent(),
                Value<String> backText = const Value.absent(),
                Value<String?> hint = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<int> lapses = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<String> learningState = const Value.absent(),
                Value<String> dueAt = const Value.absent(),
                Value<String?> lastReviewedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalFlashcardsCompanion(
                id: id,
                userId: userId,
                deckId: deckId,
                frontText: frontText,
                backText: backText,
                hint: hint,
                position: position,
                source: source,
                repetitions: repetitions,
                lapses: lapses,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                learningState: learningState,
                dueAt: dueAt,
                lastReviewedAt: lastReviewedAt,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String deckId,
                required String frontText,
                required String backText,
                Value<String?> hint = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<int> lapses = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<String> learningState = const Value.absent(),
                required String dueAt,
                Value<String?> lastReviewedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalFlashcardsCompanion.insert(
                id: id,
                userId: userId,
                deckId: deckId,
                frontText: frontText,
                backText: backText,
                hint: hint,
                position: position,
                source: source,
                repetitions: repetitions,
                lapses: lapses,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                learningState: learningState,
                dueAt: dueAt,
                lastReviewedAt: lastReviewedAt,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalFlashcardsTable, LocalFlashcard>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalFlashcardsTable,
                    LocalFlashcard
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalFlashcardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalFlashcardsTable,
      LocalFlashcard,
      $$LocalFlashcardsTableFilterComposer,
      $$LocalFlashcardsTableOrderingComposer,
      $$LocalFlashcardsTableAnnotationComposer,
      $$LocalFlashcardsTableCreateCompanionBuilder,
      $$LocalFlashcardsTableUpdateCompanionBuilder,
      (
        LocalFlashcard,
        BaseReferences<_$AppDatabase, $LocalFlashcardsTable, LocalFlashcard>,
      ),
      LocalFlashcard,
      PrefetchHooks Function()
    >;
typedef $$LocalFlashcardReviewsTableCreateCompanionBuilder =
    LocalFlashcardReviewsCompanion Function({
      required String id,
      required String userId,
      required String flashcardId,
      required String deckId,
      required String rating,
      required int previousIntervalDays,
      required int newIntervalDays,
      required double newEaseFactor,
      Value<int?> responseTimeMs,
      required String reviewedAt,
      Value<int> rowid,
    });
typedef $$LocalFlashcardReviewsTableUpdateCompanionBuilder =
    LocalFlashcardReviewsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> flashcardId,
      Value<String> deckId,
      Value<String> rating,
      Value<int> previousIntervalDays,
      Value<int> newIntervalDays,
      Value<double> newEaseFactor,
      Value<int?> responseTimeMs,
      Value<String> reviewedAt,
      Value<int> rowid,
    });

class $$LocalFlashcardReviewsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalFlashcardReviewsTable> {
  $$LocalFlashcardReviewsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flashcardId => $composableBuilder(
    column: $table.flashcardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get previousIntervalDays => $composableBuilder(
    column: $table.previousIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get newIntervalDays => $composableBuilder(
    column: $table.newIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get newEaseFactor => $composableBuilder(
    column: $table.newEaseFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get responseTimeMs => $composableBuilder(
    column: $table.responseTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalFlashcardReviewsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalFlashcardReviewsTable> {
  $$LocalFlashcardReviewsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flashcardId => $composableBuilder(
    column: $table.flashcardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get previousIntervalDays => $composableBuilder(
    column: $table.previousIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get newIntervalDays => $composableBuilder(
    column: $table.newIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get newEaseFactor => $composableBuilder(
    column: $table.newEaseFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get responseTimeMs => $composableBuilder(
    column: $table.responseTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalFlashcardReviewsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalFlashcardReviewsTable> {
  $$LocalFlashcardReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get flashcardId => $composableBuilder(
    column: $table.flashcardId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deckId =>
      $composableBuilder(column: $table.deckId, builder: (column) => column);

  GeneratedColumn<String> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<int> get previousIntervalDays => $composableBuilder(
    column: $table.previousIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get newIntervalDays => $composableBuilder(
    column: $table.newIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<double> get newEaseFactor => $composableBuilder(
    column: $table.newEaseFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get responseTimeMs => $composableBuilder(
    column: $table.responseTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );
}

class $$LocalFlashcardReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalFlashcardReviewsTable,
          LocalFlashcardReview,
          $$LocalFlashcardReviewsTableFilterComposer,
          $$LocalFlashcardReviewsTableOrderingComposer,
          $$LocalFlashcardReviewsTableAnnotationComposer,
          $$LocalFlashcardReviewsTableCreateCompanionBuilder,
          $$LocalFlashcardReviewsTableUpdateCompanionBuilder,
          (
            LocalFlashcardReview,
            BaseReferences<
              _$AppDatabase,
              $LocalFlashcardReviewsTable,
              LocalFlashcardReview
            >,
          ),
          LocalFlashcardReview,
          PrefetchHooks Function()
        > {
  $$LocalFlashcardReviewsTableTableManager(
    _$AppDatabase db,
    $LocalFlashcardReviewsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalFlashcardReviewsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalFlashcardReviewsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalFlashcardReviewsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> flashcardId = const Value.absent(),
                Value<String> deckId = const Value.absent(),
                Value<String> rating = const Value.absent(),
                Value<int> previousIntervalDays = const Value.absent(),
                Value<int> newIntervalDays = const Value.absent(),
                Value<double> newEaseFactor = const Value.absent(),
                Value<int?> responseTimeMs = const Value.absent(),
                Value<String> reviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalFlashcardReviewsCompanion(
                id: id,
                userId: userId,
                flashcardId: flashcardId,
                deckId: deckId,
                rating: rating,
                previousIntervalDays: previousIntervalDays,
                newIntervalDays: newIntervalDays,
                newEaseFactor: newEaseFactor,
                responseTimeMs: responseTimeMs,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String flashcardId,
                required String deckId,
                required String rating,
                required int previousIntervalDays,
                required int newIntervalDays,
                required double newEaseFactor,
                Value<int?> responseTimeMs = const Value.absent(),
                required String reviewedAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalFlashcardReviewsCompanion.insert(
                id: id,
                userId: userId,
                flashcardId: flashcardId,
                deckId: deckId,
                rating: rating,
                previousIntervalDays: previousIntervalDays,
                newIntervalDays: newIntervalDays,
                newEaseFactor: newEaseFactor,
                responseTimeMs: responseTimeMs,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LocalFlashcardReviewsTable,
                    LocalFlashcardReview
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalFlashcardReviewsTable,
                    LocalFlashcardReview
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalFlashcardReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalFlashcardReviewsTable,
      LocalFlashcardReview,
      $$LocalFlashcardReviewsTableFilterComposer,
      $$LocalFlashcardReviewsTableOrderingComposer,
      $$LocalFlashcardReviewsTableAnnotationComposer,
      $$LocalFlashcardReviewsTableCreateCompanionBuilder,
      $$LocalFlashcardReviewsTableUpdateCompanionBuilder,
      (
        LocalFlashcardReview,
        BaseReferences<
          _$AppDatabase,
          $LocalFlashcardReviewsTable,
          LocalFlashcardReview
        >,
      ),
      LocalFlashcardReview,
      PrefetchHooks Function()
    >;
typedef $$LocalQuizzesTableCreateCompanionBuilder =
    LocalQuizzesCompanion Function({
      required String id,
      required String userId,
      Value<String?> noteId,
      Value<String?> deckId,
      required String title,
      Value<String> source,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalQuizzesTableUpdateCompanionBuilder =
    LocalQuizzesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String?> noteId,
      Value<String?> deckId,
      Value<String> title,
      Value<String> source,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalQuizzesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalQuizzesTable> {
  $$LocalQuizzesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalQuizzesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalQuizzesTable> {
  $$LocalQuizzesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalQuizzesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalQuizzesTable> {
  $$LocalQuizzesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<String> get deckId =>
      $composableBuilder(column: $table.deckId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalQuizzesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalQuizzesTable,
          LocalQuizze,
          $$LocalQuizzesTableFilterComposer,
          $$LocalQuizzesTableOrderingComposer,
          $$LocalQuizzesTableAnnotationComposer,
          $$LocalQuizzesTableCreateCompanionBuilder,
          $$LocalQuizzesTableUpdateCompanionBuilder,
          (
            LocalQuizze,
            BaseReferences<_$AppDatabase, $LocalQuizzesTable, LocalQuizze>,
          ),
          LocalQuizze,
          PrefetchHooks Function()
        > {
  $$LocalQuizzesTableTableManager(_$AppDatabase db, $LocalQuizzesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalQuizzesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalQuizzesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalQuizzesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> noteId = const Value.absent(),
                Value<String?> deckId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalQuizzesCompanion(
                id: id,
                userId: userId,
                noteId: noteId,
                deckId: deckId,
                title: title,
                source: source,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> noteId = const Value.absent(),
                Value<String?> deckId = const Value.absent(),
                required String title,
                Value<String> source = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalQuizzesCompanion.insert(
                id: id,
                userId: userId,
                noteId: noteId,
                deckId: deckId,
                title: title,
                source: source,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalQuizzesTable, LocalQuizze>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalQuizzesTable,
                    LocalQuizze
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalQuizzesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalQuizzesTable,
      LocalQuizze,
      $$LocalQuizzesTableFilterComposer,
      $$LocalQuizzesTableOrderingComposer,
      $$LocalQuizzesTableAnnotationComposer,
      $$LocalQuizzesTableCreateCompanionBuilder,
      $$LocalQuizzesTableUpdateCompanionBuilder,
      (
        LocalQuizze,
        BaseReferences<_$AppDatabase, $LocalQuizzesTable, LocalQuizze>,
      ),
      LocalQuizze,
      PrefetchHooks Function()
    >;
typedef $$LocalQuizQuestionsTableCreateCompanionBuilder =
    LocalQuizQuestionsCompanion Function({
      required String id,
      required String userId,
      required String quizId,
      required String questionType,
      required String prompt,
      Value<String?> optionsJson,
      Value<int?> correctOptionIndex,
      Value<String?> acceptedAnswersJson,
      Value<String?> explanation,
      Value<int> position,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalQuizQuestionsTableUpdateCompanionBuilder =
    LocalQuizQuestionsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> quizId,
      Value<String> questionType,
      Value<String> prompt,
      Value<String?> optionsJson,
      Value<int?> correctOptionIndex,
      Value<String?> acceptedAnswersJson,
      Value<String?> explanation,
      Value<int> position,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalQuizQuestionsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalQuizQuestionsTable> {
  $$LocalQuizQuestionsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quizId => $composableBuilder(
    column: $table.quizId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questionType => $composableBuilder(
    column: $table.questionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctOptionIndex => $composableBuilder(
    column: $table.correctOptionIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acceptedAnswersJson => $composableBuilder(
    column: $table.acceptedAnswersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalQuizQuestionsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalQuizQuestionsTable> {
  $$LocalQuizQuestionsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quizId => $composableBuilder(
    column: $table.quizId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questionType => $composableBuilder(
    column: $table.questionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctOptionIndex => $composableBuilder(
    column: $table.correctOptionIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acceptedAnswersJson => $composableBuilder(
    column: $table.acceptedAnswersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalQuizQuestionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalQuizQuestionsTable> {
  $$LocalQuizQuestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get quizId =>
      $composableBuilder(column: $table.quizId, builder: (column) => column);

  GeneratedColumn<String> get questionType => $composableBuilder(
    column: $table.questionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctOptionIndex => $composableBuilder(
    column: $table.correctOptionIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get acceptedAnswersJson => $composableBuilder(
    column: $table.acceptedAnswersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalQuizQuestionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalQuizQuestionsTable,
          LocalQuizQuestion,
          $$LocalQuizQuestionsTableFilterComposer,
          $$LocalQuizQuestionsTableOrderingComposer,
          $$LocalQuizQuestionsTableAnnotationComposer,
          $$LocalQuizQuestionsTableCreateCompanionBuilder,
          $$LocalQuizQuestionsTableUpdateCompanionBuilder,
          (
            LocalQuizQuestion,
            BaseReferences<
              _$AppDatabase,
              $LocalQuizQuestionsTable,
              LocalQuizQuestion
            >,
          ),
          LocalQuizQuestion,
          PrefetchHooks Function()
        > {
  $$LocalQuizQuestionsTableTableManager(
    _$AppDatabase db,
    $LocalQuizQuestionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalQuizQuestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalQuizQuestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalQuizQuestionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> quizId = const Value.absent(),
                Value<String> questionType = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<String?> optionsJson = const Value.absent(),
                Value<int?> correctOptionIndex = const Value.absent(),
                Value<String?> acceptedAnswersJson = const Value.absent(),
                Value<String?> explanation = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalQuizQuestionsCompanion(
                id: id,
                userId: userId,
                quizId: quizId,
                questionType: questionType,
                prompt: prompt,
                optionsJson: optionsJson,
                correctOptionIndex: correctOptionIndex,
                acceptedAnswersJson: acceptedAnswersJson,
                explanation: explanation,
                position: position,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String quizId,
                required String questionType,
                required String prompt,
                Value<String?> optionsJson = const Value.absent(),
                Value<int?> correctOptionIndex = const Value.absent(),
                Value<String?> acceptedAnswersJson = const Value.absent(),
                Value<String?> explanation = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalQuizQuestionsCompanion.insert(
                id: id,
                userId: userId,
                quizId: quizId,
                questionType: questionType,
                prompt: prompt,
                optionsJson: optionsJson,
                correctOptionIndex: correctOptionIndex,
                acceptedAnswersJson: acceptedAnswersJson,
                explanation: explanation,
                position: position,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalQuizQuestionsTable, LocalQuizQuestion>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalQuizQuestionsTable,
                    LocalQuizQuestion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalQuizQuestionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalQuizQuestionsTable,
      LocalQuizQuestion,
      $$LocalQuizQuestionsTableFilterComposer,
      $$LocalQuizQuestionsTableOrderingComposer,
      $$LocalQuizQuestionsTableAnnotationComposer,
      $$LocalQuizQuestionsTableCreateCompanionBuilder,
      $$LocalQuizQuestionsTableUpdateCompanionBuilder,
      (
        LocalQuizQuestion,
        BaseReferences<
          _$AppDatabase,
          $LocalQuizQuestionsTable,
          LocalQuizQuestion
        >,
      ),
      LocalQuizQuestion,
      PrefetchHooks Function()
    >;
typedef $$LocalQuizAttemptsTableCreateCompanionBuilder =
    LocalQuizAttemptsCompanion Function({
      required String id,
      required String userId,
      required String quizId,
      required int totalQuestions,
      required int correctCount,
      required double scorePercent,
      Value<int> durationSec,
      required String startedAt,
      required String completedAt,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$LocalQuizAttemptsTableUpdateCompanionBuilder =
    LocalQuizAttemptsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> quizId,
      Value<int> totalQuestions,
      Value<int> correctCount,
      Value<double> scorePercent,
      Value<int> durationSec,
      Value<String> startedAt,
      Value<String> completedAt,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$LocalQuizAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalQuizAttemptsTable> {
  $$LocalQuizAttemptsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quizId => $composableBuilder(
    column: $table.quizId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalQuizAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalQuizAttemptsTable> {
  $$LocalQuizAttemptsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quizId => $composableBuilder(
    column: $table.quizId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalQuizAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalQuizAttemptsTable> {
  $$LocalQuizAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get quizId =>
      $composableBuilder(column: $table.quizId, builder: (column) => column);

  GeneratedColumn<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalQuizAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalQuizAttemptsTable,
          LocalQuizAttempt,
          $$LocalQuizAttemptsTableFilterComposer,
          $$LocalQuizAttemptsTableOrderingComposer,
          $$LocalQuizAttemptsTableAnnotationComposer,
          $$LocalQuizAttemptsTableCreateCompanionBuilder,
          $$LocalQuizAttemptsTableUpdateCompanionBuilder,
          (
            LocalQuizAttempt,
            BaseReferences<
              _$AppDatabase,
              $LocalQuizAttemptsTable,
              LocalQuizAttempt
            >,
          ),
          LocalQuizAttempt,
          PrefetchHooks Function()
        > {
  $$LocalQuizAttemptsTableTableManager(
    _$AppDatabase db,
    $LocalQuizAttemptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalQuizAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalQuizAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalQuizAttemptsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> quizId = const Value.absent(),
                Value<int> totalQuestions = const Value.absent(),
                Value<int> correctCount = const Value.absent(),
                Value<double> scorePercent = const Value.absent(),
                Value<int> durationSec = const Value.absent(),
                Value<String> startedAt = const Value.absent(),
                Value<String> completedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalQuizAttemptsCompanion(
                id: id,
                userId: userId,
                quizId: quizId,
                totalQuestions: totalQuestions,
                correctCount: correctCount,
                scorePercent: scorePercent,
                durationSec: durationSec,
                startedAt: startedAt,
                completedAt: completedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String quizId,
                required int totalQuestions,
                required int correctCount,
                required double scorePercent,
                Value<int> durationSec = const Value.absent(),
                required String startedAt,
                required String completedAt,
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalQuizAttemptsCompanion.insert(
                id: id,
                userId: userId,
                quizId: quizId,
                totalQuestions: totalQuestions,
                correctCount: correctCount,
                scorePercent: scorePercent,
                durationSec: durationSec,
                startedAt: startedAt,
                completedAt: completedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalQuizAttemptsTable, LocalQuizAttempt>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalQuizAttemptsTable,
                    LocalQuizAttempt
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalQuizAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalQuizAttemptsTable,
      LocalQuizAttempt,
      $$LocalQuizAttemptsTableFilterComposer,
      $$LocalQuizAttemptsTableOrderingComposer,
      $$LocalQuizAttemptsTableAnnotationComposer,
      $$LocalQuizAttemptsTableCreateCompanionBuilder,
      $$LocalQuizAttemptsTableUpdateCompanionBuilder,
      (
        LocalQuizAttempt,
        BaseReferences<
          _$AppDatabase,
          $LocalQuizAttemptsTable,
          LocalQuizAttempt
        >,
      ),
      LocalQuizAttempt,
      PrefetchHooks Function()
    >;
typedef $$LocalQuizAttemptAnswersTableCreateCompanionBuilder =
    LocalQuizAttemptAnswersCompanion Function({
      required String id,
      required String userId,
      required String attemptId,
      required String questionId,
      Value<int?> selectedOptionIndex,
      Value<String?> answerText,
      required bool isCorrect,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$LocalQuizAttemptAnswersTableUpdateCompanionBuilder =
    LocalQuizAttemptAnswersCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> attemptId,
      Value<String> questionId,
      Value<int?> selectedOptionIndex,
      Value<String?> answerText,
      Value<bool> isCorrect,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$LocalQuizAttemptAnswersTableFilterComposer
    extends Composer<_$AppDatabase, $LocalQuizAttemptAnswersTable> {
  $$LocalQuizAttemptAnswersTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attemptId => $composableBuilder(
    column: $table.attemptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selectedOptionIndex => $composableBuilder(
    column: $table.selectedOptionIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalQuizAttemptAnswersTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalQuizAttemptAnswersTable> {
  $$LocalQuizAttemptAnswersTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attemptId => $composableBuilder(
    column: $table.attemptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selectedOptionIndex => $composableBuilder(
    column: $table.selectedOptionIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalQuizAttemptAnswersTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalQuizAttemptAnswersTable> {
  $$LocalQuizAttemptAnswersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get attemptId =>
      $composableBuilder(column: $table.attemptId, builder: (column) => column);

  GeneratedColumn<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selectedOptionIndex => $composableBuilder(
    column: $table.selectedOptionIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCorrect =>
      $composableBuilder(column: $table.isCorrect, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalQuizAttemptAnswersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalQuizAttemptAnswersTable,
          LocalQuizAttemptAnswer,
          $$LocalQuizAttemptAnswersTableFilterComposer,
          $$LocalQuizAttemptAnswersTableOrderingComposer,
          $$LocalQuizAttemptAnswersTableAnnotationComposer,
          $$LocalQuizAttemptAnswersTableCreateCompanionBuilder,
          $$LocalQuizAttemptAnswersTableUpdateCompanionBuilder,
          (
            LocalQuizAttemptAnswer,
            BaseReferences<
              _$AppDatabase,
              $LocalQuizAttemptAnswersTable,
              LocalQuizAttemptAnswer
            >,
          ),
          LocalQuizAttemptAnswer,
          PrefetchHooks Function()
        > {
  $$LocalQuizAttemptAnswersTableTableManager(
    _$AppDatabase db,
    $LocalQuizAttemptAnswersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalQuizAttemptAnswersTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalQuizAttemptAnswersTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalQuizAttemptAnswersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> attemptId = const Value.absent(),
                Value<String> questionId = const Value.absent(),
                Value<int?> selectedOptionIndex = const Value.absent(),
                Value<String?> answerText = const Value.absent(),
                Value<bool> isCorrect = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalQuizAttemptAnswersCompanion(
                id: id,
                userId: userId,
                attemptId: attemptId,
                questionId: questionId,
                selectedOptionIndex: selectedOptionIndex,
                answerText: answerText,
                isCorrect: isCorrect,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String attemptId,
                required String questionId,
                Value<int?> selectedOptionIndex = const Value.absent(),
                Value<String?> answerText = const Value.absent(),
                required bool isCorrect,
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalQuizAttemptAnswersCompanion.insert(
                id: id,
                userId: userId,
                attemptId: attemptId,
                questionId: questionId,
                selectedOptionIndex: selectedOptionIndex,
                answerText: answerText,
                isCorrect: isCorrect,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LocalQuizAttemptAnswersTable,
                    LocalQuizAttemptAnswer
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalQuizAttemptAnswersTable,
                    LocalQuizAttemptAnswer
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalQuizAttemptAnswersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalQuizAttemptAnswersTable,
      LocalQuizAttemptAnswer,
      $$LocalQuizAttemptAnswersTableFilterComposer,
      $$LocalQuizAttemptAnswersTableOrderingComposer,
      $$LocalQuizAttemptAnswersTableAnnotationComposer,
      $$LocalQuizAttemptAnswersTableCreateCompanionBuilder,
      $$LocalQuizAttemptAnswersTableUpdateCompanionBuilder,
      (
        LocalQuizAttemptAnswer,
        BaseReferences<
          _$AppDatabase,
          $LocalQuizAttemptAnswersTable,
          LocalQuizAttemptAnswer
        >,
      ),
      LocalQuizAttemptAnswer,
      PrefetchHooks Function()
    >;
typedef $$LocalPomodoroSessionsTableCreateCompanionBuilder =
    LocalPomodoroSessionsCompanion Function({
      required String id,
      required String userId,
      required String clientSessionId,
      required String sessionType,
      required String status,
      Value<String?> subject,
      Value<String?> noteId,
      Value<String?> deckId,
      required int plannedDurationSec,
      required int actualDurationSec,
      required String startedAt,
      required String endedAt,
      required String localDate,
      required String timezone,
      required String createdAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalPomodoroSessionsTableUpdateCompanionBuilder =
    LocalPomodoroSessionsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> clientSessionId,
      Value<String> sessionType,
      Value<String> status,
      Value<String?> subject,
      Value<String?> noteId,
      Value<String?> deckId,
      Value<int> plannedDurationSec,
      Value<int> actualDurationSec,
      Value<String> startedAt,
      Value<String> endedAt,
      Value<String> localDate,
      Value<String> timezone,
      Value<String> createdAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalPomodoroSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalPomodoroSessionsTable> {
  $$LocalPomodoroSessionsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plannedDurationSec => $composableBuilder(
    column: $table.plannedDurationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualDurationSec => $composableBuilder(
    column: $table.actualDurationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPomodoroSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalPomodoroSessionsTable> {
  $$LocalPomodoroSessionsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedDurationSec => $composableBuilder(
    column: $table.plannedDurationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualDurationSec => $composableBuilder(
    column: $table.actualDurationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPomodoroSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalPomodoroSessionsTable> {
  $$LocalPomodoroSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get subject =>
      $composableBuilder(column: $table.subject, builder: (column) => column);

  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<String> get deckId =>
      $composableBuilder(column: $table.deckId, builder: (column) => column);

  GeneratedColumn<int> get plannedDurationSec => $composableBuilder(
    column: $table.plannedDurationSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualDurationSec => $composableBuilder(
    column: $table.actualDurationSec,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalPomodoroSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalPomodoroSessionsTable,
          LocalPomodoroSession,
          $$LocalPomodoroSessionsTableFilterComposer,
          $$LocalPomodoroSessionsTableOrderingComposer,
          $$LocalPomodoroSessionsTableAnnotationComposer,
          $$LocalPomodoroSessionsTableCreateCompanionBuilder,
          $$LocalPomodoroSessionsTableUpdateCompanionBuilder,
          (
            LocalPomodoroSession,
            BaseReferences<
              _$AppDatabase,
              $LocalPomodoroSessionsTable,
              LocalPomodoroSession
            >,
          ),
          LocalPomodoroSession,
          PrefetchHooks Function()
        > {
  $$LocalPomodoroSessionsTableTableManager(
    _$AppDatabase db,
    $LocalPomodoroSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPomodoroSessionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalPomodoroSessionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalPomodoroSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> clientSessionId = const Value.absent(),
                Value<String> sessionType = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> subject = const Value.absent(),
                Value<String?> noteId = const Value.absent(),
                Value<String?> deckId = const Value.absent(),
                Value<int> plannedDurationSec = const Value.absent(),
                Value<int> actualDurationSec = const Value.absent(),
                Value<String> startedAt = const Value.absent(),
                Value<String> endedAt = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPomodoroSessionsCompanion(
                id: id,
                userId: userId,
                clientSessionId: clientSessionId,
                sessionType: sessionType,
                status: status,
                subject: subject,
                noteId: noteId,
                deckId: deckId,
                plannedDurationSec: plannedDurationSec,
                actualDurationSec: actualDurationSec,
                startedAt: startedAt,
                endedAt: endedAt,
                localDate: localDate,
                timezone: timezone,
                createdAt: createdAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String clientSessionId,
                required String sessionType,
                required String status,
                Value<String?> subject = const Value.absent(),
                Value<String?> noteId = const Value.absent(),
                Value<String?> deckId = const Value.absent(),
                required int plannedDurationSec,
                required int actualDurationSec,
                required String startedAt,
                required String endedAt,
                required String localDate,
                required String timezone,
                required String createdAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPomodoroSessionsCompanion.insert(
                id: id,
                userId: userId,
                clientSessionId: clientSessionId,
                sessionType: sessionType,
                status: status,
                subject: subject,
                noteId: noteId,
                deckId: deckId,
                plannedDurationSec: plannedDurationSec,
                actualDurationSec: actualDurationSec,
                startedAt: startedAt,
                endedAt: endedAt,
                localDate: localDate,
                timezone: timezone,
                createdAt: createdAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LocalPomodoroSessionsTable,
                    LocalPomodoroSession
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalPomodoroSessionsTable,
                    LocalPomodoroSession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalPomodoroSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalPomodoroSessionsTable,
      LocalPomodoroSession,
      $$LocalPomodoroSessionsTableFilterComposer,
      $$LocalPomodoroSessionsTableOrderingComposer,
      $$LocalPomodoroSessionsTableAnnotationComposer,
      $$LocalPomodoroSessionsTableCreateCompanionBuilder,
      $$LocalPomodoroSessionsTableUpdateCompanionBuilder,
      (
        LocalPomodoroSession,
        BaseReferences<
          _$AppDatabase,
          $LocalPomodoroSessionsTable,
          LocalPomodoroSession
        >,
      ),
      LocalPomodoroSession,
      PrefetchHooks Function()
    >;
typedef $$LocalHabitsTableCreateCompanionBuilder =
    LocalHabitsCompanion Function({
      required String id,
      required String userId,
      required String name,
      Value<String?> description,
      Value<String> icon,
      Value<String> colorHex,
      required String scheduleType,
      Value<String?> scheduledWeekdaysJson,
      Value<int?> weeklyTargetCount,
      Value<int> dailyTargetCount,
      Value<String?> reminderTime,
      Value<bool> reminderEnabled,
      required String startDate,
      Value<String?> archivedAt,
      Value<int> position,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalHabitsTableUpdateCompanionBuilder =
    LocalHabitsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> name,
      Value<String?> description,
      Value<String> icon,
      Value<String> colorHex,
      Value<String> scheduleType,
      Value<String?> scheduledWeekdaysJson,
      Value<int?> weeklyTargetCount,
      Value<int> dailyTargetCount,
      Value<String?> reminderTime,
      Value<bool> reminderEnabled,
      Value<String> startDate,
      Value<String?> archivedAt,
      Value<int> position,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalHabitsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalHabitsTable> {
  $$LocalHabitsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduledWeekdaysJson => $composableBuilder(
    column: $table.scheduledWeekdaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyTargetCount => $composableBuilder(
    column: $table.weeklyTargetCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyTargetCount => $composableBuilder(
    column: $table.dailyTargetCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalHabitsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalHabitsTable> {
  $$LocalHabitsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduledWeekdaysJson => $composableBuilder(
    column: $table.scheduledWeekdaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyTargetCount => $composableBuilder(
    column: $table.weeklyTargetCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyTargetCount => $composableBuilder(
    column: $table.dailyTargetCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalHabitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalHabitsTable> {
  $$LocalHabitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduledWeekdaysJson => $composableBuilder(
    column: $table.scheduledWeekdaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyTargetCount => $composableBuilder(
    column: $table.weeklyTargetCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyTargetCount => $composableBuilder(
    column: $table.dailyTargetCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalHabitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalHabitsTable,
          LocalHabit,
          $$LocalHabitsTableFilterComposer,
          $$LocalHabitsTableOrderingComposer,
          $$LocalHabitsTableAnnotationComposer,
          $$LocalHabitsTableCreateCompanionBuilder,
          $$LocalHabitsTableUpdateCompanionBuilder,
          (
            LocalHabit,
            BaseReferences<_$AppDatabase, $LocalHabitsTable, LocalHabit>,
          ),
          LocalHabit,
          PrefetchHooks Function()
        > {
  $$LocalHabitsTableTableManager(_$AppDatabase db, $LocalHabitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalHabitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalHabitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalHabitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<String> scheduleType = const Value.absent(),
                Value<String?> scheduledWeekdaysJson = const Value.absent(),
                Value<int?> weeklyTargetCount = const Value.absent(),
                Value<int> dailyTargetCount = const Value.absent(),
                Value<String?> reminderTime = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String?> archivedAt = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalHabitsCompanion(
                id: id,
                userId: userId,
                name: name,
                description: description,
                icon: icon,
                colorHex: colorHex,
                scheduleType: scheduleType,
                scheduledWeekdaysJson: scheduledWeekdaysJson,
                weeklyTargetCount: weeklyTargetCount,
                dailyTargetCount: dailyTargetCount,
                reminderTime: reminderTime,
                reminderEnabled: reminderEnabled,
                startDate: startDate,
                archivedAt: archivedAt,
                position: position,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                required String scheduleType,
                Value<String?> scheduledWeekdaysJson = const Value.absent(),
                Value<int?> weeklyTargetCount = const Value.absent(),
                Value<int> dailyTargetCount = const Value.absent(),
                Value<String?> reminderTime = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                required String startDate,
                Value<String?> archivedAt = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalHabitsCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                description: description,
                icon: icon,
                colorHex: colorHex,
                scheduleType: scheduleType,
                scheduledWeekdaysJson: scheduledWeekdaysJson,
                weeklyTargetCount: weeklyTargetCount,
                dailyTargetCount: dailyTargetCount,
                reminderTime: reminderTime,
                reminderEnabled: reminderEnabled,
                startDate: startDate,
                archivedAt: archivedAt,
                position: position,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalHabitsTable, LocalHabit>(table),
                  BaseReferences<_$AppDatabase, $LocalHabitsTable, LocalHabit>(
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

typedef $$LocalHabitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalHabitsTable,
      LocalHabit,
      $$LocalHabitsTableFilterComposer,
      $$LocalHabitsTableOrderingComposer,
      $$LocalHabitsTableAnnotationComposer,
      $$LocalHabitsTableCreateCompanionBuilder,
      $$LocalHabitsTableUpdateCompanionBuilder,
      (
        LocalHabit,
        BaseReferences<_$AppDatabase, $LocalHabitsTable, LocalHabit>,
      ),
      LocalHabit,
      PrefetchHooks Function()
    >;
typedef $$LocalHabitLogsTableCreateCompanionBuilder =
    LocalHabitLogsCompanion Function({
      required String id,
      required String userId,
      required String habitId,
      required String logDate,
      Value<int> completedCount,
      Value<bool> isCompleted,
      Value<String?> note,
      required String loggedAt,
      Value<int> version,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalHabitLogsTableUpdateCompanionBuilder =
    LocalHabitLogsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> habitId,
      Value<String> logDate,
      Value<int> completedCount,
      Value<bool> isCompleted,
      Value<String?> note,
      Value<String> loggedAt,
      Value<int> version,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalHabitLogsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalHabitLogsTable> {
  $$LocalHabitLogsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get habitId => $composableBuilder(
    column: $table.habitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalHabitLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalHabitLogsTable> {
  $$LocalHabitLogsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get habitId => $composableBuilder(
    column: $table.habitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalHabitLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalHabitLogsTable> {
  $$LocalHabitLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get habitId =>
      $composableBuilder(column: $table.habitId, builder: (column) => column);

  GeneratedColumn<String> get logDate =>
      $composableBuilder(column: $table.logDate, builder: (column) => column);

  GeneratedColumn<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalHabitLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalHabitLogsTable,
          LocalHabitLog,
          $$LocalHabitLogsTableFilterComposer,
          $$LocalHabitLogsTableOrderingComposer,
          $$LocalHabitLogsTableAnnotationComposer,
          $$LocalHabitLogsTableCreateCompanionBuilder,
          $$LocalHabitLogsTableUpdateCompanionBuilder,
          (
            LocalHabitLog,
            BaseReferences<_$AppDatabase, $LocalHabitLogsTable, LocalHabitLog>,
          ),
          LocalHabitLog,
          PrefetchHooks Function()
        > {
  $$LocalHabitLogsTableTableManager(
    _$AppDatabase db,
    $LocalHabitLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalHabitLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalHabitLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalHabitLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> habitId = const Value.absent(),
                Value<String> logDate = const Value.absent(),
                Value<int> completedCount = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> loggedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalHabitLogsCompanion(
                id: id,
                userId: userId,
                habitId: habitId,
                logDate: logDate,
                completedCount: completedCount,
                isCompleted: isCompleted,
                note: note,
                loggedAt: loggedAt,
                version: version,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String habitId,
                required String logDate,
                Value<int> completedCount = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required String loggedAt,
                Value<int> version = const Value.absent(),
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalHabitLogsCompanion.insert(
                id: id,
                userId: userId,
                habitId: habitId,
                logDate: logDate,
                completedCount: completedCount,
                isCompleted: isCompleted,
                note: note,
                loggedAt: loggedAt,
                version: version,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalHabitLogsTable, LocalHabitLog>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalHabitLogsTable,
                    LocalHabitLog
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalHabitLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalHabitLogsTable,
      LocalHabitLog,
      $$LocalHabitLogsTableFilterComposer,
      $$LocalHabitLogsTableOrderingComposer,
      $$LocalHabitLogsTableAnnotationComposer,
      $$LocalHabitLogsTableCreateCompanionBuilder,
      $$LocalHabitLogsTableUpdateCompanionBuilder,
      (
        LocalHabitLog,
        BaseReferences<_$AppDatabase, $LocalHabitLogsTable, LocalHabitLog>,
      ),
      LocalHabitLog,
      PrefetchHooks Function()
    >;
typedef $$LocalExpenseCategoriesTableCreateCompanionBuilder =
    LocalExpenseCategoriesCompanion Function({
      required String id,
      required String userId,
      required String name,
      Value<String> kind,
      Value<String> icon,
      Value<String> colorHex,
      Value<bool> isSystemDefault,
      Value<String?> archivedAt,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalExpenseCategoriesTableUpdateCompanionBuilder =
    LocalExpenseCategoriesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> name,
      Value<String> kind,
      Value<String> icon,
      Value<String> colorHex,
      Value<bool> isSystemDefault,
      Value<String?> archivedAt,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalExpenseCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalExpenseCategoriesTable> {
  $$LocalExpenseCategoriesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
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

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSystemDefault => $composableBuilder(
    column: $table.isSystemDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalExpenseCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalExpenseCategoriesTable> {
  $$LocalExpenseCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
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

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSystemDefault => $composableBuilder(
    column: $table.isSystemDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalExpenseCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalExpenseCategoriesTable> {
  $$LocalExpenseCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<bool> get isSystemDefault => $composableBuilder(
    column: $table.isSystemDefault,
    builder: (column) => column,
  );

  GeneratedColumn<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalExpenseCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalExpenseCategoriesTable,
          LocalExpenseCategory,
          $$LocalExpenseCategoriesTableFilterComposer,
          $$LocalExpenseCategoriesTableOrderingComposer,
          $$LocalExpenseCategoriesTableAnnotationComposer,
          $$LocalExpenseCategoriesTableCreateCompanionBuilder,
          $$LocalExpenseCategoriesTableUpdateCompanionBuilder,
          (
            LocalExpenseCategory,
            BaseReferences<
              _$AppDatabase,
              $LocalExpenseCategoriesTable,
              LocalExpenseCategory
            >,
          ),
          LocalExpenseCategory,
          PrefetchHooks Function()
        > {
  $$LocalExpenseCategoriesTableTableManager(
    _$AppDatabase db,
    $LocalExpenseCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalExpenseCategoriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalExpenseCategoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalExpenseCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<bool> isSystemDefault = const Value.absent(),
                Value<String?> archivedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalExpenseCategoriesCompanion(
                id: id,
                userId: userId,
                name: name,
                kind: kind,
                icon: icon,
                colorHex: colorHex,
                isSystemDefault: isSystemDefault,
                archivedAt: archivedAt,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String name,
                Value<String> kind = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<bool> isSystemDefault = const Value.absent(),
                Value<String?> archivedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalExpenseCategoriesCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                kind: kind,
                icon: icon,
                colorHex: colorHex,
                isSystemDefault: isSystemDefault,
                archivedAt: archivedAt,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LocalExpenseCategoriesTable,
                    LocalExpenseCategory
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalExpenseCategoriesTable,
                    LocalExpenseCategory
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalExpenseCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalExpenseCategoriesTable,
      LocalExpenseCategory,
      $$LocalExpenseCategoriesTableFilterComposer,
      $$LocalExpenseCategoriesTableOrderingComposer,
      $$LocalExpenseCategoriesTableAnnotationComposer,
      $$LocalExpenseCategoriesTableCreateCompanionBuilder,
      $$LocalExpenseCategoriesTableUpdateCompanionBuilder,
      (
        LocalExpenseCategory,
        BaseReferences<
          _$AppDatabase,
          $LocalExpenseCategoriesTable,
          LocalExpenseCategory
        >,
      ),
      LocalExpenseCategory,
      PrefetchHooks Function()
    >;
typedef $$LocalPaymentMethodsTableCreateCompanionBuilder =
    LocalPaymentMethodsCompanion Function({
      required String id,
      required String userId,
      required String name,
      required String methodType,
      Value<bool> isDefault,
      Value<String?> archivedAt,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalPaymentMethodsTableUpdateCompanionBuilder =
    LocalPaymentMethodsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> name,
      Value<String> methodType,
      Value<bool> isDefault,
      Value<String?> archivedAt,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalPaymentMethodsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalPaymentMethodsTable> {
  $$LocalPaymentMethodsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get methodType => $composableBuilder(
    column: $table.methodType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPaymentMethodsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalPaymentMethodsTable> {
  $$LocalPaymentMethodsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get methodType => $composableBuilder(
    column: $table.methodType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPaymentMethodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalPaymentMethodsTable> {
  $$LocalPaymentMethodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get methodType => $composableBuilder(
    column: $table.methodType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<String> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalPaymentMethodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalPaymentMethodsTable,
          LocalPaymentMethod,
          $$LocalPaymentMethodsTableFilterComposer,
          $$LocalPaymentMethodsTableOrderingComposer,
          $$LocalPaymentMethodsTableAnnotationComposer,
          $$LocalPaymentMethodsTableCreateCompanionBuilder,
          $$LocalPaymentMethodsTableUpdateCompanionBuilder,
          (
            LocalPaymentMethod,
            BaseReferences<
              _$AppDatabase,
              $LocalPaymentMethodsTable,
              LocalPaymentMethod
            >,
          ),
          LocalPaymentMethod,
          PrefetchHooks Function()
        > {
  $$LocalPaymentMethodsTableTableManager(
    _$AppDatabase db,
    $LocalPaymentMethodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPaymentMethodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPaymentMethodsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalPaymentMethodsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> methodType = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<String?> archivedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPaymentMethodsCompanion(
                id: id,
                userId: userId,
                name: name,
                methodType: methodType,
                isDefault: isDefault,
                archivedAt: archivedAt,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String name,
                required String methodType,
                Value<bool> isDefault = const Value.absent(),
                Value<String?> archivedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPaymentMethodsCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                methodType: methodType,
                isDefault: isDefault,
                archivedAt: archivedAt,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalPaymentMethodsTable, LocalPaymentMethod>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalPaymentMethodsTable,
                    LocalPaymentMethod
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalPaymentMethodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalPaymentMethodsTable,
      LocalPaymentMethod,
      $$LocalPaymentMethodsTableFilterComposer,
      $$LocalPaymentMethodsTableOrderingComposer,
      $$LocalPaymentMethodsTableAnnotationComposer,
      $$LocalPaymentMethodsTableCreateCompanionBuilder,
      $$LocalPaymentMethodsTableUpdateCompanionBuilder,
      (
        LocalPaymentMethod,
        BaseReferences<
          _$AppDatabase,
          $LocalPaymentMethodsTable,
          LocalPaymentMethod
        >,
      ),
      LocalPaymentMethod,
      PrefetchHooks Function()
    >;
typedef $$LocalBudgetsTableCreateCompanionBuilder =
    LocalBudgetsCompanion Function({
      required String id,
      required String userId,
      required String periodMonth,
      Value<String?> categoryId,
      required int limitAmountMinor,
      required String currencyCode,
      Value<int> alertThresholdPct,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalBudgetsTableUpdateCompanionBuilder =
    LocalBudgetsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> periodMonth,
      Value<String?> categoryId,
      Value<int> limitAmountMinor,
      Value<String> currencyCode,
      Value<int> alertThresholdPct,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalBudgetsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalBudgetsTable> {
  $$LocalBudgetsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodMonth => $composableBuilder(
    column: $table.periodMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get limitAmountMinor => $composableBuilder(
    column: $table.limitAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get alertThresholdPct => $composableBuilder(
    column: $table.alertThresholdPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalBudgetsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalBudgetsTable> {
  $$LocalBudgetsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodMonth => $composableBuilder(
    column: $table.periodMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get limitAmountMinor => $composableBuilder(
    column: $table.limitAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get alertThresholdPct => $composableBuilder(
    column: $table.alertThresholdPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalBudgetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalBudgetsTable> {
  $$LocalBudgetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get periodMonth => $composableBuilder(
    column: $table.periodMonth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get limitAmountMinor => $composableBuilder(
    column: $table.limitAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get alertThresholdPct => $composableBuilder(
    column: $table.alertThresholdPct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalBudgetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalBudgetsTable,
          LocalBudget,
          $$LocalBudgetsTableFilterComposer,
          $$LocalBudgetsTableOrderingComposer,
          $$LocalBudgetsTableAnnotationComposer,
          $$LocalBudgetsTableCreateCompanionBuilder,
          $$LocalBudgetsTableUpdateCompanionBuilder,
          (
            LocalBudget,
            BaseReferences<_$AppDatabase, $LocalBudgetsTable, LocalBudget>,
          ),
          LocalBudget,
          PrefetchHooks Function()
        > {
  $$LocalBudgetsTableTableManager(_$AppDatabase db, $LocalBudgetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalBudgetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalBudgetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalBudgetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> periodMonth = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<int> limitAmountMinor = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> alertThresholdPct = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalBudgetsCompanion(
                id: id,
                userId: userId,
                periodMonth: periodMonth,
                categoryId: categoryId,
                limitAmountMinor: limitAmountMinor,
                currencyCode: currencyCode,
                alertThresholdPct: alertThresholdPct,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String periodMonth,
                Value<String?> categoryId = const Value.absent(),
                required int limitAmountMinor,
                required String currencyCode,
                Value<int> alertThresholdPct = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalBudgetsCompanion.insert(
                id: id,
                userId: userId,
                periodMonth: periodMonth,
                categoryId: categoryId,
                limitAmountMinor: limitAmountMinor,
                currencyCode: currencyCode,
                alertThresholdPct: alertThresholdPct,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalBudgetsTable, LocalBudget>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalBudgetsTable,
                    LocalBudget
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalBudgetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalBudgetsTable,
      LocalBudget,
      $$LocalBudgetsTableFilterComposer,
      $$LocalBudgetsTableOrderingComposer,
      $$LocalBudgetsTableAnnotationComposer,
      $$LocalBudgetsTableCreateCompanionBuilder,
      $$LocalBudgetsTableUpdateCompanionBuilder,
      (
        LocalBudget,
        BaseReferences<_$AppDatabase, $LocalBudgetsTable, LocalBudget>,
      ),
      LocalBudget,
      PrefetchHooks Function()
    >;
typedef $$LocalRecurringRulesTableCreateCompanionBuilder =
    LocalRecurringRulesCompanion Function({
      required String id,
      required String userId,
      Value<String> transactionType,
      required String categoryId,
      Value<String?> paymentMethodId,
      required int amountMinor,
      required String currencyCode,
      required String title,
      required String frequency,
      Value<int?> dayOfMonth,
      required String nextRunDate,
      Value<String?> endDate,
      Value<bool> autoCreate,
      Value<bool> isActive,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalRecurringRulesTableUpdateCompanionBuilder =
    LocalRecurringRulesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> transactionType,
      Value<String> categoryId,
      Value<String?> paymentMethodId,
      Value<int> amountMinor,
      Value<String> currencyCode,
      Value<String> title,
      Value<String> frequency,
      Value<int?> dayOfMonth,
      Value<String> nextRunDate,
      Value<String?> endDate,
      Value<bool> autoCreate,
      Value<bool> isActive,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalRecurringRulesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalRecurringRulesTable> {
  $$LocalRecurringRulesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextRunDate => $composableBuilder(
    column: $table.nextRunDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoCreate => $composableBuilder(
    column: $table.autoCreate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalRecurringRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalRecurringRulesTable> {
  $$LocalRecurringRulesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextRunDate => $composableBuilder(
    column: $table.nextRunDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoCreate => $composableBuilder(
    column: $table.autoCreate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalRecurringRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalRecurringRulesTable> {
  $$LocalRecurringRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextRunDate => $composableBuilder(
    column: $table.nextRunDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get autoCreate => $composableBuilder(
    column: $table.autoCreate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalRecurringRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalRecurringRulesTable,
          LocalRecurringRule,
          $$LocalRecurringRulesTableFilterComposer,
          $$LocalRecurringRulesTableOrderingComposer,
          $$LocalRecurringRulesTableAnnotationComposer,
          $$LocalRecurringRulesTableCreateCompanionBuilder,
          $$LocalRecurringRulesTableUpdateCompanionBuilder,
          (
            LocalRecurringRule,
            BaseReferences<
              _$AppDatabase,
              $LocalRecurringRulesTable,
              LocalRecurringRule
            >,
          ),
          LocalRecurringRule,
          PrefetchHooks Function()
        > {
  $$LocalRecurringRulesTableTableManager(
    _$AppDatabase db,
    $LocalRecurringRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalRecurringRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalRecurringRulesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalRecurringRulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String?> paymentMethodId = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<int?> dayOfMonth = const Value.absent(),
                Value<String> nextRunDate = const Value.absent(),
                Value<String?> endDate = const Value.absent(),
                Value<bool> autoCreate = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalRecurringRulesCompanion(
                id: id,
                userId: userId,
                transactionType: transactionType,
                categoryId: categoryId,
                paymentMethodId: paymentMethodId,
                amountMinor: amountMinor,
                currencyCode: currencyCode,
                title: title,
                frequency: frequency,
                dayOfMonth: dayOfMonth,
                nextRunDate: nextRunDate,
                endDate: endDate,
                autoCreate: autoCreate,
                isActive: isActive,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String> transactionType = const Value.absent(),
                required String categoryId,
                Value<String?> paymentMethodId = const Value.absent(),
                required int amountMinor,
                required String currencyCode,
                required String title,
                required String frequency,
                Value<int?> dayOfMonth = const Value.absent(),
                required String nextRunDate,
                Value<String?> endDate = const Value.absent(),
                Value<bool> autoCreate = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalRecurringRulesCompanion.insert(
                id: id,
                userId: userId,
                transactionType: transactionType,
                categoryId: categoryId,
                paymentMethodId: paymentMethodId,
                amountMinor: amountMinor,
                currencyCode: currencyCode,
                title: title,
                frequency: frequency,
                dayOfMonth: dayOfMonth,
                nextRunDate: nextRunDate,
                endDate: endDate,
                autoCreate: autoCreate,
                isActive: isActive,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalRecurringRulesTable, LocalRecurringRule>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalRecurringRulesTable,
                    LocalRecurringRule
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalRecurringRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalRecurringRulesTable,
      LocalRecurringRule,
      $$LocalRecurringRulesTableFilterComposer,
      $$LocalRecurringRulesTableOrderingComposer,
      $$LocalRecurringRulesTableAnnotationComposer,
      $$LocalRecurringRulesTableCreateCompanionBuilder,
      $$LocalRecurringRulesTableUpdateCompanionBuilder,
      (
        LocalRecurringRule,
        BaseReferences<
          _$AppDatabase,
          $LocalRecurringRulesTable,
          LocalRecurringRule
        >,
      ),
      LocalRecurringRule,
      PrefetchHooks Function()
    >;
typedef $$LocalTransactionsTableCreateCompanionBuilder =
    LocalTransactionsCompanion Function({
      required String id,
      required String userId,
      required String transactionType,
      Value<String?> categoryId,
      Value<String?> paymentMethodId,
      Value<String?> destinationPaymentMethodId,
      Value<String?> refundOfTransactionId,
      Value<String?> recurringRuleId,
      Value<String?> recurringOccurrenceDate,
      required int amountMinor,
      required String currencyCode,
      required String transactionDate,
      required String merchantOrTitle,
      Value<String?> note,
      Value<int> version,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$LocalTransactionsTableUpdateCompanionBuilder =
    LocalTransactionsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> transactionType,
      Value<String?> categoryId,
      Value<String?> paymentMethodId,
      Value<String?> destinationPaymentMethodId,
      Value<String?> refundOfTransactionId,
      Value<String?> recurringRuleId,
      Value<String?> recurringOccurrenceDate,
      Value<int> amountMinor,
      Value<String> currencyCode,
      Value<String> transactionDate,
      Value<String> merchantOrTitle,
      Value<String?> note,
      Value<int> version,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

class $$LocalTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalTransactionsTable> {
  $$LocalTransactionsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationPaymentMethodId => $composableBuilder(
    column: $table.destinationPaymentMethodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refundOfTransactionId => $composableBuilder(
    column: $table.refundOfTransactionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurringRuleId => $composableBuilder(
    column: $table.recurringRuleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurringOccurrenceDate => $composableBuilder(
    column: $table.recurringOccurrenceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get merchantOrTitle => $composableBuilder(
    column: $table.merchantOrTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalTransactionsTable> {
  $$LocalTransactionsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationPaymentMethodId => $composableBuilder(
    column: $table.destinationPaymentMethodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refundOfTransactionId => $composableBuilder(
    column: $table.refundOfTransactionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurringRuleId => $composableBuilder(
    column: $table.recurringRuleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurringOccurrenceDate => $composableBuilder(
    column: $table.recurringOccurrenceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get merchantOrTitle => $composableBuilder(
    column: $table.merchantOrTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalTransactionsTable> {
  $$LocalTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationPaymentMethodId => $composableBuilder(
    column: $table.destinationPaymentMethodId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get refundOfTransactionId => $composableBuilder(
    column: $table.refundOfTransactionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recurringRuleId => $composableBuilder(
    column: $table.recurringRuleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recurringOccurrenceDate => $composableBuilder(
    column: $table.recurringOccurrenceDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get merchantOrTitle => $composableBuilder(
    column: $table.merchantOrTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LocalTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalTransactionsTable,
          LocalTransaction,
          $$LocalTransactionsTableFilterComposer,
          $$LocalTransactionsTableOrderingComposer,
          $$LocalTransactionsTableAnnotationComposer,
          $$LocalTransactionsTableCreateCompanionBuilder,
          $$LocalTransactionsTableUpdateCompanionBuilder,
          (
            LocalTransaction,
            BaseReferences<
              _$AppDatabase,
              $LocalTransactionsTable,
              LocalTransaction
            >,
          ),
          LocalTransaction,
          PrefetchHooks Function()
        > {
  $$LocalTransactionsTableTableManager(
    _$AppDatabase db,
    $LocalTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalTransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<String?> paymentMethodId = const Value.absent(),
                Value<String?> destinationPaymentMethodId =
                    const Value.absent(),
                Value<String?> refundOfTransactionId = const Value.absent(),
                Value<String?> recurringRuleId = const Value.absent(),
                Value<String?> recurringOccurrenceDate = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> transactionDate = const Value.absent(),
                Value<String> merchantOrTitle = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTransactionsCompanion(
                id: id,
                userId: userId,
                transactionType: transactionType,
                categoryId: categoryId,
                paymentMethodId: paymentMethodId,
                destinationPaymentMethodId: destinationPaymentMethodId,
                refundOfTransactionId: refundOfTransactionId,
                recurringRuleId: recurringRuleId,
                recurringOccurrenceDate: recurringOccurrenceDate,
                amountMinor: amountMinor,
                currencyCode: currencyCode,
                transactionDate: transactionDate,
                merchantOrTitle: merchantOrTitle,
                note: note,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String transactionType,
                Value<String?> categoryId = const Value.absent(),
                Value<String?> paymentMethodId = const Value.absent(),
                Value<String?> destinationPaymentMethodId =
                    const Value.absent(),
                Value<String?> refundOfTransactionId = const Value.absent(),
                Value<String?> recurringRuleId = const Value.absent(),
                Value<String?> recurringOccurrenceDate = const Value.absent(),
                required int amountMinor,
                required String currencyCode,
                required String transactionDate,
                required String merchantOrTitle,
                Value<String?> note = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTransactionsCompanion.insert(
                id: id,
                userId: userId,
                transactionType: transactionType,
                categoryId: categoryId,
                paymentMethodId: paymentMethodId,
                destinationPaymentMethodId: destinationPaymentMethodId,
                refundOfTransactionId: refundOfTransactionId,
                recurringRuleId: recurringRuleId,
                recurringOccurrenceDate: recurringOccurrenceDate,
                amountMinor: amountMinor,
                currencyCode: currencyCode,
                transactionDate: transactionDate,
                merchantOrTitle: merchantOrTitle,
                note: note,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalTransactionsTable, LocalTransaction>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalTransactionsTable,
                    LocalTransaction
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalTransactionsTable,
      LocalTransaction,
      $$LocalTransactionsTableFilterComposer,
      $$LocalTransactionsTableOrderingComposer,
      $$LocalTransactionsTableAnnotationComposer,
      $$LocalTransactionsTableCreateCompanionBuilder,
      $$LocalTransactionsTableUpdateCompanionBuilder,
      (
        LocalTransaction,
        BaseReferences<
          _$AppDatabase,
          $LocalTransactionsTable,
          LocalTransaction
        >,
      ),
      LocalTransaction,
      PrefetchHooks Function()
    >;
typedef $$SyncOutboxTableCreateCompanionBuilder = SyncOutboxCompanion Function({
  Value<int> localSeq,
  required String entityType,
  required String entityId,
  required String operation,
  required String payloadJson,
  Value<int> baseVersion,
  Value<bool> createdLocally,
  required String idempotencyKey,
  Value<int> retryCount,
  Value<String?> nextRetryAt,
  Value<String> status,
  Value<String?> lastError,
  required String createdAt,
});
typedef $$SyncOutboxTableUpdateCompanionBuilder = SyncOutboxCompanion Function({
  Value<int> localSeq,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> operation,
  Value<String> payloadJson,
  Value<int> baseVersion,
  Value<bool> createdLocally,
  Value<String> idempotencyKey,
  Value<int> retryCount,
  Value<String?> nextRetryAt,
  Value<String> status,
  Value<String?> lastError,
  Value<String> createdAt,
});

class $$SyncOutboxTableFilterComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get createdLocally => $composableBuilder(
    column: $table.createdLocally,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncOutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get createdLocally => $composableBuilder(
    column: $table.createdLocally,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncOutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncOutboxTable> {
  $$SyncOutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localSeq =>
      $composableBuilder(column: $table.localSeq, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get createdLocally => $composableBuilder(
    column: $table.createdLocally,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncOutboxTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncOutboxTable,
          SyncOutboxData,
          $$SyncOutboxTableFilterComposer,
          $$SyncOutboxTableOrderingComposer,
          $$SyncOutboxTableAnnotationComposer,
          $$SyncOutboxTableCreateCompanionBuilder,
          $$SyncOutboxTableUpdateCompanionBuilder,
          (
            SyncOutboxData,
            BaseReferences<_$AppDatabase, $SyncOutboxTable, SyncOutboxData>,
          ),
          SyncOutboxData,
          PrefetchHooks Function()
        > {
  $$SyncOutboxTableTableManager(_$AppDatabase db, $SyncOutboxTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> localSeq = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> baseVersion = const Value.absent(),
                Value<bool> createdLocally = const Value.absent(),
                Value<String> idempotencyKey = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> nextRetryAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => SyncOutboxCompanion(
                localSeq: localSeq,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                baseVersion: baseVersion,
                createdLocally: createdLocally,
                idempotencyKey: idempotencyKey,
                retryCount: retryCount,
                nextRetryAt: nextRetryAt,
                status: status,
                lastError: lastError,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> localSeq = const Value.absent(),
                required String entityType,
                required String entityId,
                required String operation,
                required String payloadJson,
                Value<int> baseVersion = const Value.absent(),
                Value<bool> createdLocally = const Value.absent(),
                required String idempotencyKey,
                Value<int> retryCount = const Value.absent(),
                Value<String?> nextRetryAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required String createdAt,
              }) => SyncOutboxCompanion.insert(
                localSeq: localSeq,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                baseVersion: baseVersion,
                createdLocally: createdLocally,
                idempotencyKey: idempotencyKey,
                retryCount: retryCount,
                nextRetryAt: nextRetryAt,
                status: status,
                lastError: lastError,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncOutboxTable, SyncOutboxData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncOutboxTable,
                    SyncOutboxData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncOutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncOutboxTable,
      SyncOutboxData,
      $$SyncOutboxTableFilterComposer,
      $$SyncOutboxTableOrderingComposer,
      $$SyncOutboxTableAnnotationComposer,
      $$SyncOutboxTableCreateCompanionBuilder,
      $$SyncOutboxTableUpdateCompanionBuilder,
      (
        SyncOutboxData,
        BaseReferences<_$AppDatabase, $SyncOutboxTable, SyncOutboxData>,
      ),
      SyncOutboxData,
      PrefetchHooks Function()
    >;
typedef $$SyncCheckpointsTableCreateCompanionBuilder =
    SyncCheckpointsCompanion Function({
      required String entityType,
      required String lastPulledAt,
      Value<int> rowid,
    });
typedef $$SyncCheckpointsTableUpdateCompanionBuilder =
    SyncCheckpointsCompanion Function({
      Value<String> entityType,
      Value<String> lastPulledAt,
      Value<int> rowid,
    });

class $$SyncCheckpointsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncCheckpointsTable> {
  $$SyncCheckpointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncCheckpointsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncCheckpointsTable> {
  $$SyncCheckpointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncCheckpointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncCheckpointsTable> {
  $$SyncCheckpointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => column,
  );
}

class $$SyncCheckpointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncCheckpointsTable,
          SyncCheckpoint,
          $$SyncCheckpointsTableFilterComposer,
          $$SyncCheckpointsTableOrderingComposer,
          $$SyncCheckpointsTableAnnotationComposer,
          $$SyncCheckpointsTableCreateCompanionBuilder,
          $$SyncCheckpointsTableUpdateCompanionBuilder,
          (
            SyncCheckpoint,
            BaseReferences<
              _$AppDatabase,
              $SyncCheckpointsTable,
              SyncCheckpoint
            >,
          ),
          SyncCheckpoint,
          PrefetchHooks Function()
        > {
  $$SyncCheckpointsTableTableManager(
    _$AppDatabase db,
    $SyncCheckpointsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncCheckpointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncCheckpointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncCheckpointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entityType = const Value.absent(),
                Value<String> lastPulledAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncCheckpointsCompanion(
                entityType: entityType,
                lastPulledAt: lastPulledAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entityType,
                required String lastPulledAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncCheckpointsCompanion.insert(
                entityType: entityType,
                lastPulledAt: lastPulledAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncCheckpointsTable, SyncCheckpoint>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncCheckpointsTable,
                    SyncCheckpoint
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncCheckpointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncCheckpointsTable,
      SyncCheckpoint,
      $$SyncCheckpointsTableFilterComposer,
      $$SyncCheckpointsTableOrderingComposer,
      $$SyncCheckpointsTableAnnotationComposer,
      $$SyncCheckpointsTableCreateCompanionBuilder,
      $$SyncCheckpointsTableUpdateCompanionBuilder,
      (
        SyncCheckpoint,
        BaseReferences<_$AppDatabase, $SyncCheckpointsTable, SyncCheckpoint>,
      ),
      SyncCheckpoint,
      PrefetchHooks Function()
    >;
typedef $$ActivePomodoroStatesTableCreateCompanionBuilder =
    ActivePomodoroStatesCompanion Function({
      Value<int> id,
      required String clientSessionId,
      required String sessionType,
      required String status,
      required int plannedDurationSec,
      Value<int> accumulatedElapsedSec,
      Value<int> completedFocusCycles,
      required String sessionStartedUtc,
      Value<String?> segmentStartedUtc,
      Value<int?> segmentStartedMonotonicMs,
      Value<String?> subject,
      Value<String?> noteId,
      Value<String?> deckId,
    });
typedef $$ActivePomodoroStatesTableUpdateCompanionBuilder =
    ActivePomodoroStatesCompanion Function({
      Value<int> id,
      Value<String> clientSessionId,
      Value<String> sessionType,
      Value<String> status,
      Value<int> plannedDurationSec,
      Value<int> accumulatedElapsedSec,
      Value<int> completedFocusCycles,
      Value<String> sessionStartedUtc,
      Value<String?> segmentStartedUtc,
      Value<int?> segmentStartedMonotonicMs,
      Value<String?> subject,
      Value<String?> noteId,
      Value<String?> deckId,
    });

class $$ActivePomodoroStatesTableFilterComposer
    extends Composer<_$AppDatabase, $ActivePomodoroStatesTable> {
  $$ActivePomodoroStatesTableFilterComposer({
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

  ColumnFilters<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plannedDurationSec => $composableBuilder(
    column: $table.plannedDurationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accumulatedElapsedSec => $composableBuilder(
    column: $table.accumulatedElapsedSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedFocusCycles => $composableBuilder(
    column: $table.completedFocusCycles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionStartedUtc => $composableBuilder(
    column: $table.sessionStartedUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get segmentStartedUtc => $composableBuilder(
    column: $table.segmentStartedUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get segmentStartedMonotonicMs => $composableBuilder(
    column: $table.segmentStartedMonotonicMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActivePomodoroStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ActivePomodoroStatesTable> {
  $$ActivePomodoroStatesTableOrderingComposer({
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

  ColumnOrderings<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedDurationSec => $composableBuilder(
    column: $table.plannedDurationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accumulatedElapsedSec => $composableBuilder(
    column: $table.accumulatedElapsedSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedFocusCycles => $composableBuilder(
    column: $table.completedFocusCycles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionStartedUtc => $composableBuilder(
    column: $table.sessionStartedUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get segmentStartedUtc => $composableBuilder(
    column: $table.segmentStartedUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get segmentStartedMonotonicMs => $composableBuilder(
    column: $table.segmentStartedMonotonicMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subject => $composableBuilder(
    column: $table.subject,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deckId => $composableBuilder(
    column: $table.deckId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActivePomodoroStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActivePomodoroStatesTable> {
  $$ActivePomodoroStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientSessionId => $composableBuilder(
    column: $table.clientSessionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get plannedDurationSec => $composableBuilder(
    column: $table.plannedDurationSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get accumulatedElapsedSec => $composableBuilder(
    column: $table.accumulatedElapsedSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedFocusCycles => $composableBuilder(
    column: $table.completedFocusCycles,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sessionStartedUtc => $composableBuilder(
    column: $table.sessionStartedUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get segmentStartedUtc => $composableBuilder(
    column: $table.segmentStartedUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get segmentStartedMonotonicMs => $composableBuilder(
    column: $table.segmentStartedMonotonicMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subject =>
      $composableBuilder(column: $table.subject, builder: (column) => column);

  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<String> get deckId =>
      $composableBuilder(column: $table.deckId, builder: (column) => column);
}

class $$ActivePomodoroStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActivePomodoroStatesTable,
          ActivePomodoroState,
          $$ActivePomodoroStatesTableFilterComposer,
          $$ActivePomodoroStatesTableOrderingComposer,
          $$ActivePomodoroStatesTableAnnotationComposer,
          $$ActivePomodoroStatesTableCreateCompanionBuilder,
          $$ActivePomodoroStatesTableUpdateCompanionBuilder,
          (
            ActivePomodoroState,
            BaseReferences<
              _$AppDatabase,
              $ActivePomodoroStatesTable,
              ActivePomodoroState
            >,
          ),
          ActivePomodoroState,
          PrefetchHooks Function()
        > {
  $$ActivePomodoroStatesTableTableManager(
    _$AppDatabase db,
    $ActivePomodoroStatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivePomodoroStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivePomodoroStatesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ActivePomodoroStatesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> clientSessionId = const Value.absent(),
                Value<String> sessionType = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> plannedDurationSec = const Value.absent(),
                Value<int> accumulatedElapsedSec = const Value.absent(),
                Value<int> completedFocusCycles = const Value.absent(),
                Value<String> sessionStartedUtc = const Value.absent(),
                Value<String?> segmentStartedUtc = const Value.absent(),
                Value<int?> segmentStartedMonotonicMs = const Value.absent(),
                Value<String?> subject = const Value.absent(),
                Value<String?> noteId = const Value.absent(),
                Value<String?> deckId = const Value.absent(),
              }) => ActivePomodoroStatesCompanion(
                id: id,
                clientSessionId: clientSessionId,
                sessionType: sessionType,
                status: status,
                plannedDurationSec: plannedDurationSec,
                accumulatedElapsedSec: accumulatedElapsedSec,
                completedFocusCycles: completedFocusCycles,
                sessionStartedUtc: sessionStartedUtc,
                segmentStartedUtc: segmentStartedUtc,
                segmentStartedMonotonicMs: segmentStartedMonotonicMs,
                subject: subject,
                noteId: noteId,
                deckId: deckId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String clientSessionId,
                required String sessionType,
                required String status,
                required int plannedDurationSec,
                Value<int> accumulatedElapsedSec = const Value.absent(),
                Value<int> completedFocusCycles = const Value.absent(),
                required String sessionStartedUtc,
                Value<String?> segmentStartedUtc = const Value.absent(),
                Value<int?> segmentStartedMonotonicMs = const Value.absent(),
                Value<String?> subject = const Value.absent(),
                Value<String?> noteId = const Value.absent(),
                Value<String?> deckId = const Value.absent(),
              }) => ActivePomodoroStatesCompanion.insert(
                id: id,
                clientSessionId: clientSessionId,
                sessionType: sessionType,
                status: status,
                plannedDurationSec: plannedDurationSec,
                accumulatedElapsedSec: accumulatedElapsedSec,
                completedFocusCycles: completedFocusCycles,
                sessionStartedUtc: sessionStartedUtc,
                segmentStartedUtc: segmentStartedUtc,
                segmentStartedMonotonicMs: segmentStartedMonotonicMs,
                subject: subject,
                noteId: noteId,
                deckId: deckId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ActivePomodoroStatesTable, ActivePomodoroState>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ActivePomodoroStatesTable,
                    ActivePomodoroState
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActivePomodoroStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActivePomodoroStatesTable,
      ActivePomodoroState,
      $$ActivePomodoroStatesTableFilterComposer,
      $$ActivePomodoroStatesTableOrderingComposer,
      $$ActivePomodoroStatesTableAnnotationComposer,
      $$ActivePomodoroStatesTableCreateCompanionBuilder,
      $$ActivePomodoroStatesTableUpdateCompanionBuilder,
      (
        ActivePomodoroState,
        BaseReferences<
          _$AppDatabase,
          $ActivePomodoroStatesTable,
          ActivePomodoroState
        >,
      ),
      ActivePomodoroState,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalProfilesTableTableManager get localProfiles =>
      $$LocalProfilesTableTableManager(_db, _db.localProfiles);
  $$LocalUserQuotasTableTableManager get localUserQuotas =>
      $$LocalUserQuotasTableTableManager(_db, _db.localUserQuotas);
  $$LocalNotesTableTableManager get localNotes =>
      $$LocalNotesTableTableManager(_db, _db.localNotes);
  $$LocalNoteSummariesTableTableManager get localNoteSummaries =>
      $$LocalNoteSummariesTableTableManager(_db, _db.localNoteSummaries);
  $$LocalAiUsageLogsTableTableManager get localAiUsageLogs =>
      $$LocalAiUsageLogsTableTableManager(_db, _db.localAiUsageLogs);
  $$LocalDecksTableTableManager get localDecks =>
      $$LocalDecksTableTableManager(_db, _db.localDecks);
  $$LocalFlashcardsTableTableManager get localFlashcards =>
      $$LocalFlashcardsTableTableManager(_db, _db.localFlashcards);
  $$LocalFlashcardReviewsTableTableManager get localFlashcardReviews =>
      $$LocalFlashcardReviewsTableTableManager(_db, _db.localFlashcardReviews);
  $$LocalQuizzesTableTableManager get localQuizzes =>
      $$LocalQuizzesTableTableManager(_db, _db.localQuizzes);
  $$LocalQuizQuestionsTableTableManager get localQuizQuestions =>
      $$LocalQuizQuestionsTableTableManager(_db, _db.localQuizQuestions);
  $$LocalQuizAttemptsTableTableManager get localQuizAttempts =>
      $$LocalQuizAttemptsTableTableManager(_db, _db.localQuizAttempts);
  $$LocalQuizAttemptAnswersTableTableManager get localQuizAttemptAnswers =>
      $$LocalQuizAttemptAnswersTableTableManager(
        _db,
        _db.localQuizAttemptAnswers,
      );
  $$LocalPomodoroSessionsTableTableManager get localPomodoroSessions =>
      $$LocalPomodoroSessionsTableTableManager(_db, _db.localPomodoroSessions);
  $$LocalHabitsTableTableManager get localHabits =>
      $$LocalHabitsTableTableManager(_db, _db.localHabits);
  $$LocalHabitLogsTableTableManager get localHabitLogs =>
      $$LocalHabitLogsTableTableManager(_db, _db.localHabitLogs);
  $$LocalExpenseCategoriesTableTableManager get localExpenseCategories =>
      $$LocalExpenseCategoriesTableTableManager(
        _db,
        _db.localExpenseCategories,
      );
  $$LocalPaymentMethodsTableTableManager get localPaymentMethods =>
      $$LocalPaymentMethodsTableTableManager(_db, _db.localPaymentMethods);
  $$LocalBudgetsTableTableManager get localBudgets =>
      $$LocalBudgetsTableTableManager(_db, _db.localBudgets);
  $$LocalRecurringRulesTableTableManager get localRecurringRules =>
      $$LocalRecurringRulesTableTableManager(_db, _db.localRecurringRules);
  $$LocalTransactionsTableTableManager get localTransactions =>
      $$LocalTransactionsTableTableManager(_db, _db.localTransactions);
  $$SyncOutboxTableTableManager get syncOutbox =>
      $$SyncOutboxTableTableManager(_db, _db.syncOutbox);
  $$SyncCheckpointsTableTableManager get syncCheckpoints =>
      $$SyncCheckpointsTableTableManager(_db, _db.syncCheckpoints);
  $$ActivePomodoroStatesTableTableManager get activePomodoroStates =>
      $$ActivePomodoroStatesTableTableManager(_db, _db.activePomodoroStates);
}
