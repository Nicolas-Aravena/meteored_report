import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meteored_report/presentation/providers/weather/weather_providers.dart';

class SavedLocationScreen extends ConsumerWidget {
  static const String name = 'saved_location';

  const SavedLocationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocation = ref.watch(currentLocationProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Ubicaciones guardadas')),
      body: _ButtonsView(currentLocation: currentLocation),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () => context.pop(),
      ),
    );
  }
}

class _ButtonsView extends ConsumerWidget {
  final String currentLocation;

  const _ButtonsView({required this.currentLocation});

  void _selectLocation(BuildContext context, WidgetRef ref, String location) {
    ref.read(currentLocationProvider.notifier).update(location);
    ref.read(currentLocationNameProvider.notifier).update(location);
    context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          spacing: 10,
          children: [
            _LocationButton(
              label: 'Pitrufquen',
              isActive: currentLocation == 'Pitrufquen' || currentLocation == 'pitrufquen',
              onPressed: () => _selectLocation(context, ref, 'Pitrufquen'),
            ),
            _LocationButton(
              label: 'Santiago',
              isActive: currentLocation == 'Santiago',
              onPressed: () => _selectLocation(context, ref, 'Santiago'),
            ),
            _LocationButton(
              label: 'Mawidanshe',
              isActive: currentLocation == 'Mawidanshe',
              onPressed: () => _selectLocation(context, ref, 'Mawidanshe'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onPressed;

  const _LocationButton({
    required this.label,
    required this.isActive,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      child: isActive
          ? FilledButton.icon(
              onPressed: onPressed,
              icon: Icon(Icons.circle_rounded, color: colors.primary),
              label: Text(label),
            )
          : ElevatedButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.circle_outlined),
              label: Text(label),
            ),
    );
  }
}
