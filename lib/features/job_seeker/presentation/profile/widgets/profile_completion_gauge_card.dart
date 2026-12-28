import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/generated/l10n.dart';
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
    final s = S.of(context);
    final percentInt = (completionPercentage * 100).toInt();
    final canSubmit = isEnabled && !isUploading && !isLoading;

    return Container(
      padding: const EdgeInsets.all(16),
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
              Text(
                '$percentInt%',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              12.szW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      s.profileStatusTitle,
                      textAlign: TextAlign.end,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      s.documentsCompletion,
                      textAlign: TextAlign.end,
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          10.szH,
          LinearProgressIndicator(
            value: completionPercentage,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
            backgroundColor: context.colors.outline,
            valueColor: AlwaysStoppedAnimation<Color>(context.colors.primary),
          ),
          16.szH,
          CustomButton(
            text: s.continueAction,
            isLoading: isLoading,
            onPressed: canSubmit ? onContinuePressed : null,
          ),
          if ((!isEnabled || isUploading) && !isLoading) ...[
            10.szH,
            Row(
              spacing: 6,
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
                Expanded(
                  child: Text(
                    isUploading ? s.uploadingMediaHint : s.completeAllFieldsHint,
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
