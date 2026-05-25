import 'package:flutter/material.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = [
      {
        'service': 'Gel Polish',
        'date': 'May 15, 2026',
        'time': '09:00 AM',
        'status': 'Confirmed',
      },
      {
        'service': 'Acrylic Set',
        'date': 'May 16, 2026',
        'time': '01:00 PM',
        'status': 'Pending',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: ListView.builder(
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_month),
              title: Text(booking['service']!),
              subtitle: Text(
                '${booking['date']} | ${booking['time']}',
              ),
              trailing: Text(booking['status']!),
            ),
          );
        },
      ),
    );
  }
}