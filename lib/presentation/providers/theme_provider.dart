import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meteored_report/config/theme/app_theme.dart';

final colorListProvider = Provider<List<AppColor>>((ref) {
  return colorList;
});

final isDarkmodeProvider = StateProvider((ref) => false);

final selectedColorProvider = StateProvider((ref) => 0);

/*
final themeNotifierProvider = StateNotifierProvider < ThemeNotifier, AppTheme > ((ref) =>  ThemeNotifier());

class ThemeNotifier extends StateNotifier <AppTheme> {

  ThemeNotifier(): super(AppTheme());

  void toggleDarkmode() {

    state.isDarkmode = ;

  }

  void changeColorIndex( int colorIndex ) {

  }


}

*/
