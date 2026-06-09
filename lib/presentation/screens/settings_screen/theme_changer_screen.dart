import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteored_report/config/theme/app_theme.dart';
import 'package:meteored_report/presentation/providers/theme_provider.dart';


class ThemeChangerScreen extends ConsumerWidget {

  static const name = 'theme_changer_screen';

  const ThemeChangerScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {

    final bool isDarkmode = ref.watch(isDarkmodeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme changer'),
        actions: [
          IconButton(
            icon: Icon(isDarkmode ? Icons.dark_mode_outlined : Icons.light_mode_outlined, size: 50,  ),
            
            
            onPressed: (){

              ref.read(isDarkmodeProvider.notifier)
              .update((state) => !state);
              
            }, 
          )
        ],
      ),
      body: _ThemeChangerView(),
    );
  }
}

class _ThemeChangerView extends ConsumerWidget {
  const _ThemeChangerView();

  @override
  Widget build(BuildContext context, ref) {

    final List<AppColor> colors = ref.watch(colorListProvider);
    final int selectedColor = ref.watch(selectedColorProvider);

    return RadioGroup<int>(
      groupValue: selectedColor,
      onChanged: (value) {
        ref.read(selectedColorProvider.notifier).state = value!;
      },
      child: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) {
          final AppColor item = colors[index];

          return RadioListTile<int>(
            value: index,
            title: Row(
              children: [
                CircleAvatar(
                  backgroundColor: item.color,
                  radius: 8,
                ),
                const SizedBox(width: 10),
                Text(item.name),
              ],
            ),
            activeColor: item.color,
          );
        },
      ),
    );
  }
}