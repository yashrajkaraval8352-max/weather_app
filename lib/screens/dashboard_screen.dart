
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final username = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const CircleAvatar(child: Icon(Icons.person)),
            onPressed: () =>
                Navigator.pushNamed(context, '/profile', arguments: username),
          )
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          tile(context, Icons.person, "Profile", '/profile', username),
          tile(context, Icons.map, "Your City", '/city'),
          tile(context, Icons.my_location, "Current Location", '/current-location'),
        ],
      ),
    );
  }

  Widget tile(BuildContext context, IconData icon, String text,
      String route, [Object? args]) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route, arguments: args),
      child: Card(
        elevation: 5,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.blue),
            const SizedBox(height: 10),
            Text(text),
          ],
        ),
      ),
    );
  }
}
