import 'package:flutter/material.dart';
import 'package:community_charts_flutter/community_charts_flutter.dart' as charts;

class AnalyticsData {
  final String period;
  final int orders;
  final double revenue;
  final int customers;
  final charts.Color barColor;

  AnalyticsData({
    required this.period,
    required this.orders,
    required this.revenue,
    required this.customers,
    required this.barColor,
  });
}

class AnalyticsDashboard extends StatefulWidget {
  const AnalyticsDashboard({super.key});

  @override
  State<AnalyticsDashboard> createState() => _AnalyticsDashboardState();
}

class _AnalyticsDashboardState extends State<AnalyticsDashboard> {
  @override
  Widget build(BuildContext context) {
    final analyticsData = [
      AnalyticsData(
        period: 'W1',
        orders: 320,
        revenue: 18450,
        customers: 120,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      AnalyticsData(
        period: 'W2',
        orders: 380,
        revenue: 22100,
        customers: 145,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      AnalyticsData(
        period: 'W3',
        orders: 410,
        revenue: 24650,
        customers: 158,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      AnalyticsData(
        period: 'W4',
        orders: 395,
        revenue: 23200,
        customers: 162,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics Dashboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Business Analytics',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildStatCard('Total Orders', '1,505', Colors.blue, Icons.local_shipping),
                _buildStatCard('Total Revenue', '\$88,400', Colors.green, Icons.attach_money),
                _buildStatCard('New Customers', '585', Colors.orange, Icons.people),
                _buildStatCard('Active Riders', '128', Colors.purple, Icons.motorcycle),
              ],
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Orders Trend', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 250,
                      child: charts.BarChart(
                        [
                          charts.Series<AnalyticsData, String>(
                            id: 'Orders',
                            domainFn: (AnalyticsData data, _) => data.period,
                            measureFn: (AnalyticsData data, _) => data.orders,
                            colorFn: (AnalyticsData data, _) => data.barColor,
                            data: analyticsData,
                          ),
                        ],
                        animate: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Performance Metrics', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    ListTile(
                      leading: const Icon(Icons.trending_up, color: Colors.green),
                      title: const Text('Order Completion Rate'),
                      trailing: const Text('96.2%', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    ListTile(
                      leading: const Icon(Icons.delivery_dining, color: Colors.orange),
                      title: const Text('Average Delivery Time'),
                      trailing: const Text('28 min', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    ListTile(
                      leading: const Icon(Icons.thumb_up, color: Colors.blue),
                      title: const Text('Customer Satisfaction'),
                      trailing: const Text('4.7/5', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
