import '../../auth.dart';

abstract class AuthLocalDataSource {
  Stream<AuthUser?> watch();

  Future<void> signInAnonymously();

  Future<void> signOut();

  Future<void> dispose();
}
