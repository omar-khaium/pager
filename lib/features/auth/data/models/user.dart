import '../../auth.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({required super.id, super.displayName});

  factory AuthUserModel.fromMap(Map<String, dynamic> map) {
    return AuthUserModel(
      id: map['id'] as String,
      displayName: map['displayName'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'displayName': displayName};
  }
}
