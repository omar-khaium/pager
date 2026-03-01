import '../../../../core/shared/shared.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/auth_shell.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _rememberMe = true;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();
    context.read<AuthBloc>().add(const SignInAuth());
  }

  void _forgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Forgot password flow will be added in next iteration.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      icon: Icons.lock_open_rounded,
      title: 'Welcome back',
      subtitle: 'Sign in with your username and password to continue.',
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (_, AuthState state) {
          final bool isLoading = state is AuthLoading;
          final String? errorMessage = state is AuthError
              ? state.failure.message
              : null;

          return Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (errorMessage != null) ...<Widget>[
                  _AuthErrorMessage(message: errorMessage),
                  const SizedBox(height: 14),
                ],
                TextFormField(
                  key: const Key('login_username_field'),
                  controller: _usernameController,
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    hintText: 'Enter your username',
                  ),
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Username is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  key: const Key('login_password_field'),
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                      ),
                    ),
                  ),
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final bool compactActions = constraints.maxWidth < 430;

                    final Widget rememberMe = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Checkbox(
                          value: _rememberMe,
                          onChanged: (bool? value) {
                            setState(() => _rememberMe = value ?? false);
                          },
                        ),
                        const Text('Remember me'),
                      ],
                    );

                    final Widget forgotPassword = TextButton(
                      key: const Key('forgot_password_button'),
                      onPressed: _forgotPassword,
                      child: const Text('Forgot password?'),
                    );

                    if (compactActions) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          rememberMe,
                          Align(
                            alignment: Alignment.centerLeft,
                            child: forgotPassword,
                          ),
                        ],
                      );
                    }

                    return Row(
                      children: <Widget>[
                        rememberMe,
                        const Spacer(),
                        forgotPassword,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  key: const Key('sign_in_button'),
                  onPressed: isLoading ? null : _submit,
                  icon: isLoading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.login_rounded, size: 18),
                  label: Text(isLoading ? 'SIGNING IN...' : 'SIGN IN'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  key: const Key('go_to_register_button'),
                  onPressed: () => context.go(AppRoutes.register),
                  icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
                  label: const Text('Register'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AuthErrorMessage extends StatelessWidget {
  const _AuthErrorMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: colors.error.withValues(alpha: .08),
        border: Border.all(color: colors.error.withValues(alpha: .2)),
      ),
      child: Text(
        message,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: colors.error),
      ),
    );
  }
}
