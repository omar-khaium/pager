import '../../shared/shared.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState()) {
    on<ToggleTheme>((ToggleTheme event, Emitter<ThemeState> emit) {
      final ThemeMode nextMode = state.mode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
      emit(state.copyWith(mode: nextMode));
    });

    on<SetThemeMode>((SetThemeMode event, Emitter<ThemeState> emit) {
      emit(state.copyWith(mode: event.mode));
    });
  }
}
