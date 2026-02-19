// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RecurringItemsTable extends RecurringItems
    with TableInfo<$RecurringItemsTable, RecurringItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurringItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _memoMeta = const VerificationMeta('memo');
  @override
  late final GeneratedColumn<String> memo = GeneratedColumn<String>(
      'memo', aliasedName, true,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 0, maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<ItemTemplateType, String>
      template = GeneratedColumn<String>('template', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<ItemTemplateType>(
              $RecurringItemsTable.$convertertemplate);
  @override
  late final GeneratedColumnWithTypeConverter<CashflowDirection, String>
      direction = GeneratedColumn<String>('direction', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<CashflowDirection>(
              $RecurringItemsTable.$converterdirection);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
      'amount', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<RecurrenceFrequency, String>
      frequency = GeneratedColumn<String>('frequency', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<RecurrenceFrequency>(
              $RecurringItemsTable.$converterfrequency);
  static const VerificationMeta _weekdayMeta =
      const VerificationMeta('weekday');
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
      'weekday', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _dayOfMonthMeta =
      const VerificationMeta('dayOfMonth');
  @override
  late final GeneratedColumn<int> dayOfMonth = GeneratedColumn<int>(
      'day_of_month', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _monthOfYearMeta =
      const VerificationMeta('monthOfYear');
  @override
  late final GeneratedColumn<int> monthOfYear = GeneratedColumn<int>(
      'month_of_year', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _anchorDateKeyMeta =
      const VerificationMeta('anchorDateKey');
  @override
  late final GeneratedColumn<int> anchorDateKey = GeneratedColumn<int>(
      'anchor_date_key', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _notifyTimeMinutesMeta =
      const VerificationMeta('notifyTimeMinutes');
  @override
  late final GeneratedColumn<int> notifyTimeMinutes = GeneratedColumn<int>(
      'notify_time_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(540));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        memo,
        template,
        direction,
        amount,
        frequency,
        weekday,
        dayOfMonth,
        monthOfYear,
        anchorDateKey,
        notifyTimeMinutes,
        isActive,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_items';
  @override
  VerificationContext validateIntegrity(Insertable<RecurringItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('memo')) {
      context.handle(
          _memoMeta, memo.isAcceptableOrUnknown(data['memo']!, _memoMeta));
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    }
    if (data.containsKey('weekday')) {
      context.handle(_weekdayMeta,
          weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta));
    }
    if (data.containsKey('day_of_month')) {
      context.handle(
          _dayOfMonthMeta,
          dayOfMonth.isAcceptableOrUnknown(
              data['day_of_month']!, _dayOfMonthMeta));
    }
    if (data.containsKey('month_of_year')) {
      context.handle(
          _monthOfYearMeta,
          monthOfYear.isAcceptableOrUnknown(
              data['month_of_year']!, _monthOfYearMeta));
    }
    if (data.containsKey('anchor_date_key')) {
      context.handle(
          _anchorDateKeyMeta,
          anchorDateKey.isAcceptableOrUnknown(
              data['anchor_date_key']!, _anchorDateKeyMeta));
    } else if (isInserting) {
      context.missing(_anchorDateKeyMeta);
    }
    if (data.containsKey('notify_time_minutes')) {
      context.handle(
          _notifyTimeMinutesMeta,
          notifyTimeMinutes.isAcceptableOrUnknown(
              data['notify_time_minutes']!, _notifyTimeMinutesMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurringItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      memo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}memo']),
      template: $RecurringItemsTable.$convertertemplate.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}template'])!),
      direction: $RecurringItemsTable.$converterdirection.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.string, data['${effectivePrefix}direction'])!),
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount']),
      frequency: $RecurringItemsTable.$converterfrequency.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.string, data['${effectivePrefix}frequency'])!),
      weekday: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}weekday']),
      dayOfMonth: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}day_of_month']),
      monthOfYear: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}month_of_year']),
      anchorDateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}anchor_date_key'])!,
      notifyTimeMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}notify_time_minutes'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $RecurringItemsTable createAlias(String alias) {
    return $RecurringItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ItemTemplateType, String, String>
      $convertertemplate = const EnumNameConverter(ItemTemplateType.values);
  static JsonTypeConverter2<CashflowDirection, String, String>
      $converterdirection = const EnumNameConverter(CashflowDirection.values);
  static JsonTypeConverter2<RecurrenceFrequency, String, String>
      $converterfrequency = const EnumNameConverter(RecurrenceFrequency.values);
}

class RecurringItem extends DataClass implements Insertable<RecurringItem> {
  final int id;

  /// 사용자에게 보여질 이름
  final String name;

  /// 옵션 설명(메모)
  final String? memo;

  /// 템플릿 타입(TEXT)
  final ItemTemplateType template;

  /// 지출/입금(TEXT)
  final CashflowDirection direction;

  /// 금액(KRW, 정수) - 선택
  final int? amount;

  /// weekly/biweekly/monthly/bimonthly/yearly
  final RecurrenceFrequency frequency;

  /// weekly/biweekly에서 사용(1~7)
  final int? weekday;

  /// monthly/bimonthly/yearly에서 사용(1~31)
  final int? dayOfMonth;

  /// yearly에서 사용(1~12)
  final int? monthOfYear;

  /// 격주/격월 정렬을 위한 기준일(yyyyMMdd)
  final int anchorDateKey;

  /// 기본 알림 시각(분 단위)
  /// - 09:00 => 540
  final int notifyTimeMinutes;

  /// 활성/비활성
  final bool isActive;

