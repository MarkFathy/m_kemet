sealed class AppEvent {
  const AppEvent();
}

class AppSettingsLoadRequested extends AppEvent {
  const AppSettingsLoadRequested();
}

class AppLanguageChanged extends AppEvent {
  final String langCode;

  const AppLanguageChanged(this.langCode);
}

class AppLanguageToggled extends AppEvent {
  const AppLanguageToggled();
}
