import 'package:flutter/material.dart';

class WidgetPosition {
  const WidgetPosition._();

  /// Returns global rectangle of any widget
  static Rect? fromKey(GlobalKey key) {
    final context = key.currentContext;

    if (context == null) return null;

    final renderObject = context.findRenderObject();

    if (renderObject is! RenderBox) {
      return null;
    }

    final offset = renderObject.localToGlobal(Offset.zero);

    return Rect.fromLTWH(
      offset.dx,
      offset.dy,
      renderObject.size.width,
      renderObject.size.height,
    );
  }

  /// Returns center point of widget
  static Offset? center(GlobalKey key) {
    final rect = fromKey(key);

    if (rect == null) return null;

    return rect.center;
  }

  /// Returns top-left point
  static Offset? topLeft(GlobalKey key) {
    return fromKey(key)?.topLeft;
  }

  /// Returns bottom-center point
  static Offset? bottomCenter(GlobalKey key) {
    final rect = fromKey(key);

    if (rect == null) return null;

    return Offset(
      rect.center.dx,
      rect.bottom,
    );
  }
}