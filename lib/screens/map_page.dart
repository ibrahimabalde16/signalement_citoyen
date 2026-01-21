import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatefulWidget {
  final double latitude;
  final double longitude;

  const MapPage({super.key, required this.latitude, required this.longitude});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late GoogleMapController mapController;

  @override
  Widget build(BuildContext context) {
    final LatLng position = LatLng(widget.latitude, widget.longitude);

    return Scaffold(
      appBar: AppBar(title: const Text("Localisation")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: position, zoom: 16),
        markers: {Marker(markerId: const MarkerId("report"), position: position)},
        onMapCreated: (controller) => mapController = controller,
      ),
    );
  }
}
