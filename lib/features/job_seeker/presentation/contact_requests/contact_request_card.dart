import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/media/cached_avatar.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ContactRequestCard extends StatelessWidget {
  final ContactRequestEntity item;

  const ContactRequestCard({required this.item, super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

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
            spacing: 12,
            children: [
              CachedAvatar(
                size: 44,
                imageUrl: item.employerLogo,
                fallbackIcon: Icons.business_rounded,
                fallbackIconSize: 22,
                borderRadius: BorderRadius.circular(8),
                maxCacheDimension: 256,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.employerName ?? s.companyContactRequestFallback,
                      style: context.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (item.createdAt != null || item.initiatedBy != null) ...[
                      4.szH,
                      Row(
                        children: [
                          if (item.createdAt != null)
                            Text(
                              item.createdAt!.split('T').first,
                              style: context.textTheme.bodySmall,
                            ),
                          if (item.createdAt != null &&
                              item.initiatedBy != null)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                              ),
                              child: Icon(
                                Icons.circle,
                                size: 3,
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                          if (item.initiatedBy != null)
                            Flexible(
                              child: Text(
                                item.initiatedBy == 'candidate'
                                    ? s.applicationInitiatedByCandidate
                                    : s.applicationInitiatedByCompany,
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: context.colors.secondary,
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
              _RequestStatusBadge(status: item.status),
            ],
          ),
          if (item.message != null && item.message!.trim().isNotEmpty) ...[
            12.szH,
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                item.message!,
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RequestStatusBadge extends StatelessWidget {
  final String? status;

  const _RequestStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cleanStatus = (status ?? 'pending').toLowerCase();
    final (bg, color, label) = switch (cleanStatus) {
      'accepted' || 'approved' => (
        context.statusColors.successContainer,
        context.statusColors.success,
        s.statusApproved,
      ),
      'rejected' => (
        context.colors.errorContainer,
        context.colors.error,
        s.statusRejected,
      ),
      _ => (
        context.statusColors.warningContainer,
        context.statusColors.warning,
        s.statusPending,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: context.textTheme.labelMedium?.copyWith(color: color),
      ),
    );
  }
}
