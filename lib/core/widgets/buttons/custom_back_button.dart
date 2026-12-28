import 'dart:async';

import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:material_ui/material_ui.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? color;
  final double? size;

  const CustomBackButton({super.key, this.onPressed, this.color, this.size});

  Future<void> _navigateFallback() async {
    final token = SessionManager.cachedAccessToken;
    if (token != null && token.isNotEmpty) {
      final userType = await SessionManager.getUserType();
      final route = userType == 'employer'
          ? NamedRoutes.companyMain
          : NamedRoutes.jobSeekerMain;
      await Go.offAllNamed(route);
      return;
    }
    await Go.offAllNamed(NamedRoutes.userTypeSelection);
  }

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed:
        onPressed ??
        () {
          if (Go.canPop) {
            Go.back();
          } else {
            unawaited(_navigateFallback());
          }
        },
    icon: Icon(
      Icons.arrow_back_ios_new_rounded,
      color: color ?? Theme.of(context).iconTheme.color,
      size: size ?? 20,
    ),
  );
}
