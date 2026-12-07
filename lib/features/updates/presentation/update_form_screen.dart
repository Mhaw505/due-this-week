import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../core/widgets/app_filter_chip.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/responsive_center.dart';
import '../../auth/presentation/session_provider.dart';
import '../domain/class_update.dart';
import '../domain/update_validators.dart';
import 'updates_providers.dart';

/// Screen 4 in design/index.html. One form for both Add and Edit.
class UpdateFormScreen extends ConsumerWidget {
  const UpdateFormScreen({super.key, this.updateId});

  /// null = add a new update, otherwise edit this one.
  final String? updateId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isEdit = updateId != null;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: Text(isEdit ? AppStrings.editUpdate : AppStrings.addUpdate),
        actions: [
          IconButton(
            onPressed: () => context.pop(),
            tooltip: AppStrings.close,
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveCenter(
          maxWidth: 560,
          child: _buildBody(context, ref),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    final subjects = ref.watch(subjectsProvider);

    if (session == null) {
      return EmptyState(
        title: AppStrings.guestSheetTitle,
        message: AppStrings.guestSheetMessage,
        actionLabel: AppStrings.signIn,
        onAction: () => context.go(AppRoutes.signIn),
      );
    }

    return subjects.when(
      loading: () => const SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: ListSkeleton(count: 4),
      ),
      error: (error, stack) => ErrorState(
        message: AppStrings.errorTitle,
        retryLabel: AppStrings.tryAgain,
        onRetry: () => ref.invalidate(subjectsProvider),
      ),
      data: (names) {
        if (updateId == null) return _UpdateForm(subjects: names);

        final updates = ref.watch(updatesStreamProvider);
        return updates.when(
          loading: () => const SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: ListSkeleton(count: 4),
          ),
          error: (error, stack) => ErrorState(
            message: AppStrings.errorTitle,
            retryLabel: AppStrings.tryAgain,
            onRetry: () => ref.invalidate(updatesStreamProvider),
          ),
          data: (list) {
            for (final update in list) {
              if (update.id != updateId) continue;
              if (update.addedByUid != session.uid) {
                return const EmptyState(
                  title: AppStrings.notOwnerTitle,
                  message: AppStrings.notOwnerMessage,
                );
              }
              return _UpdateForm(subjects: names, initial: update);
            }
            return EmptyState(
              title: AppStrings.notAvailableTitle,
              message: AppStrings.notAvailableMessage,
              actionLabel: AppStrings.backToPlanner,
              onAction: () => context.go(AppRoutes.planner),
            );
          },
        );
      },
    );
  }
}

class _UpdateForm extends ConsumerStatefulWidget {
  const _UpdateForm({required this.subjects, this.initial});

  final List<String> subjects;
  final ClassUpdate? initial;

  @override
  ConsumerState<_UpdateForm> createState() => _UpdateFormState();
}

