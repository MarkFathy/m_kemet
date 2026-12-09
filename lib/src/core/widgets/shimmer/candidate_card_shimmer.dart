import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/shimmer/custom_shimmer.dart';
import 'package:material_ui/material_ui.dart';

/// A rich, highly realistic shimmer skeleton card that precisely matches
/// the structure, styling, and container details of [CandidateCard].
class CandidateCardShimmer extends StatelessWidget {
  const CandidateCardShimmer({super.key});

  Widget _buildShimmerChip({
    required IconData icon,
    required double textWidth,
    required Color bgColor,
  }) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(999),
      border: Border.all(
        color: AppColors.borderGrey.withValues(alpha: 0.6),
        width: 0.8,
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.steelBlue.withValues(alpha: 0.5)),
        6.szW,
        ShimmerLine(
          width: textWidth,
          height: 10,
          borderRadius: 5,
          color: AppColors.borderGrey.withValues(alpha: 0.8),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.borderGrey),
    ),
    child: CustomShimmer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Avatar, Name & Verification Badge, Profession & Bookmark
          Row(
            children: [
              // Avatar with soft inner tint & icon outline
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.softBlueBg,
                  border: Border.all(
                    color: AppColors.borderGrey.withValues(alpha: 0.6),
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.person_rounded,
                    size: 28,
                    color: AppColors.skyBlue.withValues(alpha: 0.6),
                  ),
                ),
              ),
              12.szW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name Line + Verification Badge Pill
                    Row(
                      children: [
                        const Flexible(
                          child: ShimmerLine(width: 110, height: 16),
                        ),
                        6.szW,
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.successBg.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.verified_rounded,
                                size: 12,
                                color: AppColors.successGreen.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                              3.szW,
                              ShimmerLine(
                                width: 32,
                                height: 8,
                                borderRadius: 4,
                                color: AppColors.successGreen.withValues(
                                  alpha: 0.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    6.szH,
                    // Profession Line
                    const ShimmerLine(width: 85, height: 13),
                    6.szH,
                    // Experience Line with mini work icon
                    Row(
                      children: [
                        const Icon(
                          Icons.work_outline_rounded,
                          size: 12,
                          color: AppColors.lightGrey,
                        ),
                        4.szW,
                        const ShimmerLine(width: 60, height: 10),
                      ],
                    ),
                  ],
                ),
              ),
              // Bookmark Action Button Placeholder
              const SizedBox(
                width: 40,
                height: 40,
                child: Icon(
                  Icons.bookmark_border_rounded,
                  size: 22,
                  color: AppColors.lightGrey,
                ),
              ),
            ],
          ),

          14.szH,
          const Divider(height: 1, color: AppColors.dividerGrey),
          12.szH,

          // Row 2: Location, Destination & Passport Chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildShimmerChip(
                icon: Icons.location_on_outlined,
                textWidth: 85,
                bgColor: AppColors.chipBg,
              ),
              _buildShimmerChip(
                icon: Icons.flight_takeoff_rounded,
                textWidth: 80,
                bgColor: AppColors.softBlueBg,
              ),
              _buildShimmerChip(
                icon: Icons.badge_outlined,
                textWidth: 70,
                bgColor: AppColors.successBg.withValues(alpha: 0.5),
              ),
            ],
          ),

          14.szH,

          // Row 3: Footer Affordance (matching whole-card tap footer)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ShimmerLine(
                width: 85,
                height: 13,
                borderRadius: 6,
                color: AppColors.darkNavy.withValues(alpha: 0.22),
              ),
              6.szW,
              Icon(
                Icons.arrow_forward_rounded,
                size: 16,
                color: AppColors.darkNavy.withValues(alpha: 0.3),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

/// A list of shimmer candidate cards with configurable count.
class CandidateListShimmer extends StatelessWidget {
  final int itemCount;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;

  const CandidateListShimmer({
    super.key,
    this.itemCount = 4,
    this.shrinkWrap = true,
    this.physics = const NeverScrollableScrollPhysics(),
    this.padding,
  });

  @override
  Widget build(BuildContext context) => ListView.separated(
    shrinkWrap: shrinkWrap,
    physics: physics,
    padding: padding ?? EdgeInsets.zero,
    itemCount: itemCount,
    separatorBuilder: (context, index) => 14.szH,
    itemBuilder: (context, index) => const CandidateCardShimmer(),
  );
}
