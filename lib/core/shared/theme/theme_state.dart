part of 'theme_bloc.dart';

@immutable
final class ThemeState extends Equatable {
  const ThemeState({this.mode = ThemeMode.light});

  final ThemeMode mode;

  ThemeState copyWith({ThemeMode? mode}) {
    return ThemeState(mode: mode ?? this.mode);
  }

  @override
  List<Object?> get props => <Object?>[mode];
}
