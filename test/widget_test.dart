import 'package:flutter_test/flutter_test.dart';
import 'package:pager/core/shared/shared.dart';
import 'package:pager/features/auth/auth.dart';
import 'package:pager/main.dart';

void main() {
  setUpAll(() async {
    await AppConfig.init();
  });

  testWidgets('redirects to auth when unauthenticated', (
    WidgetTester tester,
  ) async {
    final ThemeBloc themeBloc = sl<ThemeBloc>();
    final AuthBloc authBloc = sl<AuthBloc>()..add(const SubscribeAuth());
    final GoRouter router = createRouter(authBloc: authBloc);
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: <BlocProvider<dynamic>>[
          BlocProvider<ThemeBloc>.value(value: themeBloc),
          BlocProvider<AuthBloc>.value(value: authBloc),
        ],
        child: MainApp(router: router),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byKey(const Key('sign_in_button')), findsOneWidget);
    expect(find.byKey(const Key('go_to_register_button')), findsOneWidget);
  });
}
