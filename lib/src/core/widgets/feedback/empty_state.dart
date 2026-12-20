import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:material_ui/material_ui.dart';

/// A generic empty-state placeholder: large icon + bold title + optional subtitle.
///
/// Use this whenever a list, search result, or tab has no data to display.
///
/// Usage:
/// ```dart
/// EmptyState(
///   icon: Icons.search_off_rounded,
///   title: S.of(context).noSearchResultsTitle,
///   subtitle: S.of(context).noSearchResultsSub,
/// )
/// ```
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;

  /// Optional widget below the subtitle (e.g. a retry button).
  final Widget? action;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 54, color: muted),
            12.szH,
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            if (subtitle != null) ...[
              6.szH,
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: muted,
                  fontSize: 13,
                ),
              ),
            ],
            if (action != null) ...[20.szH, action!],
          ],
        ),
      ),
    );
  }
}
