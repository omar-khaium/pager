import 'dart:async';

import '../../auth.dart';

class AuthLocalDataSourceImpl extends AuthLocalDataSource {
  final StreamController<AuthUser?> _controller =
      StreamController<AuthUser?>.broadcast();

  AuthUser? _user;

  @override
  Stream<AuthUser?> watch() async* {
    yield _user;
    yield* _controller.stream;
  }

  @override
  Future<void> signInAnonymously() async {
    _user = AuthUserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      displayName: 'Guest',
    );
    _controller.add(_user);
  }

  @override
  Future<void> signOut() async {
    _user = null;
    _controller.add(_user);
  }

  @override
  Future<void> dispose() async {
    await _controller.close();
  }
}
