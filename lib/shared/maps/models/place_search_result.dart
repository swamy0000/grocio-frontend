class PlaceSearchResult {
  const PlaceSearchResult({
    required this.title,
    required this.subtitle,
    required this.latitude,
    required this.longitude,
    this.placeId,
  });

  final String title;
  final String subtitle;

  final double latitude;
  final double longitude;

  final String? placeId;
}