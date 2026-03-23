import 'package:flutter/material.dart';
import 'widgets/payout_card.dart';

class Payout {
  final String id;
  final String riderId;
  final String riderName;
  final double amount;
  final String status;
  final String date;
  final String description;

  Payout({
    required this.id,
    required this.riderId,
    required this.riderName,
    required this.amount,
    required this.status,
    required this.date,
    required this.description,
  });
}

class PayoutsScreen extends StatefulWidget {
  const PayoutsScreen({super.key});

  @override
  State<PayoutsScreen> createState() => _PayoutsScreenState();
}

class _PayoutsScreenState extends State<PayoutsScreen> {
  final List<Payout> _payouts = [
    Payout(
      id: 'PO-001',
      riderId: 'R001',
      riderName: 'John Smith',
      amount: 450.00,
      status: 'completed',
      date: '2023-06-15',
      description: 'Weekly earnings',
    ),
    Payout(
      id: 'PO-002',
      riderId: 'R002',
      riderName: 'Emma Johnson',
      amount: 320.50,
      status: 'pending',
      date: '2023-06-15',
      description: 'Weekly earnings',
    ),
    Payout(
      id: 'PO-003',
      riderId: 'R003',
      riderName: 'Michael Brown',
      amount: 580.75,
      status: 'failed',
      date: '2023-06-14',
      description: 'Weekly earnings',
    ),
    Payout(
      id: 'PO-004',
      riderId: 'R004',
      riderName: 'Sarah Davis',
      amount: 410.25,
      status: 'completed',
      date: '2023-06-14',
      description: 'Weekly earnings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payouts Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Payout Requests',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search payouts...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Process Selected'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _payouts.length,
                itemBuilder: (context, index) {
                  final payout = _payouts[index];
                  return PayoutCard(payout: payout);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}