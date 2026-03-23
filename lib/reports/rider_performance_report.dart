import 'package:flutter/material.dart';
import 'package:community_charts_flutter/community_charts_flutter.dart' as charts;

class RiderPerformanceReport extends StatefulWidget {
  const RiderPerformanceReport({super.key});

  @override
  State<RiderPerformanceReport> createState() => _RiderPerformanceReportState();
}

class _RiderPerformanceReportState extends State<RiderPerformanceReport> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rider Performance Report'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Rider Performance Overview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            // Top Performers
            const Text(
              'Top Performing Riders',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildTopPerformersList(),
            const SizedBox(height: 24),

            // Performance Charts
            const Text(
              'Performance Trends',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Orders Completed Chart
            Container(
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: _buildOrdersChart(),
            ),
            const SizedBox(height: 24),

            // Rating Distribution Chart
            Container(
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: _buildRatingChart(),
            ),
            const SizedBox(height: 24),

            // Performance Metrics
            const Text(
              'Performance Metrics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildMetricsGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopPerformersList() {
    final topPerformers = [
      RiderPerformance(
        name: 'Michael Brown',
        totalOrders: 205,
        rating: 4.9,
        completionRate: 98.2,
        earnings: 2450.75,
      ),
      RiderPerformance(
        name: 'Sarah Davis',
        totalOrders: 156,
        rating: 4.7,
        completionRate: 96.8,
        earnings: 1875.50,
      ),
      RiderPerformance(
        name: 'John Smith',
        totalOrders: 128,
        rating: 4.8,
        completionRate: 95.6,
        earnings: 1520.25,
      ),
      RiderPerformance(
        name: 'Emma Johnson',
        totalOrders: 89,
        rating: 4.6,
        completionRate: 94.3,
        earnings: 1065.80,
      ),
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: topPerformers.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final rider = topPerformers[index];
        return ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.motorcycle, color: Colors.blue),
          ),
          title: Text(rider.name),
          subtitle: Text('Rating: ${rider.rating}★ • Orders: ${rider.totalOrders}'),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('\$${rider.earnings.toStringAsFixed(2)}'),
              Text(
                '${rider.completionRate}% completion',
                style: const TextStyle(fontSize: 12, color: Colors.green),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOrdersChart() {
    final data = [
      PerformanceData(1, 120),
      PerformanceData(2, 145),
      PerformanceData(3, 160),
      PerformanceData(4, 135),
      PerformanceData(5, 180),
      PerformanceData(6, 195),
      PerformanceData(7, 175),
    ];

    final series = [
      charts.Series<PerformanceData, int>(
        id: 'Orders',
        domainFn: (PerformanceData data, _) => data.day,
        measureFn: (PerformanceData data, _) => data.orders,
        colorFn: (_, __) => charts.ColorUtil.fromDartColor(Colors.green),
        data: data,
      ),
    ];

    return charts.LineChart(
      series,
      animate: true,
    );
  }

  Widget _buildRatingChart() {
    final data = [
      PerformanceData.withRating(1, 4.5),
      PerformanceData.withRating(2, 4.7),
      PerformanceData.withRating(3, 4.6),
      PerformanceData.withRating(4, 4.8),
      PerformanceData.withRating(5, 4.7),
      PerformanceData.withRating(6, 4.9),
      PerformanceData.withRating(7, 4.7),
    ];

    final series = [
      charts.Series<PerformanceData, int>(
        id: 'Rating',
        domainFn: (PerformanceData data, _) => data.day,
        measureFn: (PerformanceData data, _) => data.rating,
        colorFn: (_, __) => charts.ColorUtil.fromDartColor(Colors.orange),
        data: data,
      ),
    ];

    return charts.LineChart(
      series,
      animate: true,
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildMetricCard('Avg. Rating', '4.7★', Colors.orange, Icons.star),
        _buildMetricCard('Avg. Completion', '96.2%', Colors.green, Icons.check_circle),
        _buildMetricCard('Avg. Response Time', '3.2 min', Colors.blue, Icons.access_time),
        _buildMetricCard('Avg. Earnings', '\$1,240', Colors.purple, Icons.attach_money),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, Color color, IconData icon) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RiderPerformance {
  final String name;
  final int totalOrders;
  final double rating;
  final double completionRate;
  final double earnings;

  RiderPerformance({
    required this.name,
    required this.totalOrders,
    required this.rating,
    required this.completionRate,
    required this.earnings,
  });
}

class PerformanceData {
  final int day;
  final int orders;
  final double rating;

  PerformanceData(this.day, this.orders) : rating = 0.0;
  PerformanceData.withRating(this.day, this.rating) : orders = 0;
}