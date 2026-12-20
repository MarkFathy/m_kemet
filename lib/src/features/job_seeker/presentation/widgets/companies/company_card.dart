import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/display/info_chip.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:material_ui/material_ui.dart';

class CompanyCard extends StatelessWidget {
  final CompanyListingEntity company;
  final VoidCallback onTap;

  const CompanyCard({required this.company, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final subtitle = _resolveSubtitle();
    final chips = _buildInfoChips(context, s);
    final createdDate = company.formattedCreatedDate;

    return Material(
      color: context.colors.onPrimary,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.borderGrey),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: context.colors.secondaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.business_rounded,
                      color: AppColors.darkNavy,
                      size: 24,
                    ),
                  ),
                  12.szW,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                company.companyName.isNotEmpty
                                    ? company.companyName
                                    : s.companyAccount,
                                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (company.hasApplied) ...[
                              8.szW,
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: context.statusColors.successContainer,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  s.appliedBadgeLabel,
                                  style: context.textTheme.labelSmall?.copyWith(
                                    color: context.statusColors.success,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (subtitle != null) ...[
                          4.szH,
                          Text(
                            subtitle,
                            style: context.textTheme.labelLarge?.copyWith(color: context.colors.secondary, fontWeight: FontWeight.w500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              if (chips.isNotEmpty) ...[
                14.szH,
                const Divider(height: 1, color: AppColors.dividerGrey),
                12.szH,
                Wrap(spacing: 8, runSpacing: 8, children: chips),
              ],
              14.szH,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (createdDate != null)
                    Flexible(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 13,
                            color: AppColors.greyColor,
                          ),
                          4.szW,
                          Flexible(
                            child: Text(
                              createdDate,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    const SizedBox.shrink(),
                  12.szW,
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Flexible(
                          child: Text(
                            s.viewCompanyDetails,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.labelLarge,
                          ),
                        ),
                        6.szW,
                        const Icon(
                          Icons.arrow_forward_rounded,
                          size: 16,
                          color: AppColors.darkNavy,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _resolveSubtitle() {
    if (company.industry != null && company.industry!.trim().isNotEmpty) {
      return company.industry!.trim();
    }
    final category = company.profession?.category?.trim();
    if (category != null && category.isNotEmpty) {
      return category;
    }
    return null;
  }

  List<Widget> _buildInfoChips(BuildContext context, S s) {
    final chips = <Widget>[];
    final professionName = company.profession?.name.trim();
    if (professionName != null && professionName.isNotEmpty) {
      chips.add(
        InfoChip(
          icon: Icons.work_outline_rounded,
          label: professionName,
          bgColor: context.colors.secondaryContainer,
          textColor: context.colors.primary,
        ),
      );
    }

    final location = company.locationSummary;
    if (location != null) {
      chips.add(
        InfoChip(
          icon: Icons.location_on_outlined,
          label: location,
          bgColor: context.colors.surfaceContainerLow,
          textColor: context.colors.primary,
        ),
      );
    }

    final salary = company.formattedSalary;
    if (salary != null) {
      chips.add(
        InfoChip(
          icon: Icons.payments_outlined,
          label: '${s.companySalaryLabel}: $salary',
          bgColor: context.statusColors.successContainer,
          textColor: context.statusColors.success,
        ),
      );
    }

    final age = company.age?.trim();
    if (age != null && age.isNotEmpty) {
      chips.add(
        InfoChip(
          icon: Icons.person_outline_rounded,
          label: '${s.companyRequiredAgeLabel}: $age',
          bgColor: context.statusColors.warningContainer,
          textColor: context.statusColors.warning,
        ),
      );
    }

    return chips;
  }
}
