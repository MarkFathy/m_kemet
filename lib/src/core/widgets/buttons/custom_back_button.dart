import 'dart:async';

import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:material_ui/material_ui.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? color;
  final double? size;

  const CustomBackButton({super.key, this.onPressed, this.color, this.size});

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed:
        onPressed ??
        () {
          if (Go.canPop) {
            Go.back();
          } else {
            unawaited(Go.offAllNamed(NamedRoutes.userTypeSelection));
          }
        },
    icon: Transform.flip(
      flipX: Directionality.of(context) == TextDirection.rtl,
      child: Icon(
        Icons.arrow_back_ios_new_rounded,
        color: color ?? AppColors.darkNavy,
        size: size ?? 20,
      ),
    ),
  );
}
