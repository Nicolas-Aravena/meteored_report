import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteored_report/config/router/app_router.dart';
import 'package:meteored_report/config/theme/app_theme.dart';
import 'package:meteored_report/presentation/providers/theme_provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future <void> main() async{

  await dotenv.load(fileName: '.env');

  runApp(
    const ProviderScope(
      child: MainApp()
    )
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final isDarkmode = ref.watch(isDarkmodeProvider);
    final selectedColor = ref.watch(selectedColorProvider);
    //final AppTheme appTheme = ref.watch( themeNotifierProvider );

    return  MaterialApp.router(
      title: 'Meteored Report',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: selectedColor, isDarkmode: isDarkmode).getTheme(),
      //theme: appTheme.getTheme(),
    );
  }
}
