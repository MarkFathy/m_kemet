import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class IdentityDocumentTypeSelector extends StatelessWidget {
  final IdentityDocumentChoice selectedChoice;
  final ValueChanged<IdentityDocumentChoice> onChoiceChanged;

  const IdentityDocumentTypeSelector({
    required this.selectedChoice,
    required this.onChoiceChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: context.colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.verified_user_outlined,
                  size: 18,
                  color: context.colors.primary,
                ),
              ),
              Expanded(
                child: Text(
                  s.identityDocumentSectionTitle,
                  style: context.textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: context.colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  s.atLeastOneRequired,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colors.primary,
                  ),
                ),
              ),
            ],
          ),
          12.szH,
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              spacing: 4,
              children: [
                _IdentityOption(
                  title: s.choiceNationalId,
                  icon: Icons.credit_card_rounded,
                  isSelected:
                      selectedChoice == IdentityDocumentChoice.nationalId,
                  onTap: () =>
                      onChoiceChanged(IdentityDocumentChoice.nationalId),
                ),
                _IdentityOption(
                  title: s.choicePassport,
                  icon: Icons.badge_outlined,
                  isSelected: selectedChoice == IdentityDocumentChoice.passport,
                  onTap: () => onChoiceChanged(IdentityDocumentChoice.passport),
                ),
                _IdentityOption(
                  title: s.choiceBoth,
                  icon: Icons.done_all_rounded,
                  isSelected: selectedChoice == IdentityDocumentChoice.both,
                  onTap: () => onChoiceChanged(IdentityDocumentChoice.both),
                ),
              ],
            ),
          ),
          8.szH,
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              switch (selectedChoice) {
                IdentityDocumentChoice.nationalId => s.nationalIdHelperMsg,
                IdentityDocumentChoice.passport => s.passportHelperMsg,
                IdentityDocumentChoice.both => s.bothIdentityHelperMsg,
              },
              key: ValueKey(selectedChoice),
              style: context.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _IdentityOption extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _IdentityOption({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.primary : null,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            Icon(
              icon,
              size: 14,
              color: isSelected
                  ? context.colors.tertiary
                  : context.colors.onSurfaceVariant,
            ),
            Flexible(
              child: Text(
                title,
                style: isSelected
                    ? context.textTheme.labelMedium?.copyWith(
                        color: context.colors.onPrimary,
                      )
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
