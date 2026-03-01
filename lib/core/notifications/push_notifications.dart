import '../shared/shared.dart';

class PushNotificationService {
  StreamSubscription<RemoteMessage>? _subscription;

  Future<void> initialize({
    bool requestPermission = true,
    bool listenToMessages = true,
  }) async {
    final FirebaseMessaging messaging = FirebaseMessaging.instance;

    await messaging.setAutoInitEnabled(true);

    if (requestPermission) {
      await messaging.requestPermission(alert: true, badge: true, sound: true);
    }

    final String? token = await messaging.getToken();
    debugPrint('FCM token: $token');

    if (listenToMessages) {
      _subscription ??= FirebaseMessaging.onMessage.listen(
        _onForegroundMessage,
      );
    }
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  void _onForegroundMessage(RemoteMessage message) {
    final String title = message.notification?.title ?? 'No title';
    debugPrint('Foreground notification received: $title');
  }
}
