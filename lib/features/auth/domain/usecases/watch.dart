import '../../auth.dart';

class WatchAuthUseCase {
  WatchAuthUseCase({required this.repository});

  final AuthRepository repository;

  Stream<AuthUser?> call() {
    return repository.watch();
  }
}
