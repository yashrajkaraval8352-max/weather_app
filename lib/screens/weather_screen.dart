import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LatLng location =
        ModalRoute.of(context)!.settings.arguments as LatLng;

    return Scaffold(
      appBar: AppBar(title: const Text("Current Weather")),
      body: FutureBuilder(
        future: WeatherService()
            .getWeather(location.latitude, location.longitude),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data as Map<String, dynamic>;

          return Card(
            margin: const EdgeInsets.all(16),
            child: ListTile(
              title: Text(data['name']),
              subtitle: Text(
                "${data['main']['temp']}°C\n"
                "${data['weather'][0]['description']}\n"
                "Humidity: ${data['main']['humidity']}%\n"
                "Wind: ${data['wind']['speed']} m/s",
              ),
            ),
          );
        },
      ),
    );
  }
}
