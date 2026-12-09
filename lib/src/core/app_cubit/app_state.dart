import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'app_state.freezed.dart';

@freezed
abstract class AppState with _$AppState {
  const factory AppState({
    required Locale locale,
    @Default(ThemeMode.dark) ThemeMode themeMode,
  }) = _AppState;
}
