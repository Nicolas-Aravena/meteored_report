import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meteored_report/config/router/app_router.dart';
import 'package:meteored_report/config/theme/app_theme.dart';
import 'package:meteored_report/presentation/providers/theme_provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  final prefs = await SharedPreferences.getInstance();
  final hasOnboarded = prefs.getBool('has_onboarded') ?? false;

  runApp(
    ProviderScope(
      child: MainApp(hasOnboarded: hasOnboarded),
    ),
  );
}

class MainApp extends ConsumerWidget {
  final bool hasOnboarded;

  const MainApp({super.key, required this.hasOnboarded});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkmode = ref.watch(isDarkmodeProvider);
    final selectedColor = ref.watch(selectedColorProvider);

    return MaterialApp.router(
      title: 'Meteored Report',
      routerConfig: appRouter(hasOnboarded),
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: selectedColor, isDarkmode: isDarkmode).getTheme(),
    );
  }
}
