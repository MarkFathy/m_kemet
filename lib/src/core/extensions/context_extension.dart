import 'package:m_kemet/src/core/theme/app_status_colors.dart';
import 'package:material_ui/material_ui.dart';

extension ContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colors => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;

  AppStatusColors get statusColors =>
      theme.extension<AppStatusColors>() ?? AppStatusColors.light;
}
