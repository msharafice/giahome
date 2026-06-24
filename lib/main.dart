import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'utils/app_theme.dart';
import 'features/plants/providers/theme_provider.dart';
import 'features/plants/presentation/screens/splash_page.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'گیاهوم',

      // حالت تم فعلی
      themeMode: themeMode,

      // تم روشن
      theme: AppTheme.lightTheme,

      // تم تاریک
      darkTheme: AppTheme.darkTheme,

      home: const SplashPage(),
    );
  }
}