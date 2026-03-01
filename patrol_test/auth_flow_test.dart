import 'package:flutter_test/flutter_test.dart';
import 'package:pager/main.dart' as app;
import 'package:patrol/patrol.dart';

void main() {
  patrolTest('sign in and sign out flow', ($) async {
    await app.main();
    await $.pumpAndSettle();

    expect($(#auth_status_value).text, 'Unauthenticated');

    await $(#sign_in_button).tap();
    await $.pumpAndSettle();

    expect($(#auth_status_value).text, 'Authenticated');

    await $(#sign_out_button).tap();
    await $.pumpAndSettle();

    expect($(#auth_status_value).text, 'Unauthenticated');
  });
}
