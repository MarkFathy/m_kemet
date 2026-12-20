import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

/// A customizable and styled 6-digit (or N-digit) PIN / OTP input widget
class CustomPinInput extends StatelessWidget {
  final int length;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final void Function(String)? onCompleted;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final String? errorText;
  final bool autofocus;
  final bool readOnly;
  final MainAxisAlignment mainAxisAlignment;

  const CustomPinInput({
    super.key,
    this.length = 6,
    this.controller,
    this.focusNode,
    this.onCompleted,
    this.onChanged,
    this.validator,
    this.errorText,
    this.autofocus = true,
    this.readOnly = false,
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width - 40;
        final spacing = length > 1 ? (length - 1) * 8.0 : 0.0;
        final pinWidth = ((availableWidth - spacing) / length).clamp(
          36.0,
          52.0,
        );

        final defaultPinTheme = PinTheme(
          width: pinWidth,
          height: 56,
          textStyle: theme.textTheme.titleLarge?.copyWith(fontSize: 22),
          decoration: BoxDecoration(
            color: colors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppCircular.r8),
            border: Border.all(color: colors.outline),
          ),
        );

        final focusedPinTheme = defaultPinTheme.copyWith(
          decoration: defaultPinTheme.decoration?.copyWith(
            border: Border.all(color: colors.primary, width: 1.5),
          ),
        );

        final submittedPinTheme = defaultPinTheme.copyWith(
          decoration: defaultPinTheme.decoration?.copyWith(
            color: colors.surfaceContainer,
            border: Border.all(color: colors.primary),
          ),
        );

        final errorPinTheme = defaultPinTheme.copyWith(
          decoration: defaultPinTheme.decoration?.copyWith(
            border: Border.all(color: colors.error, width: 1.5),
          ),
        );

        return Directionality(
          textDirection: TextDirection.ltr,
          child: Pinput(
            length: length,
            controller: controller,
            focusNode: focusNode,
            autofocus: autofocus,
            readOnly: readOnly,
            mainAxisAlignment: mainAxisAlignment,
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            defaultPinTheme: defaultPinTheme,
            focusedPinTheme: focusedPinTheme,
            submittedPinTheme: submittedPinTheme,
            errorPinTheme: errorPinTheme,
            validator: validator,
            errorText: errorText,
            cursor: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  width: 2,
                  height: 22,
                  color: colors.primary,
                ),
              ],
            ),
            onChanged: onChanged,
            onCompleted: onCompleted,
          ),
        );
      },
    );
  }
}
