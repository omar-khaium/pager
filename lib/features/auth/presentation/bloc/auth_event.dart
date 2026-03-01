part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class SubscribeAuth extends AuthEvent {
  const SubscribeAuth();
}

final class AuthChanged extends AuthEvent {
  const AuthChanged({required this.user});

  final AuthUser? user;

  @override
  List<Object?> get props => <Object?>[user];
}

final class SignInAuth extends AuthEvent {
  const SignInAuth();
}

final class SignOutAuth extends AuthEvent {
  const SignOutAuth();
}
