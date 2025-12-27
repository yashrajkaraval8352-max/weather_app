import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class CurrentLocationMapScreen extends StatefulWidget {
  const CurrentLocationMapScreen({super.key});

  @override
  State<CurrentLocationMapScreen> createState() =>
      _CurrentLocationMapScreenState();
}

class _CurrentLocationMapScreenState
    extends State<CurrentLocationMapScreen> {
  LatLng? current;

  @override
  void initState() {
    super.initState();
    getLocation();
  }

  Future<void> getLocation() async {
    await Permission.location.request();
    Position pos = await Geolocator.getCurrentPosition();
    setState(() => current = LatLng(pos.latitude, pos.longitude));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Current Location")),
      body: current == null
          ? const Center(child: CircularProgressIndicator())
          : GoogleMap(
              initialCameraPosition:
                  CameraPosition(target: current!, zoom: 15),
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              markers: {
                Marker(markerId: const MarkerId("c"), position: current!)
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.cloud),
        onPressed: () =>
            Navigator.pushNamed(context, '/weather', arguments: current),
      ),
    );
  }
}
