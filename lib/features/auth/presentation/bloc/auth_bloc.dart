import '../../../../core/shared/shared.dart';
import '../../auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required this.watch, required this.signIn, required this.signOut})
    : super(const AuthInitial()) {
    on<SubscribeAuth>(_onSubscribeAuth);
    on<AuthChanged>(_onAuthChanged);
    on<SignInAuth>(_onSignInAuth);
    on<SignOutAuth>(_onSignOutAuth);
  }

  final WatchAuthUseCase watch;
  final SignInUseCase signIn;
  final SignOutUseCase signOut;

  StreamSubscription<AuthUser?>? _subscription;

  Future<void> _onSubscribeAuth(
    SubscribeAuth event,
    Emitter<AuthState> emit,
  ) async {
    await _subscription?.cancel();

    _subscription = watch().listen((AuthUser? user) {
      add(AuthChanged(user: user));
    });
  }

  void _onAuthChanged(AuthChanged event, Emitter<AuthState> emit) {
    final AuthUser? user = event.user;

    if (user == null) {
      emit(const AuthUnauthenticated());
      return;
    }

    emit(AuthAuthenticated(user: user));
  }

  Future<void> _onSignInAuth(SignInAuth event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final Either<Failure, void> result = await signIn();
    result.fold((Failure failure) => emit(AuthError(failure: failure)), (_) {});
  }

  Future<void> _onSignOutAuth(
    SignOutAuth event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final Either<Failure, void> result = await signOut();
    result.fold((Failure failure) => emit(AuthError(failure: failure)), (_) {});
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    await super.close();
  }
}
