import 'package:flutter/material.dart';
import 'service_details_screen.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {
        'name': 'Gel Polish',
        'price': '₱350',
        'image': 'https://i.pinimg.com/736x/4b/7f/96/4b7f967.jpg'
      },
      {
        'name': 'Acrylic Set',
        'price': '₱850',
        'image': 'https://i.pinimg.com/736x/65/9c/ab/659cab.jpg'
      },
    ];

return Scaffold(
        itemBuilder: (context, index) {
          final service = services[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ServiceDetailsScreen(
                    name: service['name']!,
                    price: service['price']!,
                    image: service['image']!,
                  ),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      child: Image.network(
                        service['image']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Text(service['name']!),
                        Text(service['price']!),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}