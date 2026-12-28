import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class DatePickerBottomSheet extends StatelessWidget {
  final DateTime? initialDate;
  final ValueChanged<DateTime> onConfirm;

  const DatePickerBottomSheet({
    required this.onConfirm,
    super.key,
    this.initialDate,
  });

  static Future<void> show(
    BuildContext context, {
    required ValueChanged<DateTime> onConfirm,
    DateTime? initialDate,
  }) => showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppCircular.r20),
      ),
    ),
    backgroundColor: context.colors.surfaceContainerLowest,
    builder: (context) =>
        DatePickerBottomSheet(initialDate: initialDate, onConfirm: onConfirm),
  );

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final now = DateTime.now();
    final maxDate = DateTime(now.year - 14, now.month, now.day);
    final defaultDate = DateTime(1996);
    var tempPickedDate = initialDate ?? defaultDate;

    if (tempPickedDate.isAfter(maxDate)) {
      tempPickedDate = maxDate;
    }

    final sheetHeight = (MediaQuery.sizeOf(context).height * 0.45).clamp(
      240.0,
      340.0,
    );

    return SafeArea(
      top: false,
      child: SizedBox(
        height: sheetHeight,
        child: ColoredBox(
          color: context.colors.surfaceContainerLowest,
          child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: context.colors.surfaceContainerLowest,
                border: Border(
                  bottom: BorderSide(color: context.colors.outline),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      s.skip,
                      style: context.textTheme.titleSmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      s.dateOfBirthLabel,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      onConfirm(tempPickedDate);
                      Navigator.pop(context);
                    },
                    child: Text(
                      s.continueAction,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoTheme(
                data: CupertinoThemeData(
                  brightness: Brightness.light,
                  primaryColor: context.colors.primary,
                  textTheme: CupertinoTextThemeData(
                    dateTimePickerTextStyle: context.textTheme.titleLarge
                        ?.copyWith(
                          color: context.colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                    pickerTextStyle: context.textTheme.titleMedium?.copyWith(
                      color: context.colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: tempPickedDate,
                  minimumYear: 1950,
                  maximumYear: now.year - 14,
                  onDateTimeChanged: (newDate) {
                    tempPickedDate = newDate.isAfter(maxDate)
                        ? maxDate
                        : newDate;
                  },
                ),
              ),
            ),
          ],
          ),
        ),
      ),
    );
  }
}
