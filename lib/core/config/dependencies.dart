part of 'config.dart';

final sl = GetIt.instance;

Future<void> _setupDependencies() async {
  await _core;

  await Future.wait(<Future<void>>[authDependencies]);
}

Future<void> get _core async {
  if (!sl.isRegistered<ThemeBloc>()) {
    sl.registerLazySingleton<ThemeBloc>(ThemeBloc.new);
  }

  if (!sl.isRegistered<PushNotificationService>()) {
    sl.registerLazySingleton<PushNotificationService>(
      PushNotificationService.new,
    );
  }
}
