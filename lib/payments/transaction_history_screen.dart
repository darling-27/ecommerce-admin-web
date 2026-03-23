import 'package:flutter/material.dart';

class Transaction {
  final String id;
  final String type;
  final double amount;
  final String status;
  final String date;
  final String description;

  Transaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.status,
    required this.date,
    required this.description,
  });
}

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final List<Transaction> _transactions = [
    Transaction(
      id: 'TXN-001',
      type: 'order_payment',
      amount: 45.99,
      status: 'completed',
      date: '2023-06-15 10:30 AM',
      description: 'Order #ORD-001 payment',
    ),
    Transaction(
      id: 'TXN-002',
      type: 'payout',
      amount: 450.00,
      status: 'completed',
      date: '2023-06-15 09:15 AM',
      description: 'Payout to John Smith',
    ),
    Transaction(
      id: 'TXN-003',
      type: 'order_payment',
      amount: 32.50,
      status: 'completed',
      date: '2023-06-15 08:45 AM',
      description: 'Order #ORD-002 payment',
    ),
    Transaction(
      id: 'TXN-004',
      type: 'commission',
      amount: 4.60,
      status: 'completed',
      date: '2023-06-14 06:30 PM',
      description: 'Commission from order #ORD-001',
    ),
    Transaction(
      id: 'TXN-005',
      type: 'refund',
      amount: 28.75,
      status: 'completed',
      date: '2023-06-14 04:20 PM',
      description: 'Refund for order #ORD-003',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Payment Transactions',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search transactions...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _transactions.length,
                itemBuilder: (context, index) {
                  final transaction = _transactions[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _getTypeColor(transaction.type).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          _getTypeIcon(transaction.type),
                          color: _getTypeColor(transaction.type),
                        ),
                      ),
                      title: Text(transaction.description),
                      subtitle: Text('${transaction.date} • ID: ${transaction.id}'),
                      trailing: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${transaction.type == 'payout' || transaction.type == 'refund' ? '-' : '+'}\$${transaction.amount.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: transaction.type == 'payout' || transaction.type == 'refund' 
                                ? Colors.red 
                                : Colors.green,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: _getStatusColor(transaction.status).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              transaction.status.toUpperCase(),
                              style: TextStyle(
                                color: _getStatusColor(transaction.status),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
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

  Color _getTypeColor(String type) {
    switch (type) {
      case 'order_payment':
        return Colors.green;
      case 'payout':
        return Colors.red;
      case 'commission':
        return Colors.blue;
      case 'refund':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'order_payment':
        return Icons.shopping_cart;
      case 'payout':
        return Icons.monetization_on;
      case 'commission':
        return Icons.money_off;
      case 'refund':
        return Icons.undo;
      default:
        return Icons.help_outline;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}