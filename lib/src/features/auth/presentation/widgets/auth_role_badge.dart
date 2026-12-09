import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:material_ui/material_ui.dart';

class AuthRoleBadge extends StatelessWidget {
  final bool isEmployer;

  const AuthRoleBadge({super.key, required this.isEmployer});

  @override
  Widget build(BuildContext context) => Text(
    isEmployer ? S.of(context).employerTitle : S.of(context).jobSeekerTitle,
    style: getTextStyle().greyColor.w600.s13,
  );
}
