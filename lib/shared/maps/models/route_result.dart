import 'delivery_eta.dart';
import 'route_point.dart';

class RouteResult {
  const RouteResult({
    required this.points,
    required this.eta,
  });

  final List<RoutePoint> points;
  final DeliveryEta eta;
}