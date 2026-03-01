import '../../../../core/shared/shared.dart';

class AuthUser extends Equatable {
  const AuthUser({required this.id, this.displayName});

  final String id;
  final String? displayName;

  @override
  List<Object?> get props => <Object?>[id, displayName];
}
