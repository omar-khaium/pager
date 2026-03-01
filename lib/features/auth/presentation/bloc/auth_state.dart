part of 'auth_bloc.dart';

@immutable
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => <Object?>[];
}

@immutable
final class AuthInitial extends AuthState {
  const AuthInitial();
}

@immutable
final class AuthLoading extends AuthState {
  const AuthLoading();
}

@immutable
final class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

@immutable
final class AuthAuthenticated extends AuthState {
  const AuthAuthenticated({required this.user});

  final AuthUser user;

  @override
  List<Object?> get props => <Object?>[user];
}

@immutable
final class AuthError extends AuthState {
  const AuthError({required this.failure});

  final Failure failure;

  @override
  List<Object?> get props => <Object?>[failure];
}
