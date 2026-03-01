import 'core/shared/shared.dart';
import 'features/auth/auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppConfig.init();

  runApp(
    MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<ThemeBloc>(create: (_) => sl<ThemeBloc>()),
        BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>()..add(const SubscribeAuth()),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (_, ThemeState state) {
        return MaterialApp(
          title: 'Pager',
          debugShowCheckedModeBanner: false,
          themeMode: state.mode,
          theme: AppConfig.themeData(mode: ThemeMode.light),
          darkTheme: AppConfig.themeData(mode: ThemeMode.dark),
          home: const AuthPage(),
        );
      },
    );
  }
}
