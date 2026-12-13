import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/shimmer/custom_shimmer.dart';
import 'package:material_ui/material_ui.dart';

/// Shimmer skeleton card matching [CompanyCard].
class CompanyCardShimmer extends StatelessWidget {
  const CompanyCardShimmer({super.key});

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
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.borderGrey),
    ),
    child: CustomShimmer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.softBlueBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.borderGrey.withValues(alpha: 0.6),
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.business_rounded,
                    size: 24,
                    color: AppColors.skyBlue.withValues(alpha: 0.7),
                  ),
                ),
              ),
              12.szW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ShimmerLine(width: 140, height: 15),
                    8.szH,
                    const ShimmerLine(width: 95, height: 12),
                  ],
                ),
              ),
            ],
          ),
          14.szH,
          const Divider(height: 1, color: AppColors.dividerGrey),
          12.szH,
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildShimmerChip(
                icon: Icons.work_outline_rounded,
                textWidth: 75,
                bgColor: AppColors.softBlueBg,
              ),
              _buildShimmerChip(
                icon: Icons.location_on_outlined,
                textWidth: 90,
                bgColor: AppColors.chipBg,
              ),
              _buildShimmerChip(
                icon: Icons.payments_outlined,
                textWidth: 55,
                bgColor: AppColors.successBg.withValues(alpha: 0.5),
              ),
            ],
          ),
          14.szH,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const ShimmerLine(width: 72, height: 11),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ShimmerLine(
                    width: 78,
                    height: 12,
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
        ],
      ),
    ),
  );
}

class CompanyListShimmer extends StatelessWidget {
  final int itemCount;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;

  const CompanyListShimmer({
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
    itemBuilder: (context, index) => const CompanyCardShimmer(),
  );
}
