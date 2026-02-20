/// item_editor_page.dart
/// ------------------------------------------------------------
/// 정기 항목 등록/편집 화면입니다.
///
/// 학습 포인트:
/// - `ItemDraft`로 폼 입력을 도메인 입력 모델에 명시적으로 매핑
/// - 주기 타입에 따라 필요한 필드(요일/일자/월)를 조건부 노출
/// - 저장 후 repository가 occurrence 재생성까지 책임지도록 분리
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/time/date_only.dart';
import '../../../data/local/db/app_database.dart';
import '../../../domain/schedule/business_day_adjuster.dart';
import '../../../domain/schedule/recurrence_rule.dart';
import '../../schedule/application/schedule_providers.dart';
import '../../schedule/application/schedule_repository.dart';
import '../../schedule/domain/item_schedule_options.dart';

enum ItemEditorMode {
  create,
  edit,
}

class ItemEditorPage extends ConsumerStatefulWidget {
  const ItemEditorPage({
    super.key,
    required this.mode,
    this.editItemId,
  });

  final ItemEditorMode mode;
  final String? editItemId;

  @override
  ConsumerState<ItemEditorPage> createState() => _ItemEditorPageState();
}

class _ItemEditorPageState extends ConsumerState<ItemEditorPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _memoController = TextEditingController();
  final _amountController = TextEditingController();

  ItemTemplateType _template = ItemTemplateType.utility;
  CashflowDirection _direction = CashflowDirection.expense;
  RecurrenceFrequency _frequency = RecurrenceFrequency.monthly;
  BusinessDayAdjustment _adjustment = BusinessDayAdjustment.none;
  DateTime _anchorDate = dateOnly(DateTime.now());
  int _notifyTimeMinutes = 540;
  List<int> _notifyOffsets = const [7, 1, 0];
  bool _isActive = true;

  int? _weekday;
  int? _dayOfMonth;
  int? _monthOfYear;
  int? _editId;
  bool _loading = false;
  bool _bootstrapped = false;

  @override
  void initState() {
    super.initState();
    _weekday = DateTime.now().weekday;
    _dayOfMonth = DateTime.now().day;
    _monthOfYear = DateTime.now().month;
    Future.microtask(_loadForEditIfNeeded);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _memoController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _loadForEditIfNeeded() async {
    if (_bootstrapped) return;
    _bootstrapped = true;

    if (widget.mode != ItemEditorMode.edit) return;
    final id = int.tryParse(widget.editItemId ?? '');
    if (id == null) return;

    setState(() => _loading = true);
    final repo = ref.read(scheduleRepositoryProvider);
    final row = await repo.getItemById(id);
    if (!mounted) return;

    if (row != null) {
      _editId = row.id;
      _nameController.text = row.name;
      _amountController.text = row.amount?.toString() ?? '';
      _template = row.template;
      _direction = row.direction;
      _frequency = row.frequency;
      _weekday = row.weekday;
      _dayOfMonth = row.dayOfMonth;
      _monthOfYear = row.monthOfYear;
      _anchorDate = dateFromKey(row.anchorDateKey);
      final parsed = parseMemoWithOptions(row.memo);
      _memoController.text = parsed.userMemo;
      _adjustment = parsed.options.weekendPolicy;
      _notifyOffsets = parsed.options.notifyOffsets;
      _notifyTimeMinutes = row.notifyTimeMinutes;
      _isActive = row.isActive;
    }
    setState(() => _loading = false);
  }

  Future<void> _pickAnchorDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _anchorDate,
      firstDate: DateTime(2000, 1, 1),
      lastDate: DateTime(2100, 12, 31),
    );
    if (picked == null) return;
    setState(() {
      _anchorDate = dateOnly(picked);
      _weekday = picked.weekday;
      _dayOfMonth = picked.day;
      _monthOfYear = picked.month;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(scheduleRepositoryProvider);

    final parsedAmount = int.tryParse(_amountController.text.trim());
    final draft = ItemDraft(
      name: _nameController.text.trim(),
      memo: _memoController.text.trim(),
      template: _template,
      direction: _direction,
      amount: parsedAmount,
      frequency: _frequency,
      weekday: _needsWeekday(_frequency) ? (_weekday ?? _anchorDate.weekday) : null,
      dayOfMonth: _needsDayOfMonth(_frequency) ? (_dayOfMonth ?? _anchorDate.day) : null,
      monthOfYear: _frequency == RecurrenceFrequency.yearly ? (_monthOfYear ?? _anchorDate.month) : null,
      anchorDate: _anchorDate,
      weekendPolicy: _adjustment,
      notifyOffsets: _notifyOffsets,
      notifyTimeMinutes: _notifyTimeMinutes,
      isActive: _isActive,
    );

    setState(() => _loading = true);
    try {
      await repo.saveItem(draft: draft, editItemId: _editId);
      ref.invalidate(activeItemsProvider);
      ref.invalidate(upcomingOccurrencesProvider);
      ref.invalidate(calendarMonthOccurrencesProvider);
      ref.invalidate(dashboardSummaryProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('저장 실패: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.mode == ItemEditorMode.create ? 'Add Item' : 'Edit Item';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: '이름 *',
                      hintText: '예: 전기요금',
                    ),
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return '이름을 입력해 주세요.';
                      if (v.length > 60) return '이름은 60자 이하로 입력해 주세요.';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _memoController,
                    decoration: const InputDecoration(labelText: '메모'),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<ItemTemplateType>(
                          initialValue: _template,
                          decoration: const InputDecoration(labelText: '템플릿'),
                          items: ItemTemplateType.values
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(_templateLabel(e)),
                                ),
                              )
                              .toList(growable: false),
                          onChanged: (value) {
                            if (value != null) setState(() => _template = value);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<CashflowDirection>(
                          initialValue: _direction,
                          decoration: const InputDecoration(labelText: '분류'),
                          items: CashflowDirection.values
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e == CashflowDirection.expense ? '지출' : '입금'),
                                ),
                              )
                              .toList(growable: false),
                          onChanged: (value) {
                            if (value != null) setState(() => _direction = value);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _amountController,
                    decoration: const InputDecoration(labelText: '금액(원, 선택)'),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return null;
                      final parsed = int.tryParse(v);
                      if (parsed == null || parsed < 0) return '0 이상의 정수를 입력해 주세요.';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<RecurrenceFrequency>(
                    initialValue: _frequency,
                    decoration: const InputDecoration(labelText: '주기'),
                    items: RecurrenceFrequency.values
                        .map(
                          (e) => DropdownMenuItem(
                            value: e,
                            child: Text(_frequencyLabel(e)),
                          ),
                        )
                        .toList(growable: false),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _frequency = value;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      title: const Text('기준일'),
                      subtitle: Text(_formatDate(_anchorDate)),
                      trailing: const Icon(Icons.calendar_month),
                      onTap: _pickAnchorDate,
                    ),
                  ),
                  if (_needsWeekday(_frequency))
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: DropdownButtonFormField<int>(
                        initialValue: _weekday,
                        decoration: const InputDecoration(labelText: '요일'),
                        items: const [
                          DropdownMenuItem(value: 1, child: Text('월')),
                          DropdownMenuItem(value: 2, child: Text('화')),
                          DropdownMenuItem(value: 3, child: Text('수')),
                          DropdownMenuItem(value: 4, child: Text('목')),
                          DropdownMenuItem(value: 5, child: Text('금')),
                          DropdownMenuItem(value: 6, child: Text('토')),
                          DropdownMenuItem(value: 7, child: Text('일')),
                        ],
                        onChanged: (value) => setState(() => _weekday = value),
                      ),
                    ),
                  if (_needsDayOfMonth(_frequency))
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: DropdownButtonFormField<int>(
                        initialValue: _dayOfMonth ?? _anchorDate.day,
                        decoration: const InputDecoration(labelText: '매월 N일'),
                        items: List.generate(
                          31,
                          (i) => DropdownMenuItem(
                            value: i + 1,
                            child: Text('${i + 1}일'),
                          ),
                        ),
                        onChanged: (value) => setState(() => _dayOfMonth = value),
                      ),
                    ),
                  if (_frequency == RecurrenceFrequency.yearly)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: DropdownButtonFormField<int>(
                        initialValue: _monthOfYear ?? _anchorDate.month,
                        decoration: const InputDecoration(labelText: '매년 월'),
                        items: List.generate(
                          12,
                          (i) => DropdownMenuItem(
                            value: i + 1,
                            child: Text('${i + 1}월'),
                          ),
                        ),
                        onChanged: (value) => setState(() => _monthOfYear = value),
                      ),
                    ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<BusinessDayAdjustment>(
                    initialValue: _adjustment,
                    decoration: const InputDecoration(labelText: '주말 보정'),
                    items: const [
                      DropdownMenuItem(
                        value: BusinessDayAdjustment.none,
                        child: Text('보정 없음'),
                      ),
                      DropdownMenuItem(
                        value: BusinessDayAdjustment.previousBusinessDay,
                        child: Text('주말이면 전 영업일'),
                      ),
                      DropdownMenuItem(
                        value: BusinessDayAdjustment.nextBusinessDay,
                        child: Text('주말이면 다음 영업일'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => _adjustment = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  _NotifyOffsetsEditor(
                    value: _notifyOffsets,
                    onChanged: (value) => setState(() => _notifyOffsets = value),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: _notifyTimeMinutes,
                    decoration: const InputDecoration(labelText: '알림 시각'),
                    items: List.generate(
                      24,
                      (hour) => DropdownMenuItem(
                        value: hour * 60,
                        child: Text('${hour.toString().padLeft(2, '0')}:00'),
                      ),
                    ),
                    onChanged: (value) {
                      if (value != null) setState(() => _notifyTimeMinutes = value);
                    },
                  ),
                  SwitchListTile(
                    value: _isActive,
                    onChanged: (value) => setState(() => _isActive = value),
                    title: const Text('활성 상태'),
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.save),
                    label: const Text('저장'),
                  ),
                ],
              ),
            ),
    );
  }
}

