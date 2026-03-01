import '../../../../core/shared/shared.dart';
import '../../auth.dart';

class AuthRepositoryImpl extends AuthRepository {
  AuthRepositoryImpl({required this.local});

  final AuthLocalDataSource local;

  @override
  Stream<AuthUser?> watch() {
    return local.watch();
  }

  @override
  Future<Either<Failure, void>> signInAnonymously() async {
    try {
      await local.signInAnonymously();
      return const Right(null);
    } catch (error) {
      return Left(UnknownFailure(message: error.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await local.signOut();
      return const Right(null);
    } catch (error) {
      return Left(UnknownFailure(message: error.toString()));
    }
  }
}
