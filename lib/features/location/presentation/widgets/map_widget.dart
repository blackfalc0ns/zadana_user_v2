import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:multivendorsapp/core/theme/colors.dart';
import '../cubits/location_cubit.dart';
import '../../../../core/utils/extensions/context_ext.dart';

/// ── Map Widget Component ──
class MapWidget extends StatelessWidget {
  final MapController mapController;
  final ll.LatLng initialPosition;
  final Function(ll.LatLng) onPositionChanged;

  const MapWidget({
    super.key,
    required this.mapController,
    required this.initialPosition,
    required this.onPositionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: initialPosition,
        initialZoom: 13.0,
        onPositionChanged: (camera, hasGesture) {
          if (hasGesture) {
            onPositionChanged(camera.center);
          }
        },
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.zadana.user',
        ),
      ],
    );
  }
}
