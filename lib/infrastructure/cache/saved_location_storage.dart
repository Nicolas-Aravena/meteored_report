import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meteored_report/infrastructure/models/saved_location_model.dart';

class SavedLocationStorage {
  static const _key = 'saved_locations';

  Future<List<SavedLocation>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_key);
    if (json == null || json.isEmpty) return [];
    final List<dynamic> list = jsonDecode(json);
    return list.map((e) => SavedLocation.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> save(List<SavedLocation> locations) async {
    final prefs = await SharedPreferences.getInstance();
    final json = jsonEncode(locations.map((e) => e.toJson()).toList());
    await prefs.setString(_key, json);
  }
}
