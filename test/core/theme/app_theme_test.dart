import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('AppTheme.light configures switchTheme for selected and unselected states', () {
    final switchTheme = AppTheme.light.switchTheme;

    expect(
      switchTheme.thumbColor?.resolve({WidgetState.selected}),
      AppColors.darkNavy,
    );
    expect(
      switchTheme.trackColor?.resolve({WidgetState.selected}),
      AppColors.switchActiveTrack,
    );
    expect(
      switchTheme.thumbColor?.resolve({}),
      AppColors.switchInactiveThumb,
    );
    expect(
      switchTheme.trackColor?.resolve({}),
      AppColors.switchInactiveTrack,
    );
  });

  test('AppTheme.light returns the same cached ThemeData instance', () {
    expect(identical(AppTheme.light, AppTheme.light), isTrue);
  });
}
