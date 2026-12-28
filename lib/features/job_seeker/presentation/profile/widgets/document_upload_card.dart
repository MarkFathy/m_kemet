import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class DocumentUploadCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isUploaded;
  final bool isUploading;
  final VoidCallback onUploadTap;
  final String? subtitle;
  final String? fileName;
  final VoidCallback? onPreviewTap;

  const DocumentUploadCard({
    required this.title,
    required this.icon,
    required this.isUploaded,
    required this.isUploading,
    required this.onUploadTap,
    super.key,
    this.subtitle,
    this.fileName,
    this.onPreviewTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: isUploaded ? onPreviewTap : onUploadTap,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUploaded
              ? context.statusColors.success
              : context.colors.outline,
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
                  color: isUploaded
                      ? context.statusColors.successContainer
                      : context.colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  isUploaded ? Icons.check_circle_outline_rounded : icon,
                  color: isUploaded
                      ? context.statusColors.success
                      : context.colors.primary,
                  size: 22,
                ),
              ),
              12.szW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.textTheme.titleMedium),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      4.szH,
                      Text(
                        subtitle!,
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colors.onSurfaceVariant,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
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
                              color: context.colors.primary.withValues(
                                alpha: 0.2,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 4,
                            children: [
                              Icon(
                                Icons.visibility_outlined,
                                color: context.colors.primary,
                                size: 16,
                              ),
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
                          spacing: 4,
                          children: [
                            Icon(
                              Icons.refresh_rounded,
                              color: context.colors.onSurfaceVariant,
                              size: 16,
                            ),
                            Text(
                              S.of(context).changeMedia,
                              style: context.textTheme.labelMedium?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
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
                    side: BorderSide(color: context.colors.primary),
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
              spacing: 4,
              children: [
                Icon(
                  Icons.attachment_rounded,
                  size: 14,
                  color: context.colors.onSurfaceVariant,
                ),
                Expanded(
                  child: Text(
                    fileName!,
                    style: context.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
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
}
