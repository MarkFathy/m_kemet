import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:material_ui/material_ui.dart';

class ProfileCompletionGaugeCard extends StatelessWidget {
  final double completionPercentage;
  final bool isLoading;
  final bool isEnabled;
  final bool isUploading;
  final VoidCallback onContinuePressed;

  const ProfileCompletionGaugeCard({
    required this.onContinuePressed,
    super.key,
    this.completionPercentage = 0.40,
    this.isLoading = false,
    this.isEnabled = true,
    this.isUploading = false,
  });

  @override
  Widget build(BuildContext context) {
    final percentInt = (completionPercentage * 100).toInt();
    final canSubmit = isEnabled && !isUploading && !isLoading;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$percentInt%', style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              12.szW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      S.of(context).profileStatusTitle,
                      textAlign: TextAlign.end,
                      style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      S.of(context).documentsCompletion,
                      textAlign: TextAlign.end,
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          10.szH,
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: completionPercentage,
              minHeight: 8,
              backgroundColor: context.colors.outline,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.darkNavy,
              ),
            ),
          ),
          16.szH,
          CustomButton(
            text: S.of(context).continueAction,
            isLoading: isLoading,
            onPressed: canSubmit ? onContinuePressed : null,
          ),
          if ((!isEnabled || isUploading) && !isLoading) ...[
            10.szH,
            Row(
              children: [
                Icon(
                  isUploading
                      ? Icons.hourglass_top_rounded
                      : Icons.info_outline_rounded,
                  size: 14,
                  color: isUploading
                      ? context.colors.secondary
                      : context.colors.onSurfaceVariant,
                ),
                6.szW,
                Expanded(
                  child: Text(
                    isUploading
                        ? S.of(context).uploadingMediaHint
                        : S.of(context).completeAllFieldsHint,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: isUploading
                          ? context.colors.secondary
                          : context.colors.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
