import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/core/app_cubit/app_event.dart';
import 'package:m_kemet/src/core/app_cubit/app_state.dart';
import 'package:m_kemet/src/core/helpers/cache_service.dart';
import 'package:material_ui/material_ui.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc() : super(const AppState(locale: Locale('ar'))) {
    on<AppSettingsLoadRequested>(_onSettingsLoadRequested);
    on<AppLanguageChanged>(_onLanguageChanged);
    on<AppLanguageToggled>(_onLanguageToggled);
  }

  static const String _kLanguageKey = 'app_language';

  // Stable public facades used by existing call sites.
  Future<void> loadSettings() async => add(const AppSettingsLoadRequested());

  Future<void> changeLanguage(String langCode) async =>
      add(AppLanguageChanged(langCode));

  Future<void> toggleLanguage() async => add(const AppLanguageToggled());

  Future<void> _onSettingsLoadRequested(
    AppSettingsLoadRequested event,
    Emitter<AppState> emit,
  ) async {
    final savedLang = CacheStorage.read(_kLanguageKey) as String?;
    if (savedLang != null && savedLang.isNotEmpty) {
      emit(state.copyWith(locale: Locale(savedLang)));
    }
  }

  Future<void> _onLanguageChanged(
    AppLanguageChanged event,
    Emitter<AppState> emit,
  ) async {
    if (state.locale.languageCode == event.langCode) return;
    await CacheStorage.write(_kLanguageKey, event.langCode);
    if (emit.isDone) return;
    emit(state.copyWith(locale: Locale(event.langCode)));
  }

  Future<void> _onLanguageToggled(
    AppLanguageToggled event,
    Emitter<AppState> emit,
  ) async {
    final nextLang = state.locale.languageCode == 'ar' ? 'en' : 'ar';
    await CacheStorage.write(_kLanguageKey, nextLang);
    if (emit.isDone) return;
    emit(state.copyWith(locale: Locale(nextLang)));
  }
}
