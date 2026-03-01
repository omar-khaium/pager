import '../../../../core/shared/shared.dart';
import '../../auth.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pager')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: BlocBuilder<AuthBloc, AuthState>(
                builder: (_, AuthState state) {
                  final bool isLoading = state is AuthLoading;
                  final String status = switch (state) {
                    AuthAuthenticated() => 'Authenticated',
                    AuthUnauthenticated() => 'Unauthenticated',
                    AuthLoading() => 'Loading...',
                    AuthError() => 'Error',
                    AuthInitial() => 'Unknown',
                  };

                  final String? userId = state is AuthAuthenticated
                      ? state.user.id
                      : null;

                  final String? errorMessage = state is AuthError
                      ? state.failure.message
                      : null;

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Auth Status',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            status,
                            key: const Key('auth_status_value'),
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          if (userId != null) ...<Widget>[
                            const SizedBox(height: 12),
                            Text(
                              'User ID: $userId',
                              key: const Key('auth_user_id'),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                          if (errorMessage != null) ...<Widget>[
                            const SizedBox(height: 12),
                            Text(
                              errorMessage,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                            ),
                          ],
                          const SizedBox(height: 24),
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: ElevatedButton(
                                  key: const Key('sign_in_button'),
                                  onPressed: isLoading
                                      ? null
                                      : () {
                                          context.read<AuthBloc>().add(
                                            const SignInAuth(),
                                          );
                                        },
                                  child: const Text('Sign In'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton(
                                  key: const Key('sign_out_button'),
                                  onPressed: isLoading
                                      ? null
                                      : () {
                                          context.read<AuthBloc>().add(
                                            const SignOutAuth(),
                                          );
                                        },
                                  child: const Text('Sign Out'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
