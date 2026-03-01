import '../../../../core/shared/shared.dart';
import '../../auth.dart';

class SignOutUseCase {
  SignOutUseCase({required this.repository});

  final AuthRepository repository;

  Future<Either<Failure, void>> call() async {
    return repository.signOut();
  }
}
