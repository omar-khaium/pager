import 'core/shared/shared.dart';
import 'features/auth/auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppConfig.init();

  final ThemeBloc themeBloc = sl<ThemeBloc>();
  final AuthBloc authBloc = sl<AuthBloc>()..add(const SubscribeAuth());
  final GoRouter router = createRouter(authBloc: authBloc);

  runApp(
    MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<ThemeBloc>.value(value: themeBloc),
        BlocProvider<AuthBloc>.value(value: authBloc),
      ],
      child: MainApp(router: router),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({required this.router, super.key});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (_, ThemeState state) {
        return MaterialApp.router(
          title: 'Pager',
          debugShowCheckedModeBanner: false,
          themeMode: state.mode,
          theme: AppConfig.themeData(mode: ThemeMode.light),
          darkTheme: AppConfig.themeData(mode: ThemeMode.dark),
          routerConfig: router,
        );
      },
    );
  }
}
