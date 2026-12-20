import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:material_ui/material_ui.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? trailing;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (trailing != null) ...[trailing!, 20.szH],
      Text(
        title,
        style: context.textTheme.headlineMedium?.copyWith(height: 1.3),
      ),
      8.szH,
      Text(
        subtitle,
        style: context.textTheme.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant, height: 1.5),
      ),
    ],
  );
}