  /// 생성/수정 타임스탬프
  final DateTime createdAt;
  final DateTime updatedAt;
  const RecurringItem(
      {required this.id,
      required this.name,
      this.memo,
      required this.template,
      required this.direction,
      this.amount,
      required this.frequency,
      this.weekday,
      this.dayOfMonth,
      this.monthOfYear,
      required this.anchorDateKey,
      required this.notifyTimeMinutes,
      required this.isActive,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || memo != null) {
      map['memo'] = Variable<String>(memo);
    }
    {
      map['template'] = Variable<String>(
          $RecurringItemsTable.$convertertemplate.toSql(template));
    }
    {
      map['direction'] = Variable<String>(
          $RecurringItemsTable.$converterdirection.toSql(direction));
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<int>(amount);
    }
    {
      map['frequency'] = Variable<String>(
          $RecurringItemsTable.$converterfrequency.toSql(frequency));
    }
    if (!nullToAbsent || weekday != null) {
      map['weekday'] = Variable<int>(weekday);
    }
    if (!nullToAbsent || dayOfMonth != null) {
      map['day_of_month'] = Variable<int>(dayOfMonth);
    }
    if (!nullToAbsent || monthOfYear != null) {
      map['month_of_year'] = Variable<int>(monthOfYear);
    }
    map['anchor_date_key'] = Variable<int>(anchorDateKey);
    map['notify_time_minutes'] = Variable<int>(notifyTimeMinutes);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RecurringItemsCompanion toCompanion(bool nullToAbsent) {
    return RecurringItemsCompanion(
      id: Value(id),
      name: Value(name),
      memo: memo == null && nullToAbsent ? const Value.absent() : Value(memo),
      template: Value(template),
      direction: Value(direction),
      amount:
          amount == null && nullToAbsent ? const Value.absent() : Value(amount),
      frequency: Value(frequency),
      weekday: weekday == null && nullToAbsent
          ? const Value.absent()
          : Value(weekday),
      dayOfMonth: dayOfMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(dayOfMonth),
      monthOfYear: monthOfYear == null && nullToAbsent
          ? const Value.absent()
          : Value(monthOfYear),
      anchorDateKey: Value(anchorDateKey),
      notifyTimeMinutes: Value(notifyTimeMinutes),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory RecurringItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringItem(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      memo: serializer.fromJson<String?>(json['memo']),
      template: $RecurringItemsTable.$convertertemplate
          .fromJson(serializer.fromJson<String>(json['template'])),
      direction: $RecurringItemsTable.$converterdirection
          .fromJson(serializer.fromJson<String>(json['direction'])),
      amount: serializer.fromJson<int?>(json['amount']),
      frequency: $RecurringItemsTable.$converterfrequency
          .fromJson(serializer.fromJson<String>(json['frequency'])),
      weekday: serializer.fromJson<int?>(json['weekday']),
      dayOfMonth: serializer.fromJson<int?>(json['dayOfMonth']),
      monthOfYear: serializer.fromJson<int?>(json['monthOfYear']),
      anchorDateKey: serializer.fromJson<int>(json['anchorDateKey']),
      notifyTimeMinutes: serializer.fromJson<int>(json['notifyTimeMinutes']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'memo': serializer.toJson<String?>(memo),
      'template': serializer.toJson<String>(
          $RecurringItemsTable.$convertertemplate.toJson(template)),
      'direction': serializer.toJson<String>(
          $RecurringItemsTable.$converterdirection.toJson(direction)),
      'amount': serializer.toJson<int?>(amount),
      'frequency': serializer.toJson<String>(
          $RecurringItemsTable.$converterfrequency.toJson(frequency)),
      'weekday': serializer.toJson<int?>(weekday),
      'dayOfMonth': serializer.toJson<int?>(dayOfMonth),
      'monthOfYear': serializer.toJson<int?>(monthOfYear),
      'anchorDateKey': serializer.toJson<int>(anchorDateKey),
      'notifyTimeMinutes': serializer.toJson<int>(notifyTimeMinutes),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  RecurringItem copyWith(
          {int? id,
          String? name,
          Value<String?> memo = const Value.absent(),
          ItemTemplateType? template,
          CashflowDirection? direction,
          Value<int?> amount = const Value.absent(),
          RecurrenceFrequency? frequency,
          Value<int?> weekday = const Value.absent(),
          Value<int?> dayOfMonth = const Value.absent(),
          Value<int?> monthOfYear = const Value.absent(),
          int? anchorDateKey,
          int? notifyTimeMinutes,
          bool? isActive,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      RecurringItem(
        id: id ?? this.id,
        name: name ?? this.name,
        memo: memo.present ? memo.value : this.memo,
        template: template ?? this.template,
        direction: direction ?? this.direction,
        amount: amount.present ? amount.value : this.amount,
        frequency: frequency ?? this.frequency,
        weekday: weekday.present ? weekday.value : this.weekday,
        dayOfMonth: dayOfMonth.present ? dayOfMonth.value : this.dayOfMonth,
        monthOfYear: monthOfYear.present ? monthOfYear.value : this.monthOfYear,
        anchorDateKey: anchorDateKey ?? this.anchorDateKey,
        notifyTimeMinutes: notifyTimeMinutes ?? this.notifyTimeMinutes,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  RecurringItem copyWithCompanion(RecurringItemsCompanion data) {
    return RecurringItem(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      memo: data.memo.present ? data.memo.value : this.memo,
      template: data.template.present ? data.template.value : this.template,
      direction: data.direction.present ? data.direction.value : this.direction,
      amount: data.amount.present ? data.amount.value : this.amount,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      dayOfMonth:
          data.dayOfMonth.present ? data.dayOfMonth.value : this.dayOfMonth,
      monthOfYear:
          data.monthOfYear.present ? data.monthOfYear.value : this.monthOfYear,
      anchorDateKey: data.anchorDateKey.present
          ? data.anchorDateKey.value
          : this.anchorDateKey,
      notifyTimeMinutes: data.notifyTimeMinutes.present
          ? data.notifyTimeMinutes.value
          : this.notifyTimeMinutes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('memo: $memo, ')
          ..write('template: $template, ')
          ..write('direction: $direction, ')
          ..write('amount: $amount, ')
          ..write('frequency: $frequency, ')
          ..write('weekday: $weekday, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('monthOfYear: $monthOfYear, ')
          ..write('anchorDateKey: $anchorDateKey, ')
          ..write('notifyTimeMinutes: $notifyTimeMinutes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      memo,
      template,
      direction,
      amount,
      frequency,
      weekday,
      dayOfMonth,
      monthOfYear,
      anchorDateKey,
      notifyTimeMinutes,
      isActive,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.memo == this.memo &&
          other.template == this.template &&
          other.direction == this.direction &&
          other.amount == this.amount &&
          other.frequency == this.frequency &&
          other.weekday == this.weekday &&
          other.dayOfMonth == this.dayOfMonth &&
          other.monthOfYear == this.monthOfYear &&
          other.anchorDateKey == this.anchorDateKey &&
          other.notifyTimeMinutes == this.notifyTimeMinutes &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RecurringItemsCompanion extends UpdateCompanion<RecurringItem> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> memo;
  final Value<ItemTemplateType> template;
  final Value<CashflowDirection> direction;
  final Value<int?> amount;
  final Value<RecurrenceFrequency> frequency;
  final Value<int?> weekday;
  final Value<int?> dayOfMonth;
  final Value<int?> monthOfYear;
  final Value<int> anchorDateKey;
  final Value<int> notifyTimeMinutes;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const RecurringItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.memo = const Value.absent(),
    this.template = const Value.absent(),
    this.direction = const Value.absent(),
    this.amount = const Value.absent(),
    this.frequency = const Value.absent(),
    this.weekday = const Value.absent(),
    this.dayOfMonth = const Value.absent(),
    this.monthOfYear = const Value.absent(),
    this.anchorDateKey = const Value.absent(),
    this.notifyTimeMinutes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RecurringItemsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.memo = const Value.absent(),
    required ItemTemplateType template,
    required CashflowDirection direction,
    this.amount = const Value.absent(),
    required RecurrenceFrequency frequency,
    this.weekday = const Value.absent(),
    this.dayOfMonth = const Value.absent(),
    this.monthOfYear = const Value.absent(),
    required int anchorDateKey,
    this.notifyTimeMinutes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : name = Value(name),
        template = Value(template),
        direction = Value(direction),
        frequency = Value(frequency),
        anchorDateKey = Value(anchorDateKey);
  static Insertable<RecurringItem> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? memo,
    Expression<String>? template,
    Expression<String>? direction,
    Expression<int>? amount,
    Expression<String>? frequency,
    Expression<int>? weekday,
    Expression<int>? dayOfMonth,
    Expression<int>? monthOfYear,
    Expression<int>? anchorDateKey,
    Expression<int>? notifyTimeMinutes,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (memo != null) 'memo': memo,
      if (template != null) 'template': template,
      if (direction != null) 'direction': direction,
      if (amount != null) 'amount': amount,
      if (frequency != null) 'frequency': frequency,
      if (weekday != null) 'weekday': weekday,
      if (dayOfMonth != null) 'day_of_month': dayOfMonth,
      if (monthOfYear != null) 'month_of_year': monthOfYear,
      if (anchorDateKey != null) 'anchor_date_key': anchorDateKey,
      if (notifyTimeMinutes != null) 'notify_time_minutes': notifyTimeMinutes,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RecurringItemsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String?>? memo,
      Value<ItemTemplateType>? template,
      Value<CashflowDirection>? direction,
      Value<int?>? amount,
      Value<RecurrenceFrequency>? frequency,
      Value<int?>? weekday,
      Value<int?>? dayOfMonth,
      Value<int?>? monthOfYear,
      Value<int>? anchorDateKey,
      Value<int>? notifyTimeMinutes,
      Value<bool>? isActive,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return RecurringItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      memo: memo ?? this.memo,
      template: template ?? this.template,
      direction: direction ?? this.direction,
      amount: amount ?? this.amount,
      frequency: frequency ?? this.frequency,
      weekday: weekday ?? this.weekday,
      dayOfMonth: dayOfMonth ?? this.dayOfMonth,
      monthOfYear: monthOfYear ?? this.monthOfYear,
      anchorDateKey: anchorDateKey ?? this.anchorDateKey,
      notifyTimeMinutes: notifyTimeMinutes ?? this.notifyTimeMinutes,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (memo.present) {
      map['memo'] = Variable<String>(memo.value);
    }
    if (template.present) {
      map['template'] = Variable<String>(
          $RecurringItemsTable.$convertertemplate.toSql(template.value));
    }
    if (direction.present) {
      map['direction'] = Variable<String>(
          $RecurringItemsTable.$converterdirection.toSql(direction.value));
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(
          $RecurringItemsTable.$converterfrequency.toSql(frequency.value));
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (dayOfMonth.present) {
      map['day_of_month'] = Variable<int>(dayOfMonth.value);
    }
    if (monthOfYear.present) {
      map['month_of_year'] = Variable<int>(monthOfYear.value);
    }
    if (anchorDateKey.present) {
      map['anchor_date_key'] = Variable<int>(anchorDateKey.value);
    }
    if (notifyTimeMinutes.present) {
      map['notify_time_minutes'] = Variable<int>(notifyTimeMinutes.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('memo: $memo, ')
          ..write('template: $template, ')
          ..write('direction: $direction, ')
          ..write('amount: $amount, ')
          ..write('frequency: $frequency, ')
          ..write('weekday: $weekday, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('monthOfYear: $monthOfYear, ')
          ..write('anchorDateKey: $anchorDateKey, ')
          ..write('notifyTimeMinutes: $notifyTimeMinutes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $OccurrencesTable extends Occurrences
    with TableInfo<$OccurrencesTable, Occurrence> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OccurrencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
      'item_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recurring_items (id) ON DELETE CASCADE'));
  static const VerificationMeta _scheduledDateKeyMeta =
      const VerificationMeta('scheduledDateKey');
  @override
  late final GeneratedColumn<int> scheduledDateKey = GeneratedColumn<int>(
      'scheduled_date_key', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _effectiveDateKeyMeta =
      const VerificationMeta('effectiveDateKey');
  @override
  late final GeneratedColumn<int> effectiveDateKey = GeneratedColumn<int>(
      'effective_date_key', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _amountSnapshotMeta =
      const VerificationMeta('amountSnapshot');
  @override
  late final GeneratedColumn<int> amountSnapshot = GeneratedColumn<int>(
      'amount_snapshot', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        itemId,
        scheduledDateKey,
        effectiveDateKey,
        amountSnapshot,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'occurrences';
  @override
  VerificationContext validateIntegrity(Insertable<Occurrence> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta,
          itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('scheduled_date_key')) {
      context.handle(
          _scheduledDateKeyMeta,
          scheduledDateKey.isAcceptableOrUnknown(
              data['scheduled_date_key']!, _scheduledDateKeyMeta));
    } else if (isInserting) {
      context.missing(_scheduledDateKeyMeta);
    }
    if (data.containsKey('effective_date_key')) {
      context.handle(
          _effectiveDateKeyMeta,
          effectiveDateKey.isAcceptableOrUnknown(
              data['effective_date_key']!, _effectiveDateKeyMeta));
    } else if (isInserting) {
      context.missing(_effectiveDateKeyMeta);
    }
    if (data.containsKey('amount_snapshot')) {
      context.handle(
          _amountSnapshotMeta,
          amountSnapshot.isAcceptableOrUnknown(
              data['amount_snapshot']!, _amountSnapshotMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Occurrence map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Occurrence(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      itemId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}item_id'])!,
      scheduledDateKey: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}scheduled_date_key'])!,
      effectiveDateKey: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}effective_date_key'])!,
      amountSnapshot: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_snapshot']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $OccurrencesTable createAlias(String alias) {
    return $OccurrencesTable(attachedDatabase, alias);
  }
}

class Occurrence extends DataClass implements Insertable<Occurrence> {
  final int id;

  /// 어떤 정기 항목에서 생성됐는지
  final int itemId;

  /// 반복 규칙(월말 보정 포함)으로 계산된 날짜 yyyyMMdd
  final int scheduledDateKey;

  /// 주말/공휴일 보정까지 적용된 날짜 yyyyMMdd
  final int effectiveDateKey;

  /// 생성 시점의 금액 스냅샷(나중에 항목 금액이 바뀌어도 히스토리 보존용)
  final int? amountSnapshot;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Occurrence(
      {required this.id,
      required this.itemId,
      required this.scheduledDateKey,
      required this.effectiveDateKey,
      this.amountSnapshot,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['scheduled_date_key'] = Variable<int>(scheduledDateKey);
    map['effective_date_key'] = Variable<int>(effectiveDateKey);
    if (!nullToAbsent || amountSnapshot != null) {
      map['amount_snapshot'] = Variable<int>(amountSnapshot);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  OccurrencesCompanion toCompanion(bool nullToAbsent) {
    return OccurrencesCompanion(
      id: Value(id),
      itemId: Value(itemId),
      scheduledDateKey: Value(scheduledDateKey),
      effectiveDateKey: Value(effectiveDateKey),
      amountSnapshot: amountSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(amountSnapshot),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Occurrence.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Occurrence(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      scheduledDateKey: serializer.fromJson<int>(json['scheduledDateKey']),
      effectiveDateKey: serializer.fromJson<int>(json['effectiveDateKey']),
      amountSnapshot: serializer.fromJson<int?>(json['amountSnapshot']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'scheduledDateKey': serializer.toJson<int>(scheduledDateKey),
      'effectiveDateKey': serializer.toJson<int>(effectiveDateKey),
      'amountSnapshot': serializer.toJson<int?>(amountSnapshot),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Occurrence copyWith(
          {int? id,
          int? itemId,
          int? scheduledDateKey,
          int? effectiveDateKey,
          Value<int?> amountSnapshot = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Occurrence(
        id: id ?? this.id,
        itemId: itemId ?? this.itemId,
        scheduledDateKey: scheduledDateKey ?? this.scheduledDateKey,
        effectiveDateKey: effectiveDateKey ?? this.effectiveDateKey,
        amountSnapshot:
            amountSnapshot.present ? amountSnapshot.value : this.amountSnapshot,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Occurrence copyWithCompanion(OccurrencesCompanion data) {
    return Occurrence(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      scheduledDateKey: data.scheduledDateKey.present
          ? data.scheduledDateKey.value
          : this.scheduledDateKey,
      effectiveDateKey: data.effectiveDateKey.present
          ? data.effectiveDateKey.value
          : this.effectiveDateKey,
      amountSnapshot: data.amountSnapshot.present
          ? data.amountSnapshot.value
          : this.amountSnapshot,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Occurrence(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('scheduledDateKey: $scheduledDateKey, ')
          ..write('effectiveDateKey: $effectiveDateKey, ')
          ..write('amountSnapshot: $amountSnapshot, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, itemId, scheduledDateKey,
      effectiveDateKey, amountSnapshot, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Occurrence &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.scheduledDateKey == this.scheduledDateKey &&
          other.effectiveDateKey == this.effectiveDateKey &&
          other.amountSnapshot == this.amountSnapshot &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class OccurrencesCompanion extends UpdateCompanion<Occurrence> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<int> scheduledDateKey;
  final Value<int> effectiveDateKey;
  final Value<int?> amountSnapshot;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const OccurrencesCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.scheduledDateKey = const Value.absent(),
    this.effectiveDateKey = const Value.absent(),
    this.amountSnapshot = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  OccurrencesCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required int scheduledDateKey,
    required int effectiveDateKey,
    this.amountSnapshot = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : itemId = Value(itemId),
        scheduledDateKey = Value(scheduledDateKey),
        effectiveDateKey = Value(effectiveDateKey);
  static Insertable<Occurrence> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<int>? scheduledDateKey,
    Expression<int>? effectiveDateKey,
    Expression<int>? amountSnapshot,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (scheduledDateKey != null) 'scheduled_date_key': scheduledDateKey,
      if (effectiveDateKey != null) 'effective_date_key': effectiveDateKey,
      if (amountSnapshot != null) 'amount_snapshot': amountSnapshot,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  OccurrencesCompanion copyWith(
      {Value<int>? id,
      Value<int>? itemId,
      Value<int>? scheduledDateKey,
      Value<int>? effectiveDateKey,
      Value<int?>? amountSnapshot,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return OccurrencesCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      scheduledDateKey: scheduledDateKey ?? this.scheduledDateKey,
      effectiveDateKey: effectiveDateKey ?? this.effectiveDateKey,
      amountSnapshot: amountSnapshot ?? this.amountSnapshot,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (scheduledDateKey.present) {
      map['scheduled_date_key'] = Variable<int>(scheduledDateKey.value);
    }
    if (effectiveDateKey.present) {
      map['effective_date_key'] = Variable<int>(effectiveDateKey.value);
    }
    if (amountSnapshot.present) {
      map['amount_snapshot'] = Variable<int>(amountSnapshot.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OccurrencesCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('scheduledDateKey: $scheduledDateKey, ')
          ..write('effectiveDateKey: $effectiveDateKey, ')
          ..write('amountSnapshot: $amountSnapshot, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CompletionRecordsTable extends CompletionRecords
    with TableInfo<$CompletionRecordsTable, CompletionRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompletionRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _occurrenceIdMeta =
      const VerificationMeta('occurrenceId');
  @override
  late final GeneratedColumn<int> occurrenceId = GeneratedColumn<int>(
      'occurrence_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES occurrences (id) ON DELETE CASCADE'));
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 0, maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, occurrenceId, completedAt, note];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'completion_records';
  @override
  VerificationContext validateIntegrity(Insertable<CompletionRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('occurrence_id')) {
      context.handle(
          _occurrenceIdMeta,
          occurrenceId.isAcceptableOrUnknown(
              data['occurrence_id']!, _occurrenceIdMeta));
    } else if (isInserting) {
      context.missing(_occurrenceIdMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompletionRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompletionRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      occurrenceId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}occurrence_id'])!,
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
    );
  }

  @override
  $CompletionRecordsTable createAlias(String alias) {
    return $CompletionRecordsTable(attachedDatabase, alias);
  }
}

class CompletionRecord extends DataClass
    implements Insertable<CompletionRecord> {
  final int id;
  final int occurrenceId;
  final DateTime completedAt;
  final String? note;
  const CompletionRecord(
      {required this.id,
      required this.occurrenceId,
      required this.completedAt,
      this.note});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['occurrence_id'] = Variable<int>(occurrenceId);
    map['completed_at'] = Variable<DateTime>(completedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  CompletionRecordsCompanion toCompanion(bool nullToAbsent) {
    return CompletionRecordsCompanion(
      id: Value(id),
      occurrenceId: Value(occurrenceId),
      completedAt: Value(completedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory CompletionRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompletionRecord(
      id: serializer.fromJson<int>(json['id']),
      occurrenceId: serializer.fromJson<int>(json['occurrenceId']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'occurrenceId': serializer.toJson<int>(occurrenceId),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'note': serializer.toJson<String?>(note),
    };
  }

  CompletionRecord copyWith(
          {int? id,
          int? occurrenceId,
          DateTime? completedAt,
          Value<String?> note = const Value.absent()}) =>
      CompletionRecord(
        id: id ?? this.id,
        occurrenceId: occurrenceId ?? this.occurrenceId,
        completedAt: completedAt ?? this.completedAt,
        note: note.present ? note.value : this.note,
      );
  CompletionRecord copyWithCompanion(CompletionRecordsCompanion data) {
    return CompletionRecord(
      id: data.id.present ? data.id.value : this.id,
      occurrenceId: data.occurrenceId.present
          ? data.occurrenceId.value
          : this.occurrenceId,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompletionRecord(')
          ..write('id: $id, ')
          ..write('occurrenceId: $occurrenceId, ')
          ..write('completedAt: $completedAt, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, occurrenceId, completedAt, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompletionRecord &&
          other.id == this.id &&
          other.occurrenceId == this.occurrenceId &&
          other.completedAt == this.completedAt &&
          other.note == this.note);
}

class CompletionRecordsCompanion extends UpdateCompanion<CompletionRecord> {
  final Value<int> id;
  final Value<int> occurrenceId;
  final Value<DateTime> completedAt;
  final Value<String?> note;
  const CompletionRecordsCompanion({
    this.id = const Value.absent(),
    this.occurrenceId = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.note = const Value.absent(),
  });
  CompletionRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int occurrenceId,
    required DateTime completedAt,
    this.note = const Value.absent(),
  })  : occurrenceId = Value(occurrenceId),
        completedAt = Value(completedAt);
  static Insertable<CompletionRecord> custom({
    Expression<int>? id,
    Expression<int>? occurrenceId,
    Expression<DateTime>? completedAt,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (occurrenceId != null) 'occurrence_id': occurrenceId,
      if (completedAt != null) 'completed_at': completedAt,
      if (note != null) 'note': note,
    });
  }

  CompletionRecordsCompanion copyWith(
      {Value<int>? id,
      Value<int>? occurrenceId,
      Value<DateTime>? completedAt,
      Value<String?>? note}) {
    return CompletionRecordsCompanion(
      id: id ?? this.id,
      occurrenceId: occurrenceId ?? this.occurrenceId,
      completedAt: completedAt ?? this.completedAt,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (occurrenceId.present) {
      map['occurrence_id'] = Variable<int>(occurrenceId.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompletionRecordsCompanion(')
          ..write('id: $id, ')
          ..write('occurrenceId: $occurrenceId, ')
          ..write('completedAt: $completedAt, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $HolidaysTable extends Holidays with TableInfo<$HolidaysTable, Holiday> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HolidaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<int> dateKey = GeneratedColumn<int>(
      'date_key', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 40),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _isObservedMeta =
      const VerificationMeta('isObserved');
  @override
  late final GeneratedColumn<bool> isObserved = GeneratedColumn<bool>(
      'is_observed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_observed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [dateKey, name, isObserved, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'holidays';
  @override
  VerificationContext validateIntegrity(Insertable<Holiday> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_observed')) {
      context.handle(
          _isObservedMeta,
          isObserved.isAcceptableOrUnknown(
              data['is_observed']!, _isObservedMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dateKey};
  @override
  Holiday map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Holiday(
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}date_key'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      isObserved: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_observed'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $HolidaysTable createAlias(String alias) {
    return $HolidaysTable(attachedDatabase, alias);
  }
}

class Holiday extends DataClass implements Insertable<Holiday> {
  /// yyyyMMdd를 PK로
  final int dateKey;
  final String name;
  final bool isObserved;
  final DateTime updatedAt;
  const Holiday(
      {required this.dateKey,
      required this.name,
      required this.isObserved,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date_key'] = Variable<int>(dateKey);
    map['name'] = Variable<String>(name);
    map['is_observed'] = Variable<bool>(isObserved);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HolidaysCompanion toCompanion(bool nullToAbsent) {
    return HolidaysCompanion(
      dateKey: Value(dateKey),
      name: Value(name),
      isObserved: Value(isObserved),
      updatedAt: Value(updatedAt),
    );
  }

  factory Holiday.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Holiday(
      dateKey: serializer.fromJson<int>(json['dateKey']),
      name: serializer.fromJson<String>(json['name']),
      isObserved: serializer.fromJson<bool>(json['isObserved']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dateKey': serializer.toJson<int>(dateKey),
      'name': serializer.toJson<String>(name),
      'isObserved': serializer.toJson<bool>(isObserved),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Holiday copyWith(
          {int? dateKey,
          String? name,
          bool? isObserved,
          DateTime? updatedAt}) =>
      Holiday(
        dateKey: dateKey ?? this.dateKey,
        name: name ?? this.name,
        isObserved: isObserved ?? this.isObserved,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Holiday copyWithCompanion(HolidaysCompanion data) {
    return Holiday(
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      name: data.name.present ? data.name.value : this.name,
      isObserved:
          data.isObserved.present ? data.isObserved.value : this.isObserved,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Holiday(')
          ..write('dateKey: $dateKey, ')
          ..write('name: $name, ')
          ..write('isObserved: $isObserved, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dateKey, name, isObserved, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Holiday &&
          other.dateKey == this.dateKey &&
          other.name == this.name &&
          other.isObserved == this.isObserved &&
          other.updatedAt == this.updatedAt);
}

class HolidaysCompanion extends UpdateCompanion<Holiday> {
  final Value<int> dateKey;
  final Value<String> name;
  final Value<bool> isObserved;
  final Value<DateTime> updatedAt;
  const HolidaysCompanion({
    this.dateKey = const Value.absent(),
    this.name = const Value.absent(),
    this.isObserved = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  HolidaysCompanion.insert({
    this.dateKey = const Value.absent(),
    required String name,
    this.isObserved = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Holiday> custom({
    Expression<int>? dateKey,
    Expression<String>? name,
    Expression<bool>? isObserved,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (dateKey != null) 'date_key': dateKey,
      if (name != null) 'name': name,
      if (isObserved != null) 'is_observed': isObserved,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  HolidaysCompanion copyWith(
      {Value<int>? dateKey,
      Value<String>? name,
      Value<bool>? isObserved,
      Value<DateTime>? updatedAt}) {
    return HolidaysCompanion(
      dateKey: dateKey ?? this.dateKey,
      name: name ?? this.name,
      isObserved: isObserved ?? this.isObserved,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dateKey.present) {
      map['date_key'] = Variable<int>(dateKey.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isObserved.present) {
      map['is_observed'] = Variable<bool>(isObserved.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HolidaysCompanion(')
          ..write('dateKey: $dateKey, ')
          ..write('name: $name, ')
          ..write('isObserved: $isObserved, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _horizonDaysMeta =
      const VerificationMeta('horizonDays');
  @override
  late final GeneratedColumn<int> horizonDays = GeneratedColumn<int>(
      'horizon_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(90));
  static const VerificationMeta _defaultNotifyTimeMinutesMeta =
      const VerificationMeta('defaultNotifyTimeMinutes');
  @override
  late final GeneratedColumn<int> defaultNotifyTimeMinutes =
      GeneratedColumn<int>('default_notify_time_minutes', aliasedName, false,
          type: DriftSqlType.int,
          requiredDuringInsert: false,
          defaultValue: const Constant(540));
  @override
  List<GeneratedColumn> get $columns =>
      [id, horizonDays, defaultNotifyTimeMinutes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('horizon_days')) {
      context.handle(
          _horizonDaysMeta,
          horizonDays.isAcceptableOrUnknown(
              data['horizon_days']!, _horizonDaysMeta));
    }
    if (data.containsKey('default_notify_time_minutes')) {
      context.handle(
          _defaultNotifyTimeMinutesMeta,
          defaultNotifyTimeMinutes.isAcceptableOrUnknown(
              data['default_notify_time_minutes']!,
              _defaultNotifyTimeMinutesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      horizonDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}horizon_days'])!,
      defaultNotifyTimeMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}default_notify_time_minutes'])!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  /// 항상 1행만 쓰는 용도(싱글톤)
  final int id;

  /// 앞으로 몇 일치 occurrence를 미리 생성할지(기본 90일)
  final int horizonDays;

  /// 기본 알림 시각(분 단위)
  final int defaultNotifyTimeMinutes;
  const AppSetting(
      {required this.id,
      required this.horizonDays,
      required this.defaultNotifyTimeMinutes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['horizon_days'] = Variable<int>(horizonDays);
    map['default_notify_time_minutes'] =
        Variable<int>(defaultNotifyTimeMinutes);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      horizonDays: Value(horizonDays),
      defaultNotifyTimeMinutes: Value(defaultNotifyTimeMinutes),
    );
  }

  factory AppSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      horizonDays: serializer.fromJson<int>(json['horizonDays']),
      defaultNotifyTimeMinutes:
          serializer.fromJson<int>(json['defaultNotifyTimeMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'horizonDays': serializer.toJson<int>(horizonDays),
      'defaultNotifyTimeMinutes':
          serializer.toJson<int>(defaultNotifyTimeMinutes),
    };
  }

  AppSetting copyWith(
          {int? id, int? horizonDays, int? defaultNotifyTimeMinutes}) =>
      AppSetting(
        id: id ?? this.id,
        horizonDays: horizonDays ?? this.horizonDays,
        defaultNotifyTimeMinutes:
            defaultNotifyTimeMinutes ?? this.defaultNotifyTimeMinutes,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      horizonDays:
          data.horizonDays.present ? data.horizonDays.value : this.horizonDays,
      defaultNotifyTimeMinutes: data.defaultNotifyTimeMinutes.present
          ? data.defaultNotifyTimeMinutes.value
          : this.defaultNotifyTimeMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('horizonDays: $horizonDays, ')
          ..write('defaultNotifyTimeMinutes: $defaultNotifyTimeMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, horizonDays, defaultNotifyTimeMinutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.horizonDays == this.horizonDays &&
          other.defaultNotifyTimeMinutes == this.defaultNotifyTimeMinutes);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<int> horizonDays;
  final Value<int> defaultNotifyTimeMinutes;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.horizonDays = const Value.absent(),
    this.defaultNotifyTimeMinutes = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.horizonDays = const Value.absent(),
    this.defaultNotifyTimeMinutes = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<int>? horizonDays,
    Expression<int>? defaultNotifyTimeMinutes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (horizonDays != null) 'horizon_days': horizonDays,
      if (defaultNotifyTimeMinutes != null)
        'default_notify_time_minutes': defaultNotifyTimeMinutes,
    });
  }

  AppSettingsCompanion copyWith(
      {Value<int>? id,
      Value<int>? horizonDays,
      Value<int>? defaultNotifyTimeMinutes}) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      horizonDays: horizonDays ?? this.horizonDays,
      defaultNotifyTimeMinutes:
          defaultNotifyTimeMinutes ?? this.defaultNotifyTimeMinutes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (horizonDays.present) {
      map['horizon_days'] = Variable<int>(horizonDays.value);
    }
    if (defaultNotifyTimeMinutes.present) {
      map['default_notify_time_minutes'] =
          Variable<int>(defaultNotifyTimeMinutes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('horizonDays: $horizonDays, ')
          ..write('defaultNotifyTimeMinutes: $defaultNotifyTimeMinutes')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RecurringItemsTable recurringItems = $RecurringItemsTable(this);
  late final $OccurrencesTable occurrences = $OccurrencesTable(this);
  late final $CompletionRecordsTable completionRecords =
      $CompletionRecordsTable(this);
  late final $HolidaysTable holidays = $HolidaysTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final RecurringItemsDao recurringItemsDao =
      RecurringItemsDao(this as AppDatabase);
  late final OccurrencesDao occurrencesDao =
      OccurrencesDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [recurringItems, occurrences, completionRecords, holidays, appSettings];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('recurring_items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('occurrences', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('occurrences',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('completion_records', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$RecurringItemsTableCreateCompanionBuilder = RecurringItemsCompanion
    Function({
  Value<int> id,
  required String name,
  Value<String?> memo,
  required ItemTemplateType template,
  required CashflowDirection direction,
  Value<int?> amount,
  required RecurrenceFrequency frequency,
  Value<int?> weekday,
  Value<int?> dayOfMonth,
  Value<int?> monthOfYear,
  required int anchorDateKey,
  Value<int> notifyTimeMinutes,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$RecurringItemsTableUpdateCompanionBuilder = RecurringItemsCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<String?> memo,
  Value<ItemTemplateType> template,
  Value<CashflowDirection> direction,
  Value<int?> amount,
  Value<RecurrenceFrequency> frequency,
  Value<int?> weekday,
  Value<int?> dayOfMonth,
  Value<int?> monthOfYear,
  Value<int> anchorDateKey,
  Value<int> notifyTimeMinutes,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$RecurringItemsTableReferences
    extends BaseReferences<_$AppDatabase, $RecurringItemsTable, RecurringItem> {
  $$RecurringItemsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OccurrencesTable, List<Occurrence>>
      _occurrencesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.occurrences,
              aliasName: $_aliasNameGenerator(
                  db.recurringItems.id, db.occurrences.itemId));

  $$OccurrencesTableProcessedTableManager get occurrencesRefs {
    final manager = $$OccurrencesTableTableManager($_db, $_db.occurrences)
        .filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_occurrencesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RecurringItemsTableFilterComposer
    extends Composer<_$AppDatabase, $RecurringItemsTable> {
  $$RecurringItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get memo => $composableBuilder(
      column: $table.memo, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ItemTemplateType, ItemTemplateType, String>
      get template => $composableBuilder(
          column: $table.template,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<CashflowDirection, CashflowDirection, String>
      get direction => $composableBuilder(
          column: $table.direction,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<RecurrenceFrequency, RecurrenceFrequency,
          String>
      get frequency => $composableBuilder(
          column: $table.frequency,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get weekday => $composableBuilder(
      column: $table.weekday, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dayOfMonth => $composableBuilder(
      column: $table.dayOfMonth, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get monthOfYear => $composableBuilder(
      column: $table.monthOfYear, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get anchorDateKey => $composableBuilder(
      column: $table.anchorDateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get notifyTimeMinutes => $composableBuilder(
      column: $table.notifyTimeMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> occurrencesRefs(
      Expression<bool> Function($$OccurrencesTableFilterComposer f) f) {
    final $$OccurrencesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.occurrences,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OccurrencesTableFilterComposer(
              $db: $db,
              $table: $db.occurrences,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RecurringItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurringItemsTable> {
  $$RecurringItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get memo => $composableBuilder(
      column: $table.memo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get template => $composableBuilder(
      column: $table.template, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get frequency => $composableBuilder(
      column: $table.frequency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weekday => $composableBuilder(
      column: $table.weekday, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dayOfMonth => $composableBuilder(
      column: $table.dayOfMonth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get monthOfYear => $composableBuilder(
      column: $table.monthOfYear, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get anchorDateKey => $composableBuilder(
      column: $table.anchorDateKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get notifyTimeMinutes => $composableBuilder(
      column: $table.notifyTimeMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$RecurringItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurringItemsTable> {
  $$RecurringItemsTableAnnotationComposer({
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

  GeneratedColumn<String> get memo =>
      $composableBuilder(column: $table.memo, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ItemTemplateType, String> get template =>
      $composableBuilder(column: $table.template, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CashflowDirection, String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecurrenceFrequency, String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<int> get dayOfMonth => $composableBuilder(
      column: $table.dayOfMonth, builder: (column) => column);

  GeneratedColumn<int> get monthOfYear => $composableBuilder(
      column: $table.monthOfYear, builder: (column) => column);

  GeneratedColumn<int> get anchorDateKey => $composableBuilder(
      column: $table.anchorDateKey, builder: (column) => column);

  GeneratedColumn<int> get notifyTimeMinutes => $composableBuilder(
      column: $table.notifyTimeMinutes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> occurrencesRefs<T extends Object>(
      Expression<T> Function($$OccurrencesTableAnnotationComposer a) f) {
    final $$OccurrencesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.occurrences,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OccurrencesTableAnnotationComposer(
              $db: $db,
              $table: $db.occurrences,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RecurringItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecurringItemsTable,
    RecurringItem,
    $$RecurringItemsTableFilterComposer,
    $$RecurringItemsTableOrderingComposer,
    $$RecurringItemsTableAnnotationComposer,
    $$RecurringItemsTableCreateCompanionBuilder,
    $$RecurringItemsTableUpdateCompanionBuilder,
    (RecurringItem, $$RecurringItemsTableReferences),
    RecurringItem,
    PrefetchHooks Function({bool occurrencesRefs})> {
  $$RecurringItemsTableTableManager(
      _$AppDatabase db, $RecurringItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurringItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecurringItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecurringItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> memo = const Value.absent(),
            Value<ItemTemplateType> template = const Value.absent(),
            Value<CashflowDirection> direction = const Value.absent(),
            Value<int?> amount = const Value.absent(),
            Value<RecurrenceFrequency> frequency = const Value.absent(),
            Value<int?> weekday = const Value.absent(),
            Value<int?> dayOfMonth = const Value.absent(),
            Value<int?> monthOfYear = const Value.absent(),
            Value<int> anchorDateKey = const Value.absent(),
            Value<int> notifyTimeMinutes = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              RecurringItemsCompanion(
            id: id,
            name: name,
            memo: memo,
            template: template,
            direction: direction,
            amount: amount,
            frequency: frequency,
            weekday: weekday,
            dayOfMonth: dayOfMonth,
            monthOfYear: monthOfYear,
            anchorDateKey: anchorDateKey,
            notifyTimeMinutes: notifyTimeMinutes,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String?> memo = const Value.absent(),
            required ItemTemplateType template,
            required CashflowDirection direction,
            Value<int?> amount = const Value.absent(),
            required RecurrenceFrequency frequency,
            Value<int?> weekday = const Value.absent(),
            Value<int?> dayOfMonth = const Value.absent(),
            Value<int?> monthOfYear = const Value.absent(),
            required int anchorDateKey,
            Value<int> notifyTimeMinutes = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              RecurringItemsCompanion.insert(
            id: id,
            name: name,
            memo: memo,
            template: template,
            direction: direction,
            amount: amount,
            frequency: frequency,
            weekday: weekday,
            dayOfMonth: dayOfMonth,
            monthOfYear: monthOfYear,
            anchorDateKey: anchorDateKey,
            notifyTimeMinutes: notifyTimeMinutes,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RecurringItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({occurrencesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (occurrencesRefs) db.occurrences],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (occurrencesRefs)
                    await $_getPrefetchedData<RecurringItem,
                            $RecurringItemsTable, Occurrence>(
                        currentTable: table,
                        referencedTable: $$RecurringItemsTableReferences
                            ._occurrencesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RecurringItemsTableReferences(db, table, p0)
                                .occurrencesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.itemId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$RecurringItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RecurringItemsTable,
    RecurringItem,
    $$RecurringItemsTableFilterComposer,
    $$RecurringItemsTableOrderingComposer,
    $$RecurringItemsTableAnnotationComposer,
    $$RecurringItemsTableCreateCompanionBuilder,
    $$RecurringItemsTableUpdateCompanionBuilder,
    (RecurringItem, $$RecurringItemsTableReferences),
    RecurringItem,
    PrefetchHooks Function({bool occurrencesRefs})>;
typedef $$OccurrencesTableCreateCompanionBuilder = OccurrencesCompanion
    Function({
  Value<int> id,
  required int itemId,
  required int scheduledDateKey,
  required int effectiveDateKey,
  Value<int?> amountSnapshot,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$OccurrencesTableUpdateCompanionBuilder = OccurrencesCompanion
    Function({
  Value<int> id,
  Value<int> itemId,
  Value<int> scheduledDateKey,
  Value<int> effectiveDateKey,
  Value<int?> amountSnapshot,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$OccurrencesTableReferences
    extends BaseReferences<_$AppDatabase, $OccurrencesTable, Occurrence> {
  $$OccurrencesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecurringItemsTable _itemIdTable(_$AppDatabase db) =>
      db.recurringItems.createAlias(
          $_aliasNameGenerator(db.occurrences.itemId, db.recurringItems.id));

  $$RecurringItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$RecurringItemsTableTableManager($_db, $_db.recurringItems)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$CompletionRecordsTable, List<CompletionRecord>>
      _completionRecordsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.completionRecords,
              aliasName: $_aliasNameGenerator(
                  db.occurrences.id, db.completionRecords.occurrenceId));

  $$CompletionRecordsTableProcessedTableManager get completionRecordsRefs {
    final manager = $$CompletionRecordsTableTableManager(
            $_db, $_db.completionRecords)
        .filter((f) => f.occurrenceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_completionRecordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$OccurrencesTableFilterComposer
    extends Composer<_$AppDatabase, $OccurrencesTable> {
  $$OccurrencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get scheduledDateKey => $composableBuilder(
      column: $table.scheduledDateKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get effectiveDateKey => $composableBuilder(
      column: $table.effectiveDateKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountSnapshot => $composableBuilder(
      column: $table.amountSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$RecurringItemsTableFilterComposer get itemId {
    final $$RecurringItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.recurringItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecurringItemsTableFilterComposer(
              $db: $db,
              $table: $db.recurringItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> completionRecordsRefs(
      Expression<bool> Function($$CompletionRecordsTableFilterComposer f) f) {
    final $$CompletionRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.completionRecords,
        getReferencedColumn: (t) => t.occurrenceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CompletionRecordsTableFilterComposer(
              $db: $db,
              $table: $db.completionRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$OccurrencesTableOrderingComposer
    extends Composer<_$AppDatabase, $OccurrencesTable> {
  $$OccurrencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get scheduledDateKey => $composableBuilder(
      column: $table.scheduledDateKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get effectiveDateKey => $composableBuilder(
      column: $table.effectiveDateKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountSnapshot => $composableBuilder(
      column: $table.amountSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$RecurringItemsTableOrderingComposer get itemId {
    final $$RecurringItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.recurringItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecurringItemsTableOrderingComposer(
              $db: $db,
              $table: $db.recurringItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$OccurrencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $OccurrencesTable> {
  $$OccurrencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get scheduledDateKey => $composableBuilder(
      column: $table.scheduledDateKey, builder: (column) => column);

  GeneratedColumn<int> get effectiveDateKey => $composableBuilder(
      column: $table.effectiveDateKey, builder: (column) => column);

  GeneratedColumn<int> get amountSnapshot => $composableBuilder(
      column: $table.amountSnapshot, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RecurringItemsTableAnnotationComposer get itemId {
    final $$RecurringItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.recurringItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecurringItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.recurringItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> completionRecordsRefs<T extends Object>(
      Expression<T> Function($$CompletionRecordsTableAnnotationComposer a) f) {
    final $$CompletionRecordsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.completionRecords,
            getReferencedColumn: (t) => t.occurrenceId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$CompletionRecordsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.completionRecords,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$OccurrencesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OccurrencesTable,
    Occurrence,
    $$OccurrencesTableFilterComposer,
    $$OccurrencesTableOrderingComposer,
    $$OccurrencesTableAnnotationComposer,
    $$OccurrencesTableCreateCompanionBuilder,
    $$OccurrencesTableUpdateCompanionBuilder,
    (Occurrence, $$OccurrencesTableReferences),
    Occurrence,
    PrefetchHooks Function({bool itemId, bool completionRecordsRefs})> {
  $$OccurrencesTableTableManager(_$AppDatabase db, $OccurrencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OccurrencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OccurrencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OccurrencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> itemId = const Value.absent(),
            Value<int> scheduledDateKey = const Value.absent(),
            Value<int> effectiveDateKey = const Value.absent(),
            Value<int?> amountSnapshot = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              OccurrencesCompanion(
            id: id,
            itemId: itemId,
            scheduledDateKey: scheduledDateKey,
            effectiveDateKey: effectiveDateKey,
            amountSnapshot: amountSnapshot,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int itemId,
            required int scheduledDateKey,
            required int effectiveDateKey,
            Value<int?> amountSnapshot = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              OccurrencesCompanion.insert(
            id: id,
            itemId: itemId,
            scheduledDateKey: scheduledDateKey,
            effectiveDateKey: effectiveDateKey,
            amountSnapshot: amountSnapshot,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$OccurrencesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {itemId = false, completionRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (completionRecordsRefs) db.completionRecords
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (itemId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.itemId,
                    referencedTable:
                        $$OccurrencesTableReferences._itemIdTable(db),
                    referencedColumn:
                        $$OccurrencesTableReferences._itemIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (completionRecordsRefs)
                    await $_getPrefetchedData<Occurrence, $OccurrencesTable,
                            CompletionRecord>(
                        currentTable: table,
                        referencedTable: $$OccurrencesTableReferences
                            ._completionRecordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$OccurrencesTableReferences(db, table, p0)
                                .completionRecordsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.occurrenceId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$OccurrencesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OccurrencesTable,
    Occurrence,
    $$OccurrencesTableFilterComposer,
    $$OccurrencesTableOrderingComposer,
    $$OccurrencesTableAnnotationComposer,
    $$OccurrencesTableCreateCompanionBuilder,
    $$OccurrencesTableUpdateCompanionBuilder,
    (Occurrence, $$OccurrencesTableReferences),
    Occurrence,
    PrefetchHooks Function({bool itemId, bool completionRecordsRefs})>;
typedef $$CompletionRecordsTableCreateCompanionBuilder
    = CompletionRecordsCompanion Function({
  Value<int> id,
  required int occurrenceId,
  required DateTime completedAt,
  Value<String?> note,
});
typedef $$CompletionRecordsTableUpdateCompanionBuilder
    = CompletionRecordsCompanion Function({
  Value<int> id,
  Value<int> occurrenceId,
  Value<DateTime> completedAt,
  Value<String?> note,
});

final class $$CompletionRecordsTableReferences extends BaseReferences<
    _$AppDatabase, $CompletionRecordsTable, CompletionRecord> {
  $$CompletionRecordsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $OccurrencesTable _occurrenceIdTable(_$AppDatabase db) =>
      db.occurrences.createAlias($_aliasNameGenerator(
          db.completionRecords.occurrenceId, db.occurrences.id));

  $$OccurrencesTableProcessedTableManager get occurrenceId {
    final $_column = $_itemColumn<int>('occurrence_id')!;

    final manager = $$OccurrencesTableTableManager($_db, $_db.occurrences)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_occurrenceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$CompletionRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $CompletionRecordsTable> {
  $$CompletionRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  $$OccurrencesTableFilterComposer get occurrenceId {
    final $$OccurrencesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.occurrenceId,
        referencedTable: $db.occurrences,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OccurrencesTableFilterComposer(
              $db: $db,
              $table: $db.occurrences,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CompletionRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $CompletionRecordsTable> {
  $$CompletionRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  $$OccurrencesTableOrderingComposer get occurrenceId {
    final $$OccurrencesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.occurrenceId,
        referencedTable: $db.occurrences,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OccurrencesTableOrderingComposer(
              $db: $db,
              $table: $db.occurrences,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CompletionRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompletionRecordsTable> {
  $$CompletionRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$OccurrencesTableAnnotationComposer get occurrenceId {
    final $$OccurrencesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.occurrenceId,
        referencedTable: $db.occurrences,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OccurrencesTableAnnotationComposer(
              $db: $db,
              $table: $db.occurrences,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CompletionRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CompletionRecordsTable,
    CompletionRecord,
    $$CompletionRecordsTableFilterComposer,
    $$CompletionRecordsTableOrderingComposer,
    $$CompletionRecordsTableAnnotationComposer,
    $$CompletionRecordsTableCreateCompanionBuilder,
    $$CompletionRecordsTableUpdateCompanionBuilder,
    (CompletionRecord, $$CompletionRecordsTableReferences),
    CompletionRecord,
    PrefetchHooks Function({bool occurrenceId})> {
  $$CompletionRecordsTableTableManager(
      _$AppDatabase db, $CompletionRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompletionRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompletionRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompletionRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> occurrenceId = const Value.absent(),
            Value<DateTime> completedAt = const Value.absent(),
            Value<String?> note = const Value.absent(),
          }) =>
              CompletionRecordsCompanion(
            id: id,
            occurrenceId: occurrenceId,
            completedAt: completedAt,
            note: note,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int occurrenceId,
            required DateTime completedAt,
            Value<String?> note = const Value.absent(),
          }) =>
              CompletionRecordsCompanion.insert(
            id: id,
            occurrenceId: occurrenceId,
            completedAt: completedAt,
            note: note,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CompletionRecordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({occurrenceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (occurrenceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.occurrenceId,
                    referencedTable: $$CompletionRecordsTableReferences
                        ._occurrenceIdTable(db),
                    referencedColumn: $$CompletionRecordsTableReferences
                        ._occurrenceIdTable(db)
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
        ));
}

typedef $$CompletionRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CompletionRecordsTable,
    CompletionRecord,
    $$CompletionRecordsTableFilterComposer,
    $$CompletionRecordsTableOrderingComposer,
    $$CompletionRecordsTableAnnotationComposer,
    $$CompletionRecordsTableCreateCompanionBuilder,
    $$CompletionRecordsTableUpdateCompanionBuilder,
    (CompletionRecord, $$CompletionRecordsTableReferences),
    CompletionRecord,
    PrefetchHooks Function({bool occurrenceId})>;
typedef $$HolidaysTableCreateCompanionBuilder = HolidaysCompanion Function({
  Value<int> dateKey,
  required String name,
  Value<bool> isObserved,
  Value<DateTime> updatedAt,
});
typedef $$HolidaysTableUpdateCompanionBuilder = HolidaysCompanion Function({
  Value<int> dateKey,
  Value<String> name,
  Value<bool> isObserved,
  Value<DateTime> updatedAt,
});

class $$HolidaysTableFilterComposer
    extends Composer<_$AppDatabase, $HolidaysTable> {
  $$HolidaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isObserved => $composableBuilder(
      column: $table.isObserved, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$HolidaysTableOrderingComposer
    extends Composer<_$AppDatabase, $HolidaysTable> {
  $$HolidaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isObserved => $composableBuilder(
      column: $table.isObserved, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$HolidaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $HolidaysTable> {
  $$HolidaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isObserved => $composableBuilder(
      column: $table.isObserved, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$HolidaysTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HolidaysTable,
    Holiday,
    $$HolidaysTableFilterComposer,
    $$HolidaysTableOrderingComposer,
    $$HolidaysTableAnnotationComposer,
    $$HolidaysTableCreateCompanionBuilder,
    $$HolidaysTableUpdateCompanionBuilder,
    (Holiday, BaseReferences<_$AppDatabase, $HolidaysTable, Holiday>),
    Holiday,
    PrefetchHooks Function()> {
  $$HolidaysTableTableManager(_$AppDatabase db, $HolidaysTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HolidaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HolidaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HolidaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> dateKey = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<bool> isObserved = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              HolidaysCompanion(
            dateKey: dateKey,
            name: name,
            isObserved: isObserved,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> dateKey = const Value.absent(),
            required String name,
            Value<bool> isObserved = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              HolidaysCompanion.insert(
            dateKey: dateKey,
            name: name,
            isObserved: isObserved,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HolidaysTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $HolidaysTable,
    Holiday,
    $$HolidaysTableFilterComposer,
    $$HolidaysTableOrderingComposer,
    $$HolidaysTableAnnotationComposer,
    $$HolidaysTableCreateCompanionBuilder,
    $$HolidaysTableUpdateCompanionBuilder,
    (Holiday, BaseReferences<_$AppDatabase, $HolidaysTable, Holiday>),
    Holiday,
    PrefetchHooks Function()>;
typedef $$AppSettingsTableCreateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<int> id,
  Value<int> horizonDays,
  Value<int> defaultNotifyTimeMinutes,
});
typedef $$AppSettingsTableUpdateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<int> id,
  Value<int> horizonDays,
  Value<int> defaultNotifyTimeMinutes,
});

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get horizonDays => $composableBuilder(
      column: $table.horizonDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get defaultNotifyTimeMinutes => $composableBuilder(
      column: $table.defaultNotifyTimeMinutes,
      builder: (column) => ColumnFilters(column));
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get horizonDays => $composableBuilder(
      column: $table.horizonDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get defaultNotifyTimeMinutes => $composableBuilder(
      column: $table.defaultNotifyTimeMinutes,
      builder: (column) => ColumnOrderings(column));
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get horizonDays => $composableBuilder(
      column: $table.horizonDays, builder: (column) => column);

  GeneratedColumn<int> get defaultNotifyTimeMinutes => $composableBuilder(
      column: $table.defaultNotifyTimeMinutes, builder: (column) => column);
}

class $$AppSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
    AppSetting,
    PrefetchHooks Function()> {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> horizonDays = const Value.absent(),
            Value<int> defaultNotifyTimeMinutes = const Value.absent(),
          }) =>
              AppSettingsCompanion(
            id: id,
            horizonDays: horizonDays,
            defaultNotifyTimeMinutes: defaultNotifyTimeMinutes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> horizonDays = const Value.absent(),
            Value<int> defaultNotifyTimeMinutes = const Value.absent(),
          }) =>
              AppSettingsCompanion.insert(
            id: id,
            horizonDays: horizonDays,
            defaultNotifyTimeMinutes: defaultNotifyTimeMinutes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppSettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
    AppSetting,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RecurringItemsTableTableManager get recurringItems =>
      $$RecurringItemsTableTableManager(_db, _db.recurringItems);
  $$OccurrencesTableTableManager get occurrences =>
      $$OccurrencesTableTableManager(_db, _db.occurrences);
  $$CompletionRecordsTableTableManager get completionRecords =>
      $$CompletionRecordsTableTableManager(_db, _db.completionRecords);
  $$HolidaysTableTableManager get holidays =>
      $$HolidaysTableTableManager(_db, _db.holidays);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}

mixin _$RecurringItemsDaoMixin on DatabaseAccessor<AppDatabase> {
  $RecurringItemsTable get recurringItems => attachedDatabase.recurringItems;
  RecurringItemsDaoManager get managers => RecurringItemsDaoManager(this);
}

class RecurringItemsDaoManager {
  final _$RecurringItemsDaoMixin _db;
  RecurringItemsDaoManager(this._db);
  $$RecurringItemsTableTableManager get recurringItems =>
      $$RecurringItemsTableTableManager(
          _db.attachedDatabase, _db.recurringItems);
}

mixin _$OccurrencesDaoMixin on DatabaseAccessor<AppDatabase> {
  $RecurringItemsTable get recurringItems => attachedDatabase.recurringItems;
  $OccurrencesTable get occurrences => attachedDatabase.occurrences;
  OccurrencesDaoManager get managers => OccurrencesDaoManager(this);
}

class OccurrencesDaoManager {
  final _$OccurrencesDaoMixin _db;
  OccurrencesDaoManager(this._db);
  $$RecurringItemsTableTableManager get recurringItems =>
      $$RecurringItemsTableTableManager(
          _db.attachedDatabase, _db.recurringItems);
  $$OccurrencesTableTableManager get occurrences =>
      $$OccurrencesTableTableManager(_db.attachedDatabase, _db.occurrences);
}

mixin _$SettingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $AppSettingsTable get appSettings => attachedDatabase.appSettings;
  SettingsDaoManager get managers => SettingsDaoManager(this);
}

class SettingsDaoManager {
  final _$SettingsDaoMixin _db;
  SettingsDaoManager(this._db);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db.attachedDatabase, _db.appSettings);
}
