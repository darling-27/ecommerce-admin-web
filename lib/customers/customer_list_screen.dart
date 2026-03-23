import 'package:flutter/material.dart';
import 'customer_details_screen.dart';

class Customer {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String address;
  final String joinDate;
  final int totalOrders;
  final double totalSpent;

  Customer({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    this.address = '',
    required this.joinDate,
    required this.totalOrders,
    required this.totalSpent,
  });
}

class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({super.key});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  final List<Customer> _customers = [
    Customer(
      id: 'C001',
      name: 'John Doe',
      phone: '+1 (555) 123-4567',
      email: 'john@example.com',
      address: '123 Main St, City, State 12345',
      joinDate: '2023-01-15',
      totalOrders: 24,
      totalSpent: 456.78,
    ),
    Customer(
      id: 'C002',
      name: 'Jane Smith',
      phone: '+1 (555) 234-5678',
      email: 'jane@example.com',
      address: '456 Oak Ave, City, State 12345',
      joinDate: '2023-02-20',
      totalOrders: 18,
      totalSpent: 321.45,
    ),
    Customer(
      id: 'C003',
      name: 'Bob Johnson',
      phone: '+1 (555) 345-6789',
      email: 'bob@example.com',
      address: '789 Pine St, City, State 12345',
      joinDate: '2023-03-10',
      totalOrders: 32,
      totalSpent: 789.21,
    ),
    Customer(
      id: 'C004',
      name: 'Alice Brown',
      phone: '+1 (555) 456-7890',
      email: 'alice@example.com',
      address: '101 Elm St, City, State 12345',
      joinDate: '2023-04-05',
      totalOrders: 15,
      totalSpent: 234.67,
    ),
    Customer(
      id: 'C005',
      name: 'Charlie Wilson',
      phone: '+1 (555) 567-8901',
      email: 'charlie@example.com',
      address: '202 Maple Dr, City, State 12345',
      joinDate: '2023-05-12',
      totalOrders: 8,
      totalSpent: 123.45,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customers Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'All Customers',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search customers...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _customers.length,
                itemBuilder: (context, index) {
                  final customer = _customers[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey.shade300,
                        child: Icon(
                          Icons.person,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      title: Text(customer.name),
                      subtitle: Text('ID: ${customer.id} • \n${customer.email}'),
                      trailing: Text('\$${customer.totalSpent.toStringAsFixed(2)}'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CustomerDetailsScreen(customer: customer),
                          ),
                        );
                      },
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
}