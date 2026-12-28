import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:m_kemet/features/auth/domain/entities/lookups/gender_entity.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class GenderSelectionBottomSheet extends StatelessWidget {
  final List<GenderEntity> genders;
  final bool isLoading;
  final int? selectedGenderId;
  final ValueChanged<GenderEntity> onSelect;

  const GenderSelectionBottomSheet({
    required this.genders,
    required this.isLoading,
    required this.onSelect,
    super.key,
    this.selectedGenderId,
  });

  static Future<void> show(
    BuildContext context, {
    required List<GenderEntity> genders,
    required bool isLoading,
    required ValueChanged<GenderEntity> onSelect,
    int? selectedGenderId,
  }) => showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppCircular.r20),
      ),
    ),
    backgroundColor: context.colors.surfaceContainerLowest,
    builder: (context) => GenderSelectionBottomSheet(
      genders: genders,
      isLoading: isLoading,
      selectedGenderId: selectedGenderId,
      onSelect: onSelect,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BottomSheetDragHandle(),
            16.szH,
            Text(s.genderLabel, style: context.textTheme.titleLarge),
            20.szH,
            if (isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: AppProgressIndicator.centered(),
              )
            else
              Row(
                spacing: 16,
                children: [
                  for (final gender in genders)
                    Expanded(
                      child: _GenderOptionCard(
                        gender: gender,
                        isSelected: selectedGenderId == gender.id,
                        onTap: () {
                          onSelect(gender);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                ],
              ),
            20.szH,
          ],
        ),
      ),
    );
  }
}

class _GenderOptionCard extends StatelessWidget {
  final GenderEntity gender;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderOptionCard({
    required this.gender,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final statusColors = context.statusColors;
    final isMale = gender.name.contains('ذكر') || gender.id == 1;
    final activeColor = isMale ? context.colors.primary : statusColors.female;
    final activeBg = isMale
        ? statusColors.maleContainer
        : statusColors.femaleContainer;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppCircular.r12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? activeBg : context.colors.surface,
          borderRadius: BorderRadius.circular(AppCircular.r12),
          border: Border.all(
            color: isSelected ? activeColor : context.colors.outline,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 6,
          children: [
            Icon(
              isMale ? Icons.male_rounded : Icons.female_rounded,
              size: 32,
              color: activeColor,
            ),
            Text(
              gender.name,
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: activeColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
