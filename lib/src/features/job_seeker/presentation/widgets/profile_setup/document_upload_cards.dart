import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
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
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: isUploaded ? AppColors.successGreen : AppColors.borderGrey,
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
                color: isUploaded ? AppColors.successBg : iconBgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isUploaded ? Icons.check_circle_outline_rounded : icon,
                color: isUploaded ? AppColors.successGreen : AppColors.darkNavy,
                size: 22,
              ),
            ),
            12.szW,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: getTextStyle().darkNavy.w600.s16),
                  if (subtitle != null && subtitle.isNotEmpty) ...[
                    4.szH,
                    Text(subtitle, style: getTextStyle().greyColor.w400.s13),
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
                          color: AppColors.softBlueBg,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.darkNavy.withValues(alpha: 0.2),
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
                              style: getTextStyle().darkNavy.w600.s12,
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
                        color: AppColors.pageBg,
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
                            style: getTextStyle().greyColor.w600.s12,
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
                  foregroundColor: AppColors.darkNavy,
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
                  style: getTextStyle().darkNavy.w600.s13,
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
                  style: getTextStyle().greyColor.w500.s12,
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
    color: AppColors.whiteColor,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(
      color: isUploaded ? AppColors.successGreen : AppColors.borderGrey,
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
              color: isUploaded ? AppColors.successBg : AppColors.softBlueBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.description_outlined,
              color: isUploaded ? AppColors.successGreen : AppColors.darkNavy,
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
                  style: getTextStyle().darkNavy.w600.s16,
                ),
                4.szH,
                Text(
                  S.of(context).cvDesc,
                  style: getTextStyle().greyColor.w400.s13,
                ),
              ],
            ),
          ),
          if (isUploaded)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.successBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                S.of(context).uploadedBadge,
                style: getTextStyle().w600.s12.copyWith(
                  color: AppColors.successGreen,
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.errorBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                S.of(context).requiredBadge,
                style: getTextStyle().w600.s12.copyWith(
                  color: AppColors.errorRed,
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
              color: isUploaded ? AppColors.successBg : AppColors.pageBg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isUploaded
                    ? AppColors.successGreen
                    : AppColors.borderGrey,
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
                      ? AppColors.successGreen
                      : AppColors.darkNavy,
                ),
                8.szH,
                Text(
                  isUploaded && fileName != null
                      ? fileName
                      : S.of(context).dragAndDropHint,
                  textAlign: TextAlign.center,
                  style: getTextStyle().darkNavy.w600.s13,
                ),
              ],
            ),
          ),
        ),
    ],
  ),
);
