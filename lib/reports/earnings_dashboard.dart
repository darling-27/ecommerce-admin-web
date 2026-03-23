import 'package:flutter/material.dart';
import 'package:community_charts_flutter/community_charts_flutter.dart' as charts;

class EarningsDashboard extends StatefulWidget {
  const EarningsDashboard({super.key});

  @override
  State<EarningsDashboard> createState() => _EarningsDashboardState();
}

class _EarningsDashboardState extends State<EarningsDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Earnings Dashboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Financial Overview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            // Financial Summary Cards
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildSummaryCard('Total Revenue', '\$42,560', Colors.green, Icons.attach_money),
                _buildSummaryCard('Admin Commission', '\$8,512', Colors.blue, Icons.money),
                _buildSummaryCard('Rider Payouts', '\$34,048', Colors.orange, Icons.payments),
                _buildSummaryCard('Net Profit', '\$8,512', Colors.purple, Icons.trending_up),
              ],
            ),
            const SizedBox(height: 24),

            // Revenue Chart
            Container(
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: _buildRevenueChart(),
            ),
            const SizedBox(height: 24),

            // Commission Settings
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Commission Settings',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Admin Commission Rate'),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.blue.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '20%',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Per KM Commission'),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '\$2.50/km',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Recent Transactions
            const Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildTransactionList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevenueChart() {
    final data = [
      EarningsData(1, 5000),
      EarningsData(2, 6500),
      EarningsData(3, 8000),
      EarningsData(4, 7200),
      EarningsData(5, 9000),
      EarningsData(6, 11000),
      EarningsData(7, 9500),
    ];

    final series = [
      charts.Series<EarningsData, int>(
        id: 'Revenue',
        domainFn: (EarningsData data, _) => data.day,
        measureFn: (EarningsData data, _) => data.amount,
        colorFn: (_, __) => charts.ColorUtil.fromDartColor(Colors.blue),
        data: data,
      ),
    ];

    return charts.LineChart(
      series,
      animate: true,
    );
  }

  Widget _buildTransactionList() {
    final transactions = [
      Transaction(
        id: 'TXN001',
        riderName: 'John Smith',
        amount: 245.50,
        date: '2024-01-15',
        type: 'Payout',
        status: 'Completed',
      ),
      Transaction(
        id: 'TXN002',
        riderName: 'Emma Johnson',
        amount: 180.75,
        date: '2024-01-14',
        type: 'Payout',
        status: 'Completed',
      ),
      Transaction(
        id: 'TXN003',
        riderName: 'Michael Brown',
        amount: 320.25,
        date: '2024-01-14',
        type: 'Payout',
        status: 'Completed',
      ),
      Transaction(
        id: 'TXN004',
        riderName: 'Sarah Davis',
        amount: 156.80,
        date: '2024-01-13',
        type: 'Payout',
        status: 'Completed',
      ),
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.receipt, color: Colors.blue),
          ),
          title: Text(transaction.riderName),
          subtitle: Text('${transaction.date} • ${transaction.id}'),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${transaction.amount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                transaction.status,
                style: TextStyle(
                  color: transaction.status == 'Completed' ? Colors.green : Colors.orange,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class EarningsData {
  final int day;
  final int amount;

  EarningsData(this.day, this.amount);
}

class Transaction {
  final String id;
  final String riderName;
  final double amount;
  final String date;
  final String type;
  final String status;

  Transaction({
    required this.id,
    required this.riderName,
    required this.amount,
    required this.date,
    required this.type,
    required this.status,
  });
}