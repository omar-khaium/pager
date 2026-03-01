import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:pager/core/notifications/push_notifications.dart';
import 'package:pager/core/shared/theme/scheme.dart';
import 'package:pager/core/shared/theme/theme_bloc.dart';
import 'package:pager/features/auth/auth.dart';
import 'package:pager/firebase_options.dart';

part 'dependencies.dart';
part 'dependencies/auth.dart';

class AppConfig {
  static Future<void> init() async {
    await _setupDependencies();

    const bool firebaseEnabled = bool.fromEnvironment(
      'FIREBASE_ENABLED',
      defaultValue: false,
    );

    if (!firebaseEnabled) {
      return;
    }

    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }

    await sl<PushNotificationService>().initialize();
  }

  static ThemeData themeData({required ThemeMode mode}) {
    final ThemeScheme theme = mode == ThemeMode.dark
        ? ThemeScheme.dark()
        : ThemeScheme.light();

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: theme.backgroundPrimary,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: theme.backgroundPrimary,
        surfaceTintColor: Colors.transparent,
        foregroundColor: theme.textPrimary,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: theme.link,
        brightness: mode == ThemeMode.dark ? Brightness.dark : Brightness.light,
        primary: theme.link,
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: theme.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: theme.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: theme.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: theme.textSecondary,
        ),
      ),
      cardTheme: CardThemeData(
        color: theme.backgroundSecondary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: theme.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.link),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          elevation: 0,
          backgroundColor: theme.link,
          foregroundColor: Colors.white,
          disabledBackgroundColor: theme.border,
          disabledForegroundColor: theme.textSecondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: .4,
          ),
        ),
      ),
    );
  }
}
