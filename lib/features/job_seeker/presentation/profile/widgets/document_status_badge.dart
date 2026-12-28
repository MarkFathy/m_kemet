import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class DocumentStatusBadge extends StatelessWidget {
  final bool isUploaded;

  const DocumentStatusBadge({required this.isUploaded, super.key});

  @override
  Widget build(BuildContext context) {
    final bg = isUploaded
        ? context.statusColors.successContainer
        : context.colors.errorContainer;
    final fg = isUploaded
        ? context.statusColors.success
        : context.colors.error;
    final label = isUploaded
        ? S.of(context).uploadedBadge
        : S.of(context).requiredBadge;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: context.textTheme.labelMedium?.copyWith(color: fg),
      ),
    );
  }
}