class _NotifyOffsetsEditor extends StatelessWidget {
  const _NotifyOffsetsEditor({
    required this.value,
    required this.onChanged,
  });

  final List<int> value;
  final ValueChanged<List<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    const candidates = [7, 3, 1, 0];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '알림 시점',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: candidates
                  .map(
                    (day) => FilterChip(
                      label: Text(day == 0 ? '당일' : '$day일 전'),
                      selected: value.contains(day),
                      onSelected: (selected) {
                        final next = value.toSet();
                        if (selected) {
                          next.add(day);
                        } else {
                          next.remove(day);
                        }
                        final sorted = next.toList()..sort((a, b) => b.compareTo(a));
                        onChanged(sorted);
                      },
                    ),
                  )
                  .toList(growable: false),
            ),
          ],
        ),
      ),
    );
  }
}

bool _needsWeekday(RecurrenceFrequency frequency) {
  return frequency == RecurrenceFrequency.weekly ||
      frequency == RecurrenceFrequency.biweekly;
}

bool _needsDayOfMonth(RecurrenceFrequency frequency) {
  return frequency == RecurrenceFrequency.monthly ||
      frequency == RecurrenceFrequency.bimonthly ||
      frequency == RecurrenceFrequency.yearly;
}

String _templateLabel(ItemTemplateType template) {
  switch (template) {
    case ItemTemplateType.utility:
      return '공과금';
    case ItemTemplateType.autoTransfer:
      return '자동이체';
    case ItemTemplateType.cardPayment:
      return '카드 결제일';
    case ItemTemplateType.salary:
      return '월급/정기입금';
    case ItemTemplateType.subscription:
      return '구독';
    case ItemTemplateType.loanInterest:
      return '대출이자';
    case ItemTemplateType.insurance:
      return '보험료';
    case ItemTemplateType.other:
      return '기타';
  }
}

String _frequencyLabel(RecurrenceFrequency frequency) {
  switch (frequency) {
    case RecurrenceFrequency.weekly:
      return '매주';
    case RecurrenceFrequency.biweekly:
      return '격주';
    case RecurrenceFrequency.monthly:
      return '매월';
    case RecurrenceFrequency.bimonthly:
      return '격월';
    case RecurrenceFrequency.yearly:
      return '매년';
  }
}

String _formatDate(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}
