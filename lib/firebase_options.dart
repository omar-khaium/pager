import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Placeholder Firebase options.
///
/// Replace this file by running:
/// flutterfire configure
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError('Unsupported platform for Firebase options.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD8CzKKXsClxJrdimz0Cm-1GOzXZy8aE_E',
    appId: '1:338811638811:web:21d61c0a1c4b07fbe2d4be',
    messagingSenderId: '338811638811',
    projectId: 'pager-csm',
    authDomain: 'pager-csm.firebaseapp.com',
    storageBucket: 'pager-csm.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBBCK08-25r503DkEGxcbj6JGoqPtYiCq4',
    appId: '1:338811638811:android:2061cd136a624d08e2d4be',
    messagingSenderId: '338811638811',
    projectId: 'pager-csm',
    storageBucket: 'pager-csm.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyA4kJCHp9zjiF1DQ8dhOIhEdwcubcD594g',
    appId: '1:338811638811:ios:15e830edb078d193e2d4be',
    messagingSenderId: '338811638811',
    projectId: 'pager-csm',
    storageBucket: 'pager-csm.firebasestorage.app',
    iosBundleId: 'bd.omark.lab.pager',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyA4kJCHp9zjiF1DQ8dhOIhEdwcubcD594g',
    appId: '1:338811638811:ios:15e830edb078d193e2d4be',
    messagingSenderId: '338811638811',
    projectId: 'pager-csm',
    storageBucket: 'pager-csm.firebasestorage.app',
    iosBundleId: 'bd.omark.lab.pager',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyD8CzKKXsClxJrdimz0Cm-1GOzXZy8aE_E',
    appId: '1:338811638811:web:3193ae0f26128f47e2d4be',
    messagingSenderId: '338811638811',
    projectId: 'pager-csm',
    authDomain: 'pager-csm.firebaseapp.com',
    storageBucket: 'pager-csm.firebasestorage.app',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'REPLACE_WITH_FIREBASE_API_KEY',
    appId: 'REPLACE_WITH_FIREBASE_LINUX_APP_ID',
    messagingSenderId: 'REPLACE_WITH_FIREBASE_SENDER_ID',
    projectId: 'REPLACE_WITH_FIREBASE_PROJECT_ID',
    storageBucket: 'REPLACE_WITH_FIREBASE_PROJECT_ID.firebasestorage.app',
  );
}
