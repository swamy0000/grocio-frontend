import 'dart:math';

class DistanceCalculator {
  static const double _radius =
      6371000;

  static double meters({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    final dLat =
        _radians(endLat - startLat);

    final dLng =
        _radians(endLng - startLng);

    final a =
        pow(sin(dLat / 2), 2) +
            cos(_radians(startLat)) *
                cos(_radians(endLat)) *
                pow(sin(dLng / 2), 2);

    final c =
        2 *
            atan2(
              sqrt(a),
              sqrt(1 - a),
            );

    return _radius * c;
  }

  static double kilometers({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    return meters(
          startLat: startLat,
          startLng: startLng,
          endLat: endLat,
          endLng: endLng,
        ) /
        1000;
  }

  static double _radians(
    double degree,
  ) {
    return degree * pi / 180;
  }
}