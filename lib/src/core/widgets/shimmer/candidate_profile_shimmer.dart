import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/shimmer/custom_shimmer.dart';
import 'package:material_ui/material_ui.dart';

/// A rich, highly realistic shimmer skeleton widget that mirrors the candidate
/// and job-seeker profile screens with detailed containers, dividers, and card shapes.
class CandidateProfileShimmer extends StatelessWidget {
  final bool showHeader;
  final EdgeInsetsGeometry? padding;

  const CandidateProfileShimmer({
    super.key,
    this.showHeader = false,
    this.padding,
  });

  Widget _buildSectionHeader({required double titleWidth}) => Row(
    children: [
      Container(
        width: 4,
        height: 16,
        decoration: BoxDecoration(
          color: AppColors.darkNavy.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      8.szW,
      ShimmerLine(width: titleWidth, height: 16),
    ],
  );

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    physics: const NeverScrollableScrollPhysics(),
    padding: padding ?? EdgeInsets.zero,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Optional Header Skeleton (Back Button + Title + Bookmark)
        if (showHeader) ...[
          CustomShimmer(
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.borderGrey),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 16,
                    color: AppColors.darkNavy.withValues(alpha: 0.4),
                  ),
                ),
                12.szW,
                const Expanded(child: ShimmerLine(width: 140, height: 20)),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.chipBg,
                  ),
                  child: const Icon(
                    Icons.bookmark_border_rounded,
                    size: 22,
                    color: AppColors.lightGrey,
                  ),
                ),
              ],
            ),
          ),
          20.szH,
        ],

        // 1. Candidate Summary Card
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: CustomShimmer(
            child: Row(
              children: [
                // Avatar with circular inner profile icon
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.softBlueBg,
                    border: Border.all(
                      color: AppColors.borderGrey.withValues(alpha: 0.7),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.person_rounded,
                      size: 38,
                      color: AppColors.skyBlue.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                16.szW,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name + Verified Badge
                      Row(
                        children: [
                          const Flexible(
                            child: ShimmerLine(width: 120, height: 18),
                          ),
                          8.szW,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.successBg.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(6),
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
                                  color: AppColors.successGreen.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      8.szH,
                      // Profession
                      const ShimmerLine(width: 95, height: 14),
                      8.szH,
                      // Experience
                      Row(
                        children: [
                          const Icon(
                            Icons.work_outline_rounded,
                            size: 13,
                            color: AppColors.lightGrey,
                          ),
                          4.szW,
                          const ShimmerLine(width: 70, height: 12),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        16.szH,

        // 2. Video Card Section (Title + Video Player Placeholder)
        CustomShimmer(child: _buildSectionHeader(titleWidth: 110)),
        10.szH,
        Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.softBlueBg.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: CustomShimmer(
            child: Center(
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.whiteColor,
                ),
                child: Center(
                  child: Icon(
                    Icons.play_arrow_rounded,
                    size: 32,
                    color: AppColors.darkNavy.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),
          ),
        ),

        16.szH,

        // 3. Bio Card Section
        CustomShimmer(child: _buildSectionHeader(titleWidth: 90)),
        10.szH,
        Container(
          padding: const EdgeInsets.all(16),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: CustomShimmer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerLine(width: double.infinity, height: 12),
                8.szH,
                const FractionallySizedBox(
                  widthFactor: 0.78,
                  child: ShimmerLine(height: 12),
                ),
                8.szH,
                const FractionallySizedBox(
                  widthFactor: 0.55,
                  child: ShimmerLine(height: 12),
                ),
              ],
            ),
          ),
        ),

        16.szH,

        // 4. Qualifications / Details Table Card Section
        CustomShimmer(child: _buildSectionHeader(titleWidth: 120)),
        10.szH,
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: CustomShimmer(
            child: Column(
              children: [
                for (int i = 0; i < 5; i++) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const ShimmerCircle(
                              radius: 4,
                              color: AppColors.borderGrey,
                            ),
                            8.szW,
                            ShimmerLine(width: 75 + (i % 3) * 15, height: 13),
                          ],
                        ),
                        ShimmerLine(width: 95 - (i % 2) * 15, height: 13),
                      ],
                    ),
                  ),
                  if (i < 4)
                    const Divider(height: 1, color: AppColors.dividerGrey),
                ],
              ],
            ),
          ),
        ),

        24.szH,

        // 5. Action Button Placeholder (Request Contact)
        CustomShimmer(
          child: Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.darkNavy.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.darkNavy.withValues(alpha: 0.15),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.send_rounded,
                  size: 18,
                  color: AppColors.darkNavy.withValues(alpha: 0.35),
                ),
                10.szW,
                ShimmerLine(
                  width: 95,
                  height: 14,
                  color: AppColors.darkNavy.withValues(alpha: 0.3),
                ),
              ],
            ),
          ),
        ),

        20.szH,
      ],
    ),
  );
}
