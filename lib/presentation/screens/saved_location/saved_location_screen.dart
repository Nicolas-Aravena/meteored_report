import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meteored_report/infrastructure/models/saved_location_model.dart';
import 'package:meteored_report/presentation/providers/weather/weather_providers.dart';
import 'package:meteored_report/presentation/providers/weather/saved_locations_provider.dart';

class SavedLocationScreen extends ConsumerWidget {
  static const String name = 'saved_location';

  const SavedLocationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedAsync = ref.watch(savedLocationsProvider);
    final currentLocation = ref.watch(currentLocationProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Ubicaciones guardadas')),
      body: savedAsync.when(
        data: (locations) => _ButtonsView(
          locations: locations,
          currentLocation: currentLocation,
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () => context.pop(),
      ),
    );
  }
}

class _ButtonsView extends ConsumerWidget {
  final List<SavedLocation> locations;
  final String currentLocation;

  const _ButtonsView({
    required this.locations,
    required this.currentLocation,
  });

  void _selectLocation(BuildContext context, WidgetRef ref, SavedLocation loc) {
    ref.read(currentLocationProvider.notifier).update(loc.query);
    ref.read(currentLocationNameProvider.notifier).update(loc.name);
    context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (locations.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bookmark_border, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'Busca una ubicación para guardarla',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      itemCount: locations.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final loc = locations[index];
        final isActive = loc.query.toLowerCase() == currentLocation.toLowerCase();
        return _LocationButton(
          label: loc.name,
          isActive: isActive,
          onPressed: () => _selectLocation(context, ref, loc),
        );
      },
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
