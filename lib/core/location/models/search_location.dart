

class SearchLocation {
  const SearchLocation({
    required this.title,
    required this.subtitle,
    required this.latitude,
    required this.longitude,
  });

  final String title;

  final String subtitle;

  final double latitude;

  final double longitude;

  @override
  String toString() {
    return title;
  }

@override
bool operator ==(Object other) =>
    identical(this, other) ||
    other is SearchLocation &&
        latitude == other.latitude &&
        longitude == other.longitude;

  @override
  int get hashCode => Object.hash(latitude, longitude);
}
