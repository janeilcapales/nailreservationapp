import 'package:flutter/material.dart';

class ManageBookingsScreen extends StatefulWidget {
  const ManageBookingsScreen({super.key});

  @override
  State<ManageBookingsScreen> createState() => _ManageBookingsScreenState();
}

class _ManageBookingsScreenState extends State<ManageBookingsScreen> {
  List<Map<String, String>> bookings = [
    {
      'client': 'Maria',
      'service': 'Gel Polish',
      'time': '09:00 AM',
      'status': 'Pending',
    },
    {
      'client': 'Anne',
      'service': 'Acrylic Set',
      'time': '10:00 AM',
      'status': 'Confirmed',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Bookings')),
      body: ListView.builder(
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];

          return Dismissible(
            key: Key(index.toString()),
            background: Container(color: Colors.green),
            secondaryBackground: Container(color: Colors.red),
            onDismissed: (direction) {
              setState(() {
                bookings.removeAt(index);
              });
            },
            child: Card(
              child: ListTile(
                title: Text(booking['client']!),
                subtitle: Text(
                  '${booking['service']} | ${booking['time']}',
                ),
                trailing: Text(booking['status']!),
              ),
            ),
          );
        },
      ),
    );
  }
}