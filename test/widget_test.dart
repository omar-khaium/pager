import 'package:flutter_test/flutter_test.dart';
import 'package:pager/core/shared/shared.dart';
import 'package:pager/features/auth/auth.dart';
import 'package:pager/main.dart';

void main() {
  setUpAll(() async {
    await AppConfig.init();
  });

  tearDownAll(() async {
    await sl.reset(dispose: true);
  });

  testWidgets('shows unauthenticated status by default', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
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

    await tester.pumpAndSettle();

    expect(find.text('Unauthenticated'), findsOneWidget);
    expect(find.byKey(const Key('sign_in_button')), findsOneWidget);
  });
}
