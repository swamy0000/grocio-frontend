import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/location/models/map_result.dart';
import '../../../../core/location/providers/map_provider.dart';

import '../widgets/location_picker_map.dart';

class MapPickerScreen extends StatefulWidget {
  const MapPickerScreen({super.key});

  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  bool _loading = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCurrentLocation();
    });
  }

  Future<void> _loadCurrentLocation() async {
    final provider = context.read<MapProvider>();

    setState(() {
      _loading = true;
    });

    await provider.loadCurrentLocation();

    if (!mounted) return;

    setState(() {
      _loading = false;
    });

    if (provider.errorMessage != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(provider.errorMessage!)));
    }
  }

  Future<void> _cameraIdle(double latitude, double longitude) async {
    final provider = context.read<MapProvider>();

    await provider.updateLocation(latitude: latitude, longitude: longitude);
  }

  @override
  Widget build(BuildContext context) {
    return Selector<MapProvider, MapResult?>(
      selector: (_, provider) => provider.selectedLocation,
      builder: (_, location, __) {
        final provider = context.read<MapProvider>();

        if (_loading || location == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text("Choose Delivery Location")),

          body: Column(
            children: [
              Expanded(
                child: LocationPickerMap(
                  initialLatitude: location.latitude,

                  initialLongitude: location.longitude,

                  onCurrentLocation: _loadCurrentLocation,

                  onCameraIdle: (center) {
                    _cameraIdle(center.latitude, center.longitude);
                  },
                ),
              ), //--------------------------------------------------

              // BOTTOM CARD
              //--------------------------------------------------
              SafeArea(
                top: false,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,

                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),

                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 12,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Theme.of(context).colorScheme.primary,
                          ),

                          const SizedBox(width: 8),

                          const Expanded(
                            child: Text(
                              "Selected Location",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          if (provider.isLoading)
                            const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      Text(
                        location.formattedAddress,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          if (location.city.isNotEmpty)
                            Chip(label: Text(location.city)),

                          const SizedBox(width: 8),

                          if (location.pincode.isNotEmpty)
                            Chip(label: Text(location.pincode)),
                        ],
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 52,

                        child: FilledButton.icon(
                          icon: const Icon(Icons.check_circle),

                          label: const Text("Confirm Location"),

                          onPressed: () {
                            context.pop<MapResult>(location);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
