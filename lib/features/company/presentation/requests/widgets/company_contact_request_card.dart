import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/presentation/shared/company_display_mapper.dart';
import 'package:material_ui/material_ui.dart';

class CompanyContactRequestCard extends StatelessWidget {
  final CompanyContactRequestEntity request;
  final VoidCallback? onViewProfile;

  const CompanyContactRequestCard({
    super.key,
    required this.request,
    this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    final codeText = request.displayCode;
    final dateText = request.displayDate;

    return InkWell(
      onTap: onViewProfile,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: context.colors.onPrimary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.colors.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      Icon(
                        Icons.tag_rounded,
                        size: 13,
                        color: context.colors.primary,
                      ),
                      Flexible(
                        child: Text(
                          codeText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.labelMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                _ContactRequestStatusBadge(request: request),
              ],
            ),
            12.szH,
            Text(
              request.name,
              style: context.textTheme.titleMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            4.szH,
            Text(
              request.profession,
              style: context.textTheme.labelLarge?.copyWith(
                color: context.colors.secondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            14.szH,
            Divider(height: 1, color: context.colors.outlineVariant),
            10.szH,
            if (dateText.isNotEmpty)
              Row(
                spacing: 6,
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    size: 14,
                    color: context.colors.onSurfaceVariant,
                  ),
                  Expanded(
                    child: Text(
                      dateText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ContactRequestStatusBadge extends StatelessWidget {
  final CompanyContactRequestEntity request;

  const _ContactRequestStatusBadge({required this.request});

  @override
  Widget build(BuildContext context) {
    final (bg, color, icon) = switch (request.badgeKind) {
      ContactRequestBadgeKind.approved => (
        context.statusColors.successContainer,
        context.statusColors.success,
        Icons.check_circle_rounded,
      ),
      ContactRequestBadgeKind.rejected => (
        context.colors.errorContainer,
        context.colors.error,
        Icons.cancel_rounded,
      ),
      ContactRequestBadgeKind.pending => (
        context.statusColors.warningContainer,
        context.statusColors.warning,
        Icons.hourglass_empty_rounded,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          Icon(icon, size: 12, color: color),
          Text(
            request.localizedStatusLabel(context),
            style: context.textTheme.labelSmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
