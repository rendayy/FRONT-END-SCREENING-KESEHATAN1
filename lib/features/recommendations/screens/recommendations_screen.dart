import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import '../../auth/providers/auth_provider.dart';
import '../../map/providers/location_provider.dart';
import '../providers/recommendation_provider.dart';
import 'package:screening_kesehatan_android/widgets/common_widgets.dart';

class RecommendationsScreen extends StatefulWidget {
  final int? responseId;
  final String? riskLevel;

  const RecommendationsScreen({Key? key, this.responseId, this.riskLevel})
    : super(key: key);

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  LatLng? _currentLocation;
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final provider = context.read<RecommendationProvider>();
    final locationProvider = context.read<LocationProvider>();
    final authProvider = context.read<AuthProvider>();

    // Get current location
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);
      });

      await _requestOverpass(
        provider: provider,
        locationProvider: locationProvider,
        authProvider: authProvider,
      );
    } catch (e) {
      debugPrint('Error getting location: $e');
    }
  }

  Future<void> _requestOverpass({
    required RecommendationProvider provider,
    required LocationProvider locationProvider,
    required AuthProvider authProvider,
  }) async {
    final current = _currentLocation;
    if (current == null) return;

    final userId = authProvider.currentUser?['id'];
    if (userId is! int) {
      debugPrint('User belum login atau tidak valid');
      return;
    }

    final saved = await locationProvider.createLocation(
      userId: userId,
      latitude: current.latitude,
      longitude: current.longitude,
    );

    if (saved) {
      final radii = <double>[5000, 10000, 20000, 30000];
      for (final radius in radii) {
        await provider.getOverpassRecommendations(
          latitude: current.latitude,
          longitude: current.longitude,
          radius: radius,
          serviceType: 'hospital',
        );
        debugPrint(
          'Overpass providers count: ${provider.serviceProviders.length} (radius: $radius)',
        );
        if (provider.serviceProviders.isNotEmpty) {
          break;
        }
      }
    } else {
      debugPrint('Failed to save location: ${locationProvider.errorMessage}');
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekomendasi & Layanan'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Rekomendasi'),
            Tab(text: 'Peta Layanan'),
          ],
        ),
      ),
      body: Consumer<RecommendationProvider>(
        builder: (context, provider, _) {
          return TabBarView(
            controller: _tabController,
            children: [
              _buildRecommendationsTab(provider),
              _buildMapTab(provider),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRecommendationsTab(RecommendationProvider provider) {
    if (provider.isLoading) {
      return const LoadingWidget(message: 'Memuat rekomendasi...');
    }

    if (provider.errorMessage != null) {
      return AppErrorWidget(
        message: provider.errorMessage!,
        onRetry: () {
          if (_currentLocation == null) {
            _loadInitialData();
            return;
          }
          _requestOverpass(
            provider: context.read<RecommendationProvider>(),
            locationProvider: context.read<LocationProvider>(),
            authProvider: context.read<AuthProvider>(),
          );
        },
      );
    }

    if (provider.serviceProviders.isNotEmpty) {
      return _buildServiceProvidersList(provider.serviceProviders);
    }

    return const EmptyWidget(
      message: 'Tidak ada rekomendasi tersedia',
      icon: Icons.lightbulb_outline,
    );
  }

  Widget _buildServiceProvidersList(List<Map<String, dynamic>> providers) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: providers.length,
      itemBuilder: (context, index) {
        final provider = providers[index];
        final title =
            provider['name'] ??
            _readTag(provider, 'name') ??
            'Layanan Kesehatan';
        final type = provider['type'] ?? provider['service_type'];
        final address = provider['address'];
        final distance = provider['distance_km'];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title.toString(),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    if (type != null)
                      Chip(
                        label: Text(type.toString()),
                        backgroundColor: Theme.of(
                          context,
                        ).primaryColor.withOpacity(0.1),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (address != null)
                  Text(
                    address.toString(),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                if (distance != null)
                  Text(
                    'Jarak: ${distance.toString()} km',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMapTab(RecommendationProvider provider) {
    if (_currentLocation == null) {
      return const LoadingWidget(message: 'Mendapatkan lokasi Anda...');
    }

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(center: _currentLocation!, zoom: 13),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.app',
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: _currentLocation!,
              width: 40,
              height: 40,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(Icons.location_on, color: Colors.white),
              ),
            ),
            ...provider.serviceProviders
                .asMap()
                .entries
                .map((entry) {
                  final provider = entry.value;
                  final lat = provider['latitude'] ?? provider['lat'];
                  final lng = provider['longitude'] ?? provider['lng'];

                  if (lat == null || lng == null) return null;

                  return Marker(
                    point: LatLng(lat.toDouble(), lng.toDouble()),
                    width: 40,
                    height: 40,
                    child: GestureDetector(
                      onTap: () {
                        _showProviderInfo(provider);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.local_hospital,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                })
                .whereType<Marker>()
                .toList(),
          ],
        ),
      ],
    );
  }

  String? _readTag(Map<String, dynamic> provider, String key) {
    final tags = provider['tags'];
    if (tags is Map) {
      return tags[key]?.toString();
    }
    return null;
  }

  void _showProviderInfo(Map<String, dynamic> provider) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                provider['name'] ??
                    _readTag(provider, 'name') ??
                    'Penyedia Layanan',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (provider['address'] != null) ...[
                const SizedBox(height: 8),
                Text(
                  'Alamat: ${provider['address']}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
              if (provider['distance_km'] != null) ...[
                const SizedBox(height: 8),
                Text(
                  'Jarak: ${provider['distance_km']} km',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tutup'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
