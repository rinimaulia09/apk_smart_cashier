import 'package:flutter/material.dart';
import 'package:apk_smart_cashier/widgets/custom_app_bar.dart';
import 'package:intl/intl.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  // Sample transaction data - in a real app, this would come from the API
  final List<Map<String, dynamic>> _transactions = [
    {
      'id': 1,
      'customer': 'John Doe',
      'amount': 45000,
      'method': 'Cash',
      'date': DateTime.now().subtract(const Duration(days: 1)),
    },
    {
      'id': 2,
      'customer': 'Jane Smith',
      'amount': 27500,
      'method': 'QRIS',
      'date': DateTime.now().subtract(const Duration(days: 2)),
    },
    {
      'id': 3,
      'customer': 'Robert Johnson',
      'amount': 89000,
      'method': 'Transfer',
      'date': DateTime.now().subtract(const Duration(days: 3)),
    },
    {
      'id': 4,
      'customer': 'Emily Davis',
      'amount': 15600,
      'method': 'Cash',
      'date': DateTime.now().subtract(const Duration(days: 5)),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Transactions',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search transactions...',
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
            
            // Transactions list
            Expanded(
              child: ListView.builder(
                itemCount: _transactions.length,
                itemBuilder: (context, index) {
                  final transaction = _transactions[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(
                        transaction['customer'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            'Rp ${NumberFormat('#,##0').format(transaction['amount'])}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: _getMethodColor(transaction['method']),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  transaction['method'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                DateFormat('dd MMM yyyy HH:mm').format(transaction['date']),
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: Text(
                        '#${transaction['id']}',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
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
    );
  }

  Color _getMethodColor(String method) {
    switch (method) {
      case 'Cash':
        return Colors.green;
      case 'QRIS':
        return Colors.blue;
      case 'Transfer':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}