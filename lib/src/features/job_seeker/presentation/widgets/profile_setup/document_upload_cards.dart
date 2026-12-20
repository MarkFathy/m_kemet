import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDocumentUploadCard({
  required BuildContext context,
  required String title,
  required IconData icon,
  required Color iconBgColor,
  required bool isUploaded,
  required bool isUploading,
  required VoidCallback onUploadTap,
  String? subtitle,
  String? fileName,
  VoidCallback? onPreviewTap,
}) => InkWell(
  onTap: isUploaded ? onPreviewTap : onUploadTap,
  borderRadius: BorderRadius.circular(12),
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: isUploaded ? context.statusColors.success : context.colors.outline,
      ),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isUploaded ? context.statusColors.successContainer : iconBgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isUploaded ? Icons.check_circle_outline_rounded : icon,
                color: isUploaded ? context.statusColors.success : context.colors.primary,
                size: 22,
              ),
            ),
            12.szW,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.textTheme.titleMedium),
                  if (subtitle != null && subtitle.isNotEmpty) ...[
                    4.szH,
                    Text(subtitle, style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400)),
                  ],
                ],
              ),
            ),
            if (isUploading)
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else if (isUploaded)
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (onPreviewTap != null)
                    InkWell(
                      onTap: onPreviewTap,
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: context.colors.secondaryContainer,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: context.colors.primary.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.visibility_outlined,
                              color: AppColors.darkNavy,
                              size: 16,
                            ),
                            4.szW,
                            Text(
                              S.of(context).viewPhoto,
                              style: context.textTheme.labelMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  InkWell(
                    onTap: onUploadTap,
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.surface,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.refresh_rounded,
                            color: AppColors.greyColor,
                            size: 16,
                          ),
                          4.szW,
                          Text(
                            S.of(context).changeMedia,
                            style: context.textTheme.labelMedium?.copyWith(color: context.colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            else
              OutlinedButton(
                onPressed: onUploadTap,
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.colors.primary,
                  side: const BorderSide(color: AppColors.darkNavy),
                  minimumSize: const Size(0, 36),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  S.of(context).uploadAction,
                  style: context.textTheme.labelLarge,
                ),
              ),
          ],
        ),
        if (isUploaded && fileName != null) ...[
          8.szH,
          Row(
            children: [
              const Icon(
                Icons.attachment_rounded,
                size: 14,
                color: AppColors.greyColor,
              ),
              4.szW,
              Expanded(
                child: Text(
                  fileName,
                  style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ],
    ),
  ),
);

Widget buildCvUploadCard({
  required BuildContext context,
  required bool isUploaded,
  required bool isUploading,
  required VoidCallback onUploadTap,
  String? fileName,
}) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
  decoration: BoxDecoration(
    color: context.colors.onPrimary,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(
      color: isUploaded ? context.statusColors.success : context.colors.outline,
    ),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isUploaded ? context.statusColors.successContainer : context.colors.secondaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.description_outlined,
              color: isUploaded ? context.statusColors.success : context.colors.primary,
              size: 22,
            ),
          ),
          12.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).cvTitle,
                  style: context.textTheme.titleMedium,
                ),
                4.szH,
                Text(
                  S.of(context).cvDesc,
                  style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          if (isUploaded)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: context.statusColors.successContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                S.of(context).uploadedBadge,
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.statusColors.success,
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: context.colors.errorContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                S.of(context).requiredBadge,
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colors.error,
                ),
              ),
            ),
        ],
      ),

      14.szH,

      if (isUploading)
        const Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: CircularProgressIndicator(),
          ),
        )
      else
        InkWell(
          onTap: onUploadTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
            decoration: BoxDecoration(
              color: isUploaded ? context.statusColors.successContainer : context.colors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isUploaded
                    ? context.statusColors.success
                    : context.colors.outline,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  isUploaded
                      ? Icons.check_circle_outline_rounded
                      : Icons.cloud_upload_outlined,
                  size: 28,
                  color: isUploaded
                      ? context.statusColors.success
                      : context.colors.primary,
                ),
                8.szH,
                Text(
                  isUploaded && fileName != null
                      ? fileName
                      : S.of(context).dragAndDropHint,
                  textAlign: TextAlign.center,
                  style: context.textTheme.labelLarge,
                ),
              ],
            ),
          ),
        ),
    ],
  ),
);
