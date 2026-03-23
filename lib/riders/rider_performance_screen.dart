import 'package:flutter/material.dart';
import 'package:community_charts_flutter/community_charts_flutter.dart' as charts;

class RiderPerformanceScreen extends StatefulWidget {
  final String riderId;
  final String riderName;

  const RiderPerformanceScreen({
    super.key,
    required this.riderId,
    required this.riderName,
  });

  @override
  State<RiderPerformanceScreen> createState() => _RiderPerformanceScreenState();
}

class _RiderPerformanceScreenState extends State<RiderPerformanceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.riderName} - Performance'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Performance Summary Cards
            const Text(
              'Performance Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildStatCard('Total Orders', '128', Colors.blue, Icons.local_shipping),
                _buildStatCard('Completion Rate', '96.2%', Colors.green, Icons.check_circle),
                _buildStatCard('Avg. Rating', '4.7★', Colors.orange, Icons.star),
                _buildStatCard('Avg. Delivery Time', '28 min', Colors.purple, Icons.access_time),
              ],
            ),
            const SizedBox(height: 24),

            // Performance Charts
            const Text(
              'Performance Over Time',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Orders Chart
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: _buildOrdersChart(),
            ),
            const SizedBox(height: 16),

            // Rating Chart
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: _buildRatingChart(),
            ),
            const SizedBox(height: 24),

            // Detailed Performance Metrics
            const Text(
              'Detailed Metrics',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            _buildMetricCard('On-Time Delivery', '92%', Colors.green),
            const SizedBox(height: 8),
            _buildMetricCard('Cancellation Rate', '2%', Colors.orange),
            const SizedBox(height: 8),
            _buildMetricCard('Distance Covered', '847 km', Colors.blue),
            const SizedBox(height: 8),
            _buildMetricCard('Earnings', '\$1,240', Colors.purple),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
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

  Widget _buildMetricCard(String title, String value, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                value,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersChart() {
    final data = [
      PerformanceData(1, 12),
      PerformanceData(2, 15),
      PerformanceData(3, 18),
      PerformanceData(4, 14),
      PerformanceData(5, 20),
      PerformanceData(6, 22),
      PerformanceData(7, 19),
    ];

    final series = [
      charts.Series<PerformanceData, int>(
        id: 'Orders',
        domainFn: (PerformanceData data, _) => data.day,
        measureFn: (PerformanceData data, _) => data.orders,
        colorFn: (_, __) => charts.ColorUtil.fromDartColor(Colors.blue),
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
}

class PerformanceData {
  final int day;
  final int orders;
  final double rating;

  PerformanceData(this.day, this.orders) : rating = 0.0;
  PerformanceData.withRating(this.day, this.rating) : orders = 0;
}