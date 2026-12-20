import 'package:get_it/get_it.dart';
import 'package:m_kemet/src/core/bloc/app_bloc.dart';
import 'package:m_kemet/src/core/network/dio_client.dart';
import 'package:m_kemet/src/core/network/interceptors/stability_interceptor.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/services/media_compression_service.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/storage/cache_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> registerCoreDependencies(GetIt sl) async {
  // ─── External Storage ────────────────────────────────────────────────────
  final sharedPrefs = await SharedPreferences.getInstance();
  await CacheStorage.init(sharedPrefs);
  try {
    await SessionManager.primeAccessTokenCache();
  } on Object catch (_) {
    // A corrupt secure-storage entry must not block startup.
  }
  sl
    ..registerLazySingleton<SharedPreferences>(() => sharedPrefs)
    // ─── Network ─────────────────────────────────────────────────────────────
    // DioClient is a singleton that holds the configured Dio instance with:
    //   • StabilityInterceptor — reachability & latency signals
    //   • AuthInterceptor      — attaches Bearer token from SecureStorage
    //   • ErrorInterceptor     — maps HTTP errors → typed ServerException
    //   • PrettyDioLogger      — request/response logging (debug builds only)
    ..registerLazySingleton<InternetConnectionService>(
      InternetConnectionService.new,
    )
    ..registerLazySingleton<IInternetConnectionService>(
      () => sl<InternetConnectionService>(),
    )
    ..registerLazySingleton<StabilityInterceptor>(
      () => StabilityInterceptor(sl<IInternetConnectionService>()),
    )
    ..registerLazySingleton<DioClient>(
      () => DioClient(stabilityInterceptor: sl<StabilityInterceptor>()),
    );

  // ─── App Bloc ───────────────────────────────────────────────────────────
  sl
    ..registerLazySingleton(AppBloc.new)
    // ─── Services ──────────────────────────────────────────────────────────
    ..registerLazySingleton(NotificationService.new)
    ..registerLazySingleton(() => const MediaCompressionService());
}
