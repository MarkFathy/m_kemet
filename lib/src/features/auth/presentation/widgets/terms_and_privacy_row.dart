import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:material_ui/material_ui.dart';

class TermsAndPrivacyRow extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const TermsAndPrivacyRow({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Checkbox(
        value: value,
        activeColor: context.colors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        onChanged: onChanged,
      ),
      Expanded(
        child: GestureDetector(
          onTap: () async {
            final result = await Go.toNamed(NamedRoutes.termsAndConditions);
            if (result == true) {
              onChanged(true);
            }
          },
          child: Text.rich(
            TextSpan(
              text: S.of(context).agreeToTermsPrefix,
              style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400),
              children: [
                TextSpan(
                  text: S.of(context).termsAndConditions,
                  style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
