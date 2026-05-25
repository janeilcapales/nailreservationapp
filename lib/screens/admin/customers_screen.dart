import 'package:flutter/material.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customers = [
      {
        'name': 'Maria',
        'phone': '09123456789',
      },
      {
        'name': 'Anne',
        'phone': '09987654321',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Customers')),
      body: ListView.builder(
        itemCount: customers.length,
        itemBuilder: (context, index) {
          final customer = customers[index];

          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(customer['name']!),
              subtitle: Text(customer['phone']!),
            ),
          );
        },
      ),
    );
  }
}