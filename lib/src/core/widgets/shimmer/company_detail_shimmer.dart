import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/shimmer/custom_shimmer.dart';
import 'package:material_ui/material_ui.dart';

/// Shimmer skeleton matching the Company Detail screen cards.
class CompanyDetailShimmer extends StatelessWidget {
  const CompanyDetailShimmer({super.key});

  Widget _buildDetailRowSkeleton() => Row(
    children: [
      Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.softBlueBg,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      12.szW,
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ShimmerLine(width: 80, height: 11),
            6.szH,
            const ShimmerLine(width: 150, height: 14),
          ],
        ),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) => CustomShimmer(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hero card skeleton
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.softBlueBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Icon(
                    Icons.business_rounded,
                    size: 30,
                    color: AppColors.skyBlue.withValues(alpha: 0.7),
                  ),
                ),
              ),
              14.szW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ShimmerLine(width: 160, height: 18),
                    8.szH,
                    const ShimmerLine(width: 110, height: 13),
                    8.szH,
                    const ShimmerLine(width: 90, height: 11),
                  ],
                ),
              ),
            ],
          ),
        ),
        16.szH,

        // Opportunity details card skeleton
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ShimmerLine(width: 140, height: 16),
              16.szH,
              _buildDetailRowSkeleton(),
              14.szH,
              const Divider(height: 1, color: AppColors.dividerGrey),
              14.szH,
              _buildDetailRowSkeleton(),
              14.szH,
              const Divider(height: 1, color: AppColors.dividerGrey),
              14.szH,
              _buildDetailRowSkeleton(),
            ],
          ),
        ),
        16.szH,

        // Location card skeleton
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ShimmerLine(width: 120, height: 16),
              16.szH,
              _buildDetailRowSkeleton(),
              14.szH,
              const Divider(height: 1, color: AppColors.dividerGrey),
              14.szH,
              _buildDetailRowSkeleton(),
            ],
          ),
        ),
      ],
    ),
  );
}
