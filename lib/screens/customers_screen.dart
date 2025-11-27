import 'package:flutter/material.dart';
import 'package:apk_smart_cashier/widgets/custom_app_bar.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  // Sample customer data - in a real app, this would come from the API
  final List<Map<String, dynamic>> _customers = [
    {
      'id': 1,
      'name': 'John Doe',
      'phone': '08123456789',
      'level': 'Gold',
    },
    {
      'id': 2,
      'name': 'Jane Smith',
      'phone': '08234567890',
      'level': 'Silver',
    },
    {
      'id': 3,
      'name': 'Robert Johnson',
      'phone': '08345678901',
      'level': 'Bronze',
    },
    {
      'id': 4,
      'name': 'Emily Davis',
      'phone': '08456789012',
      'level': 'Gold',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Customers',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search customers...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Customers list
            Expanded(
              child: ListView.builder(
                itemCount: _customers.length,
                itemBuilder: (context, index) {
                  final customer = _customers[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue[100],
                        child: Text(
                          customer['name'][0],
                          style: TextStyle(
                            color: Colors.blue[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(customer['name']),
                      subtitle: Text(customer['phone']),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getLevelColor(customer['level']),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          customer['level'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new customer
        },
        backgroundColor: Colors.blue[700],
        child: const Icon(Icons.add),
      ),
    );
  }

  Color _getLevelColor(String level) {
    switch (level) {
      case 'Gold':
        return Colors.orange;
      case 'Silver':
        return Colors.grey;
      case 'Bronze':
        return Colors.brown;
      default:
        return Colors.blue;
    }
  }
}