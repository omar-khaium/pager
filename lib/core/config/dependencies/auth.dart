part of '../config.dart';

Future<void> get authDependencies async {
  //! ----------------- Bloc -----------------
  if (!sl.isRegistered<AuthBloc>()) {
    sl.registerLazySingleton<AuthBloc>(
      () => AuthBloc(watch: sl(), signIn: sl(), signOut: sl()),
      dispose: (AuthBloc bloc) => bloc.close(),
    );
  }

  //! ----------------- UseCase -----------------
  if (!sl.isRegistered<WatchAuthUseCase>()) {
    sl.registerFactory<WatchAuthUseCase>(
      () => WatchAuthUseCase(repository: sl()),
    );
  }
  if (!sl.isRegistered<SignInUseCase>()) {
    sl.registerFactory<SignInUseCase>(() => SignInUseCase(repository: sl()));
  }
  if (!sl.isRegistered<SignOutUseCase>()) {
    sl.registerFactory<SignOutUseCase>(() => SignOutUseCase(repository: sl()));
  }

  //! ----------------- Repository -----------------
  if (!sl.isRegistered<AuthRepository>()) {
    sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(local: sl()),
    );
  }

  //! ----------------- Data sources -----------------
  if (!sl.isRegistered<AuthLocalDataSource>()) {
    sl.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(),
      dispose: (AuthLocalDataSource source) => source.dispose(),
    );
  }
}
