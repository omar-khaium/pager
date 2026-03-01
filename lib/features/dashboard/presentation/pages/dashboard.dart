import '../../../../core/shared/shared.dart';
import '../../../auth/auth.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: <Widget>[
          IconButton(
            key: const Key('dashboard_logout_button'),
            onPressed: () {
              context.read<AuthBloc>().add(const SignOutAuth());
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: Center(
        child: Text(
          'Welcome to Dashboard',
          key: const Key('dashboard_title'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}
