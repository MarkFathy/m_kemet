import 'package:m_kemet/core/theme/app_sizes.dart';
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

        final baseDecoration = BoxDecoration(
          color: colors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppCircular.r8),
          border: Border.all(color: colors.outline),
        );

        final themes = PinThemes(
          base: PinTheme(
            width: pinWidth,
            height: 56,
            textStyle: theme.textTheme.headlineSmall,
            decoration: baseDecoration,
          ),
          focused: PinTheme(
            decoration: baseDecoration.copyWith(
              border: Border.all(color: colors.primary, width: 1.5),
            ),
          ),
          filled: PinTheme(
            decoration: baseDecoration.copyWith(
              border: Border.all(color: colors.primary),
            ),
          ),
          error: PinTheme(
            decoration: baseDecoration.copyWith(
              border: Border.all(color: colors.error, width: 1.5),
            ),
          ),
        );

        final layout = PinLayout(
          mainAxisAlignment: mainAxisAlignment,
          textDirection: TextDirection.ltr,
        );
        final inputMode =
            readOnly ? PinInputMode.readOnly : PinInputMode.editable;
        final cursor = PinCursor.blinking(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              width: 2,
              height: 22,
              color: colors.primary,
            ),
          ),
        );

        if (validator != null) {
          return PinputFormField(
            length: length,
            controller: controller,
            focusNode: focusNode,
            autofocus: autofocus,
            inputMode: inputMode,
            layout: layout,
            theme: themes,
            cursor: cursor,
            validator: validator,
            forceErrorText: errorText,
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            onChanged: onChanged,
            onCompleted: onCompleted,
          );
        }

        return Pinput(
          length: length,
          controller: controller,
          focusNode: focusNode,
          autofocus: autofocus,
          inputMode: inputMode,
          layout: layout,
          theme: themes,
          cursor: cursor,
          validationState: errorText != null
              ? PinValidationState.invalid(errorText)
              : const PinValidationState.idle(),
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          onChanged: onChanged,
          onCompleted: onCompleted,
        );
      },
    );
  }
}
