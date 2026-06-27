import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/location/models/search_location.dart';
import '../../../../core/location/providers/map_provider.dart';

class LocationSearchScreen extends StatefulWidget {
  const LocationSearchScreen({super.key});

  @override
  State<LocationSearchScreen> createState() => _LocationSearchScreenState();
}

class _LocationSearchScreenState extends State<LocationSearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();

    _searchController.dispose();

    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;

      context.read<MapProvider>().search(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Location")),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),

            child: SearchBar(
              controller: _searchController,

              hintText: "Search address",

              leading: const Icon(Icons.search),

              onChanged: _onSearchChanged,
            ),
          ),

          Expanded(
            child: Consumer<MapProvider>(
              builder: (_, provider, __) {
                //--------------------------------------------------
                // LOADING
                //--------------------------------------------------

                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                //--------------------------------------------------
                // ERROR
                //--------------------------------------------------

                if (provider.errorMessage != null &&
                    provider.searchResults.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.location_off, size: 70),

                          const SizedBox(height: 16),

                          Text(
                            provider.errorMessage!,
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 20),

                          FilledButton.icon(
                            onPressed: () {
                              provider.search(_searchController.text);
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text("Retry"),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                //--------------------------------------------------
                // INITIAL STATE
                //--------------------------------------------------

                if (_searchController.text.trim().isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search, size: 72, color: Colors.grey),

                        SizedBox(height: 16),

                        Text("Search for your delivery location"),
                      ],
                    ),
                  );
                }

                //--------------------------------------------------
                // NO RESULTS
                //--------------------------------------------------

                if (provider.searchResults.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_searching,
                          size: 72,
                          color: Colors.grey,
                        ),

                        SizedBox(height: 16),

                        Text("No locations found"),
                      ],
                    ),
                  );
                }

                //--------------------------------------------------
                // RESULTS
                //--------------------------------------------------

                return ListView.separated(
                  padding: const EdgeInsets.only(bottom: 16),

                  itemCount: provider.searchResults.length,

                  separatorBuilder: (_, __) => const Divider(height: 1),

                  itemBuilder: (context, index) {
                    final location = provider.searchResults[index];

                    return ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.location_on),
                      ),

                      title: Text(
                        location.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      subtitle: Text(
                        location.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      trailing: const Icon(Icons.chevron_right),

                      onTap: () {
                        context.pop<SearchLocation>(location);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
