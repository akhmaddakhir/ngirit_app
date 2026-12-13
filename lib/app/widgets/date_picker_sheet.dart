import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../theme/theme.dart';

class DatePickerSheet extends StatefulWidget {
  const DatePickerSheet({
    super.key,
    required this.title,
    required this.initialDate,
    required this.minimumDate,
    required this.maximumDate,
  });

  final String title;
  final DateTime initialDate;
  final DateTime minimumDate;
  final DateTime maximumDate;

  static Future<DateTime?> show(
    BuildContext context, {
    required DateTime initialDate,
    required DateTime minimumDate,
    required DateTime maximumDate,
    String title = 'Pilih Tanggal',
  }) {
    return showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DatePickerSheet(
        title: title,
        initialDate: initialDate,
        minimumDate: minimumDate,
        maximumDate: maximumDate,
      ),
    );
  }

  @override
  State<DatePickerSheet> createState() => _DatePickerSheetState();
}

class _DatePickerSheetState extends State<DatePickerSheet> {
  static const _monthNames = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  static const _shortMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  static const _weekdays = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

  late DateTime _minDate;
  late DateTime _maxDate;
  late DateTime _selectedDate;
  late DateTime _displayedMonth;

  @override
  void initState() {
    super.initState();
    _minDate = _dateOnly(widget.minimumDate);
    _maxDate = _dateOnly(widget.maximumDate);
    final initial = _dateOnly(widget.initialDate);
    _selectedDate = initial.isBefore(_minDate) ? _minDate : initial;
    _displayedMonth = DateTime(_selectedDate.year, _selectedDate.month);
  }

  DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  bool get _canGoPrevMonth =>
      _displayedMonth.year > _minDate.year ||
      (_displayedMonth.year == _minDate.year &&
          _displayedMonth.month > _minDate.month);

  bool get _canGoNextMonth =>
      _displayedMonth.year < _maxDate.year ||
      (_displayedMonth.year == _maxDate.year &&
          _displayedMonth.month < _maxDate.month);

  int get _durationDays => _selectedDate.difference(_minDate).inDays + 1;

  String get _selectedSummary =>
      '${_selectedDate.day} ${_shortMonths[_selectedDate.month - 1]} ${_selectedDate.year} · $_durationDays hari';

  void _changeMonth(int delta) {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month + delta,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final daysInMonth = DateTime(
      _displayedMonth.year,
      _displayedMonth.month + 1,
      0,
    ).day;
    final leadingEmpty = firstDay.weekday - 1;
    final totalCells = ((leadingEmpty + daysInMonth) / 7).ceil() * 7;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: AppTypography.titleLarge.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _selectedSummary,
                    style: AppTypography.labelMedium.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                      fontFeatures: AppTypography.tabularNumbers,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Text(
                  '${_monthNames[_displayedMonth.month - 1]} ${_displayedMonth.year}',
                  style: AppTypography.titleMedium,
                ),
                const Spacer(),
                _MonthNavButton(
                  icon: IconsaxPlusLinear.arrow_right_3,
                  flipHorizontal: true,
                  enabled: _canGoPrevMonth,
                  onTap: () => _changeMonth(-1),
                ),
                const SizedBox(width: AppSpacing.xs),
                _MonthNavButton(
                  icon: IconsaxPlusLinear.arrow_right_3,
                  enabled: _canGoNextMonth,
                  onTap: () => _changeMonth(1),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: _weekdays
                  .map(
                    (day) => Expanded(
                      child: Text(
                        day,
                        textAlign: TextAlign.center,
                        style: AppTypography.caption.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: AppSpacing.xs),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: totalCells,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 6,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (context, index) {
                final dayNumber = index - leadingEmpty + 1;
                if (dayNumber < 1 || dayNumber > daysInMonth) {
                  return const SizedBox.shrink();
                }

                final date = DateTime(
                  _displayedMonth.year,
                  _displayedMonth.month,
                  dayNumber,
                );
                final isDisabled =
                    date.isBefore(_minDate) || date.isAfter(_maxDate);
                final isSelected = date == _selectedDate;
                final isToday = date == _minDate;
                final hasRange = _selectedDate.isAfter(_minDate);
                final isInRange =
                    date.isAfter(_minDate) && date.isBefore(_selectedDate);
                final col = index % 7;

                final showLeftStrip =
                    hasRange && (isInRange || isSelected) && col > 0;
                final showRightStrip =
                    hasRange && (isInRange || isToday) && col < 6;

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: isDisabled
                      ? null
                      : () => setState(() => _selectedDate = date),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (isInRange || (hasRange && (isToday || isSelected)))
                        SizedBox(
                          height: 36,
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:
                                        showLeftStrip || (isInRange && col == 0)
                                        ? AppColors.primarySoft
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.horizontal(
                                      left: Radius.circular(col == 0 ? 18 : 0),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:
                                        showRightStrip ||
                                            (isInRange && col == 6)
                                        ? AppColors.primarySoft
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(col == 6 ? 18 : 0),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? AppColors.textPrimary
                              : isToday
                              ? AppColors.primarySoft
                              : Colors.transparent,
                        ),
                        child: Center(
                          child: Text(
                            '$dayNumber',
                            style: AppTypography.bodyLarge.copyWith(
                              fontSize: 15,
                              fontFeatures: AppTypography.tabularNumbers,
                              fontWeight: isSelected || isToday
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isSelected
                                  ? AppColors.textOnPrimary
                                  : isDisabled
                                  ? AppColors.textTertiary.withValues(
                                      alpha: 0.45,
                                    )
                                  : isToday
                                  ? AppColors.primary
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(_selectedDate),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.textPrimary,
                  foregroundColor: AppColors.textOnPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  ),
                ),
                child: const Text('Pilih'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthNavButton extends StatelessWidget {
  const _MonthNavButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
    this.flipHorizontal = false,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  final bool flipHorizontal;

  @override
  Widget build(BuildContext context) {
    final iconColor = enabled
        ? AppColors.textPrimary
        : AppColors.textTertiary.withValues(alpha: 0.4);
    final glyph = Icon(
      icon,
      size: 16,
      color: iconColor,
      shadows: AppSpacing.boldIconStroke(iconColor),
    );

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.background,
        ),
        child: Center(
          child: flipHorizontal
              ? Transform.flip(flipX: true, child: glyph)
              : glyph,
        ),
      ),
    );
  }
}
