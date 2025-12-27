import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class CityMapScreen extends StatefulWidget {
  const CityMapScreen({super.key});

  @override
  State<CityMapScreen> createState() => _CityMapScreenState();
}

class _CityMapScreenState extends State<CityMapScreen> {
  LatLng? selected;

  @override
  void initState() {
    super.initState();
    Permission.location.request();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select City")),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(20.5937, 78.9629),
          zoom: 5,
        ),
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        onTap: (latLng) => setState(() => selected = latLng),
        markers: selected == null
            ? {}
            : {Marker(markerId: const MarkerId("m1"), position: selected!)},
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.cloud),
        onPressed: () {
          if (selected != null) {
            Navigator.pushNamed(context, '/weather', arguments: selected);
          }
        },
      ),
    );
  }
}
