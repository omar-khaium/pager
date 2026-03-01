import '../../../../core/shared/shared.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Stream<AuthUser?> watch();

  Future<Either<Failure, void>> signInAnonymously();

  Future<Either<Failure, void>> signOut();
}
