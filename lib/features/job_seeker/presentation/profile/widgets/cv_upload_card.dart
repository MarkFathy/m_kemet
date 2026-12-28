import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/document_status_badge.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CvUploadCard extends StatelessWidget {
  final bool isUploaded;
  final bool isUploading;
  final VoidCallback onUploadTap;
  final String? fileName;

  const CvUploadCard({
    required this.isUploaded,
    required this.isUploading,
    required this.onUploadTap,
    super.key,
    this.fileName,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isUploaded
                      ? context.statusColors.successContainer
                      : context.colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.description_outlined,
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
                  spacing: 4,
                  children: [
                    Text(s.cvTitle, style: context.textTheme.titleMedium),
                    Text(
                      s.cvDesc,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: context.colors.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              DocumentStatusBadge(isUploaded: isUploaded),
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
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 14,
                ),
                decoration: BoxDecoration(
                  color: isUploaded
                      ? context.statusColors.successContainer
                      : context.colors.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isUploaded
                        ? context.statusColors.success
                        : context.colors.outline,
                  ),
                ),
                child: Column(
                  spacing: 8,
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
                    Text(
                      isUploaded && fileName != null
                          ? fileName!
                          : s.dragAndDropHint,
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
  }
}
