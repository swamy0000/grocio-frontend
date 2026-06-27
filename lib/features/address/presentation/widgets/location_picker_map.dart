import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:grocio/core/location/controllers/map_controller_x.dart';
import 'package:latlong2/latlong.dart';

class LocationPickerMap extends StatefulWidget {
  const LocationPickerMap({
    super.key,
    required this.initialLatitude,
    required this.initialLongitude,
    required this.onCameraIdle,
    this.zoom = 17,
    this.onCurrentLocation,
  });

  final double initialLatitude;
  final double initialLongitude;
  final double zoom;

  final ValueChanged<LatLng> onCameraIdle;

  final VoidCallback? onCurrentLocation;

  @override
  State<LocationPickerMap> createState() => _LocationPickerMapState();
}

class _LocationPickerMapState extends State<LocationPickerMap> {
  late final MapControllerX _controller;

  bool _mapReady = false;

  bool _moving = false;

  Timer? _debounce;

  @override
  void initState() {
    super.initState();

    _controller = MapControllerX();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.moveCamera(
        latitude: widget.initialLatitude,
        longitude: widget.initialLongitude,
        zoom: widget.zoom,
      );

      _controller.listenCameraIdle(
        debounce: const Duration(milliseconds: 500),
        onIdle: (center) async {
          if (!mounted) return;

          setState(() {
            _moving = false;
          });

          widget.onCameraIdle(center);
        },
      );
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _moveCurrentLocation(double latitude, double longitude) {
    _controller.animateCamera(
      latitude: latitude,
      longitude: longitude,
      zoom: 18,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //--------------------------------------------------
        // MAP
        //--------------------------------------------------
        FlutterMap(
          mapController: _controller.controller,
          options: MapOptions(
            initialCenter: LatLng(
              widget.initialLatitude,
              widget.initialLongitude,
            ),
            initialZoom: widget.zoom,

            onMapReady: () {
              _mapReady = true;
            },

            onPositionChanged: (position, hasGesture) {
              if (!_mapReady) return;

              if (!hasGesture) return;

              if (!_moving) {
                setState(() {
                  _moving = true;
                });
              }
            },
          ),

          children: [
            TileLayer(
              urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",

              userAgentPackageName: "com.grocio.customer",
            ),
          ],
        ),

        //--------------------------------------------------
        // CENTER PIN
        //--------------------------------------------------
        IgnorePointer(
          child: Center(
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 180),

              offset: _moving ? const Offset(0, -.35) : Offset.zero,

              child: Icon(
                Icons.location_pin,
                size: 54,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
        ),

        //--------------------------------------------------
        // CURRENT LOCATION FAB
        //--------------------------------------------------
        Positioned(
          right: 16,
          bottom: 24,
          child: SafeArea(
            child: FloatingActionButton.small(
              heroTag: "current_location",
              onPressed: widget.onCurrentLocation,
              child: const Icon(Icons.my_location),
            ),
          ),
        ),

        //--------------------------------------------------
        // ZOOM CONTROLS
        //--------------------------------------------------
        Positioned(
          right: 16,
          top: 16,
          child: SafeArea(
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      _controller.moveCamera(
                        latitude: _controller.center.latitude,
                        longitude: _controller.center.longitude,
                        zoom: _controller.zoom + 1,
                      );
                    },
                    icon: const Icon(Icons.add),
                  ),

                  const Divider(height: 1),

                  IconButton(
                    onPressed: () {
                      _controller.moveCamera(
                        latitude: _controller.center.latitude,
                        longitude: _controller.center.longitude,
                        zoom: _controller.zoom - 1,
                      );
                    },
                    icon: const Icon(Icons.remove),
                  ),
                ],
              ),
            ),
          ),
        ),

        //--------------------------------------------------
        // MAP ATTRIBUTION
        //--------------------------------------------------
        Positioned(
          left: 12,
          bottom: 8,
          child: SafeArea(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text("© OpenStreetMap", style: TextStyle(fontSize: 11)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
