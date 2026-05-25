import 'package:flutter/material.dart';
import 'booking_screen.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const ServiceDetailsScreen({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });
@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Column(
        children: [
          Image.network(image, height: 300, fit: BoxFit.cover),
          const SizedBox(height: 20),
          Text(name, style: const TextStyle(fontSize: 25)),
          Text(price),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BookingScreen(serviceName: name),
                ),
              );
            },
            child: const Text('Book Appointment'),
          )
        ],
      ),
    );
  }
}