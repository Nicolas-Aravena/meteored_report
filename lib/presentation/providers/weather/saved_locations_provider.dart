import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteored_report/infrastructure/cache/saved_location_storage.dart';
import 'package:meteored_report/infrastructure/models/saved_location_model.dart';

final savedLocationStorageProvider = Provider<SavedLocationStorage>((ref) {
  return SavedLocationStorage();
});

class SavedLocationsNotifier extends AsyncNotifier<List<SavedLocation>> {
  @override
  Future<List<SavedLocation>> build() async {
    final storage = ref.watch(savedLocationStorageProvider);
    final locations = await storage.load();
    if (locations.isEmpty) {
      return _defaultLocations();
    }
    return locations;
  }

  List<SavedLocation> _defaultLocations() {
    return [
      SavedLocation(name: 'Pitrufquen', query: 'Pitrufquen'),
      SavedLocation(name: 'Santiago', query: 'Santiago'),
      SavedLocation(name: 'Mawidanshe', query: 'Mawidanshe'),
    ];
  }

  Future<void> addLocation(SavedLocation location) async {
    final storage = ref.read(savedLocationStorageProvider);
    final current = <SavedLocation>[...state.value ?? []];
    final exists = current.any(
      (l) => l.query.toLowerCase() == location.query.toLowerCase(),
    );
    if (exists) return;
    current.add(location);
    await storage.save(current);
    state = AsyncData(current);
  }
}

final savedLocationsProvider =
    AsyncNotifierProvider<SavedLocationsNotifier, List<SavedLocation>>(
  SavedLocationsNotifier.new,
);
