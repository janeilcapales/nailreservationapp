import 'package:flutter/material.dart';

class ManageServicesScreen extends StatefulWidget {
  const ManageServicesScreen({super.key});

  @override
  State<ManageServicesScreen> createState() => _ManageServicesScreenState();
}

class _ManageServicesScreenState extends State<ManageServicesScreen> {
  final List<Map<String, dynamic>> services = [
    {
      'name': 'Gel Polish',
      'price': '₱350',
    },
    {
      'name': 'Acrylic Set',
      'price': '₱850',
    }
  ];

  void addService() {
    setState(() {
      services.add({
        'name': 'New Service',
        'price': '₱500',
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Services')),
      floatingActionButton: FloatingActionButton(
        onPressed: addService,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];

          return Card(
            child: ListTile(
              title: Text(service['name']),
              subtitle: Text(service['price']),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        services.removeAt(index);
                      });
                    },
                  ),
                ]),  
              ),

            ),
        }
      ),
        
    );
  },
}