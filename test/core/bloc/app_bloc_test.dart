import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await CacheStorage.init(await SharedPreferences.getInstance());
  });

  setUp(() async {
    await CacheStorage.deleteAll();
  });

  group('AppBloc', () {
    test('initial state defaults to Arabic locale', () async {
      final bloc = AppBloc();
      expect(bloc.state.locale, const Locale('ar'));
      await bloc.close();
    });

    blocTest<AppBloc, AppState>(
      'loadSettings updates locale when saved language exists in CacheStorage',
      setUp: () => CacheStorage.write('app_language', 'en'),
      build: AppBloc.new,
      act: (bloc) => bloc.loadSettings(),
      expect: () => [const AppState(locale: Locale('en'))],
    );

    blocTest<AppBloc, AppState>(
      'loadSettings emits nothing when no saved language exists',
      build: AppBloc.new,
      act: (bloc) => bloc.loadSettings(),
      expect: () => <AppState>[],
    );

    blocTest<AppBloc, AppState>(
      'changeLanguage updates locale and persists to CacheStorage',
      build: AppBloc.new,
      act: (bloc) => bloc.changeLanguage('en'),
      expect: () => [const AppState(locale: Locale('en'))],
      verify: (_) {
        expect(CacheStorage.read('app_language'), 'en');
      },
    );

    blocTest<AppBloc, AppState>(
      'changeLanguage does nothing when already on requested locale',
      build: AppBloc.new,
      act: (bloc) => bloc.changeLanguage('ar'),
      expect: () => <AppState>[],
    );

    blocTest<AppBloc, AppState>(
      'toggleLanguage switches ar -> en -> ar and persists each step',
      build: AppBloc.new,
      act: (bloc) async {
        await bloc.toggleLanguage();
        await bloc.toggleLanguage();
      },
      expect: () => [
        const AppState(locale: Locale('en')),
        const AppState(locale: Locale('ar')),
      ],
      verify: (_) {
        expect(CacheStorage.read('app_language'), 'ar');
      },
    );
  });
}
