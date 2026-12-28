import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/buttons/language_switcher_button.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ProfileSetupHeader extends StatelessWidget {
  final VoidCallback onLogoutTap;

  const ProfileSetupHeader({required this.onLogoutTap, super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const LanguageSwitcherButton(),
            InkWell(
              onTap: onLogoutTap,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: context.colors.onPrimary,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: context.colors.outline),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    Icon(
                      Icons.logout_rounded,
                      color: context.colors.primary,
                      size: 18,
                    ),
                    Text(s.logout, style: context.textTheme.labelLarge),
                  ],
                ),
              ),
            ),
          ],
        ),
        16.szH,
        Text(s.personalDocumentsTitle, style: context.textTheme.titleLarge),
        6.szH,
        Text(
          s.personalDocumentsSubtitle,
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colors.onSurfaceVariant,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