class _UpdateFormState extends ConsumerState<_UpdateForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _subject;
  late final TextEditingController _date;
  late final TextEditingController _time;
  late final TextEditingController _details;
  late final TextEditingController _source;

  UpdateType? _type;
  DateTime? _dueDate;
  TimeOfDay? _dueTime;
  bool _submitted = false;
  bool _typeMissing = false;
  bool _saving = false;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _title = TextEditingController(text: initial?.title);
    _subject = TextEditingController(text: initial?.subject);
    _details = TextEditingController(text: initial?.details);
    _source = TextEditingController(text: initial?.source);
    _type = initial?.type;
    if (initial != null) {
      _dueDate = DateHelpers.dateOnly(initial.dueDate);
      _dueTime = TimeOfDay(
        hour: initial.dueDate.hour,
        minute: initial.dueDate.minute,
      );
    }
    _date = TextEditingController(
      text: _dueDate == null ? '' : DateHelpers.pickerDate(_dueDate!),
    );
    _time = TextEditingController(
      text: initial == null ? '' : DateHelpers.time(initial.dueDate),
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _subject.dispose();
    _date.dispose();
    _time.dispose();
    _details.dispose();
    _source.dispose();
    super.dispose();
  }

  Future<void> _pickSubject() async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            for (final name in widget.subjects)
              ListTile(
                title: Text(name),
                trailing: name == _subject.text ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(sheetContext, name),
              ),
          ],
        ),
      ),
    );
    if (picked != null) setState(() => _subject.text = picked);
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(DateTime.now().year + 2, 12, 31),
    );
    if (picked == null) return;
    setState(() {
      _dueDate = picked;
      _date.text = DateHelpers.pickerDate(picked);
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _dueTime ?? const TimeOfDay(hour: 23, minute: 59),
    );
    if (picked == null) return;
    setState(() {
      _dueTime = picked;
      _time.text = DateHelpers.time(
        DateTime(2000, 1, 1, picked.hour, picked.minute),
      );
    });
  }

  String? _emptyToNull(String text) => text.trim().isEmpty ? null : text.trim();

  Future<void> _save() async {
    setState(() {
      _submitted = true;
      _typeMissing = _type == null;
    });
    final fieldsValid = _formKey.currentState?.validate() ?? false;
    final user = ref.read(sessionProvider);
    if (!fieldsValid || _type == null || user == null) return;

    final date = _dueDate!;
    final time = _dueTime!;
    final existing = widget.initial;
    final update = ClassUpdate(
      id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: _title.text.trim(),
      subject: _subject.text.trim(),
      type: _type!,
      dueDate: DateTime(date.year, date.month, date.day, time.hour, time.minute),
      details: _emptyToNull(_details.text),
      source: _emptyToNull(_source.text),
      addedByUid: existing?.addedByUid ?? user.uid,
      addedByName: existing?.addedByName ?? user.name,
      createdAt: existing?.createdAt ?? DateTime.now(),
    );

    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(updatesRepositoryProvider).saveUpdate(update);
      if (!mounted) return;
      context.pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(_isEdit ? AppStrings.updateSaved : AppStrings.updateAdded),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text(AppStrings.saveFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Form(
              key: _formKey,
              autovalidateMode: _submitted
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.disabled,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    label: AppStrings.titleLabel,
                    hint: AppStrings.titleHint,
                    controller: _title,
                    validator: UpdateValidators.title,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 14),
                  AppTextField(
                    label: AppStrings.subjectLabel,
                    hint: AppStrings.subjectHint,
                    controller: _subject,
                    readOnly: true,
                    onTap: _pickSubject,
                    validator: UpdateValidators.subject,
                    suffix: const Icon(Icons.keyboard_arrow_down),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    AppStrings.typeLabel,
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final type in UpdateType.values)
                        AppFilterChip(
                          label: type.label,
                          selected: _type == type,
                          onTap: () => setState(() {
                            _type = type;
                            _typeMissing = false;
                          }),
                        ),
                    ],
                  ),
                  if (_typeMissing && _type == null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        AppStrings.typeRequired,
                        style: textTheme.bodySmall?.copyWith(color: AppColors.error),
                      ),
                    ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 13,
                        child: AppTextField(
                          label: AppStrings.dueDateLabel,
                          hint: AppStrings.dueDateHint,
                          controller: _date,
                          readOnly: true,
                          onTap: _pickDate,
                          validator: UpdateValidators.dueDate,
                          suffix: const Icon(Icons.calendar_today_outlined),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 10,
                        child: AppTextField(
                          label: AppStrings.dueTimeLabel,
                          hint: AppStrings.dueTimeHint,
                          controller: _time,
                          readOnly: true,
                          onTap: _pickTime,
                          validator: UpdateValidators.dueTime,
                          suffix: const Icon(Icons.schedule),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  AppTextField(
                    label: AppStrings.detailsFieldLabel,
                    hint: AppStrings.detailsHint,
                    controller: _details,
                    maxLines: 4,
                    keyboardType: TextInputType.multiline,
                    validator: UpdateValidators.details,
                  ),
                  const SizedBox(height: 14),
                  AppTextField(
                    label: AppStrings.sourceFieldLabel,
                    hint: AppStrings.sourceHint,
                    controller: _source,
                    validator: UpdateValidators.source,
                    textInputAction: TextInputAction.done,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final suggestion in AppStrings.sourceSuggestions)
                        AppFilterChip(
                          label: suggestion,
                          selected: _source.text == suggestion,
                          onTap: () => setState(() => _source.text = suggestion),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.background,
                    ),
                  )
                : const Text(AppStrings.saveUpdate),
          ),
        ),
      ],
    );
  }
}
