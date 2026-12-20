import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:material_ui/material_ui.dart';

class IdentityDocumentTypeSelector extends StatelessWidget {
  final IdentityDocumentChoice selectedChoice;
  final ValueChanged<IdentityDocumentChoice> onChoiceChanged;

  const IdentityDocumentTypeSelector({
    super.key,
    required this.selectedChoice,
    required this.onChoiceChanged,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline, width: 1),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: context.colors.secondaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.verified_user_outlined,
                size: 18,
                color: AppColors.darkNavy,
              ),
            ),
            8.szW,
            Expanded(
              child: Text(
                S.of(context).identityDocumentSectionTitle,
                style: context.textTheme.titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            8.szW,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: context.colors.secondaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                S.of(context).atLeastOneRequired,
                style: context.textTheme.labelSmall?.copyWith(color: context.colors.primary),
              ),
            ),
          ],
        ),
        12.szH,
        // Segmented Choice Buttons
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              _buildOption(
                context,
                title: S.of(context).choiceNationalId,
                icon: Icons.credit_card_rounded,
                choice: IdentityDocumentChoice.nationalId,
              ),
              4.szW,
              _buildOption(
                context,
                title: S.of(context).choicePassport,
                icon: Icons.badge_outlined,
                choice: IdentityDocumentChoice.passport,
              ),
              4.szW,
              _buildOption(
                context,
                title: S.of(context).choiceBoth,
                icon: Icons.done_all_rounded,
                choice: IdentityDocumentChoice.both,
              ),
            ],
          ),
        ),
        8.szH,
        // Contextual helper hint text
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            _getHelperMessage(context),
            key: ValueKey(selectedChoice),
            style: context.textTheme.bodySmall,
          ),
        ),
      ],
    ),
  );

  Widget _buildOption(
    BuildContext context, {
    required String title,
    required IconData icon,
    required IdentityDocumentChoice choice,
  }) {
    final isSelected = selectedChoice == choice;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChoiceChanged(choice),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? context.colors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 14,
                color: isSelected ? context.colors.tertiary : context.colors.onSurfaceVariant,
              ),
              4.szW,
              Flexible(
                child: Text(
                  title,
                  style: isSelected
                      ? context.textTheme.labelMedium?.copyWith(color: context.colors.onPrimary)
                      : context.textTheme.labelMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getHelperMessage(BuildContext context) {
    switch (selectedChoice) {
      case IdentityDocumentChoice.nationalId:
        return S.of(context).nationalIdHelperMsg;
      case IdentityDocumentChoice.passport:
        return S.of(context).passportHelperMsg;
      case IdentityDocumentChoice.both:
        return S.of(context).bothIdentityHelperMsg;
    }
  }
}
