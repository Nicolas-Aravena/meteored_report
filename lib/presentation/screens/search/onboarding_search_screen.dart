import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meteored_report/infrastructure/datasources/geocoding_datasource.dart';
import 'package:meteored_report/infrastructure/models/geo_location_model.dart';
import 'package:meteored_report/infrastructure/models/saved_location_model.dart';
import 'package:meteored_report/presentation/providers/weather/weather_providers.dart';
import 'package:meteored_report/presentation/providers/weather/saved_locations_provider.dart';

class OnboardingSearchScreen extends ConsumerStatefulWidget {
  static const String name = 'onboarding_search_screen';

  const OnboardingSearchScreen({super.key});

  @override
  ConsumerState<OnboardingSearchScreen> createState() =>
      _OnboardingSearchScreenState();
}

class _OnboardingSearchScreenState
    extends ConsumerState<OnboardingSearchScreen> {
  final _searchController = TextEditingController();
  final _datasource = GeocodingDatasource();
  Timer? _debounce;
  List<GeoLocation> _results = [];
  bool _isLoading = false;
  bool _hasSearched = false;
  String? _error;

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _search(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _results = [];
        _isLoading = false;
        _hasSearched = false;
        _error = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _hasSearched = true;
      _error = null;
    });

    try {
      final results = await _datasource.searchLocations(query);
      if (mounted) {
        setState(() {
          _results = results;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Error al buscar: $e';
          _isLoading = false;
        });
      }
    }
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _search(query);
    });
  }

  Future<void> _selectLocation(GeoLocation location) async {
    final query = '${location.latitude},${location.longitude}';
    ref.read(currentLocationProvider.notifier).update(query);
    ref.read(currentLocationNameProvider.notifier).update(location.name);
    ref.read(savedLocationsProvider.notifier).addLocation(
      SavedLocation(name: location.name, query: query),
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_onboarded', true);

    if (mounted) {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(title: const Text('Buscar ubicación')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Icon(Icons.cloud, size: 48, color: Colors.blue),
                  const SizedBox(height: 8),
                  Text(
                    'Selecciona una ubicación para comenzar',
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Ej: Santiago, Londres, Tokyo...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon:
                          _searchController.text.isNotEmpty
                              ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  _search('');
                                  setState(() {
                                    _hasSearched = false;
                                  });
                                },
                              )
                              : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _hasSearched = false;
                      });
                      _onSearchChanged(value);
                    },
                  ),
                ],
              ),
            ),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_searchController.text.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(_error!, style: const TextStyle(color: Colors.red)),
        ),
      );
    }

    if (_hasSearched && _results.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'No se encontraron resultados',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    if (_results.isNotEmpty) {
      return ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _results.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final location = _results[index];
          return ListTile(
            leading: const Icon(Icons.location_on_outlined),
            title: Text(
              location.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              location.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _selectLocation(location),
          );
        },
      );
    }

    return const SizedBox.shrink();
  }
}
