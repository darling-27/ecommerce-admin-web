import 'package:flutter/material.dart';

class OrderItem {
  final String orderId;
  final String customer;
  final String status;
  final double amount;

  OrderItem({
    required this.orderId,
    required this.customer,
    required this.status,
    required this.amount,
  });
}

class ActiveOrdersTable extends StatelessWidget {
  const ActiveOrdersTable({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      OrderItem(orderId: '#ORD-001', customer: 'John Doe', status: 'Delivered', amount: 45.99),
      OrderItem(orderId: '#ORD-002', customer: 'Jane Smith', status: 'In Transit', amount: 32.50),
      OrderItem(orderId: '#ORD-003', customer: 'Bob Johnson', status: 'Processing', amount: 28.75),
      OrderItem(orderId: '#ORD-004', customer: 'Alice Brown', status: 'Ready', amount: 67.20),
      OrderItem(orderId: '#ORD-005', customer: 'Charlie Wilson', status: 'Assigned', amount: 54.30),
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Orders',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.orderId,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            order.customer,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$${order.amount.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: _getStatusColor(order.status).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              order.status,
                              style: TextStyle(
                                color: _getStatusColor(order.status),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Delivered':
        return Colors.green;
      case 'In Transit':
        return Colors.orange;
      case 'Processing':
        return Colors.blue;
      case 'Ready':
        return Colors.purple;
      case 'Assigned':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }
}