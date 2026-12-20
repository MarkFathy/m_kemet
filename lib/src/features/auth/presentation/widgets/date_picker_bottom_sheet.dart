import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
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
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: Colors.white,
    builder: (context) =>
        DatePickerBottomSheet(initialDate: initialDate, onConfirm: onConfirm),
  );

  @override
  Widget build(BuildContext context) {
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
      child: Container(
        height: sheetHeight,
        color: Colors.white,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: AppColors.borderGrey),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      S.of(context).skip,
                      style: context.textTheme.titleSmall?.copyWith(color: context.colors.onSurfaceVariant),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      S.of(context).dateOfBirthLabel,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      onConfirm(tempPickedDate);
                      Navigator.pop(context);
                    },
                    child: Text(
                      S.of(context).continueAction,
                      style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoTheme(
                data: const CupertinoThemeData(
                  brightness: Brightness.light,
                  primaryColor: AppColors.darkNavy,
                  textTheme: CupertinoTextThemeData(
                    dateTimePickerTextStyle: TextStyle(
                      color: AppColors.darkNavy,
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                    pickerTextStyle: TextStyle(
                      color: AppColors.darkNavy,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Cairo',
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
    );
  }
}
