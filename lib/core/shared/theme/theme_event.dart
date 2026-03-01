part of 'theme_bloc.dart';

sealed class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class ToggleTheme extends ThemeEvent {
  const ToggleTheme();
}

final class SetThemeMode extends ThemeEvent {
  const SetThemeMode({required this.mode});

  final ThemeMode mode;

  @override
  List<Object?> get props => <Object?>[mode];
}
