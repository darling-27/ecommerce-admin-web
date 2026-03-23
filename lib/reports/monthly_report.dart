import 'package:flutter/material.dart';
import 'package:community_charts_flutter/community_charts_flutter.dart' as charts;

class MonthlyReportData {
  final String month;
  final int orders;
  final double revenue;
  final int newCustomers;
  final Color barColor; // use Flutter Color

  MonthlyReportData({
    required this.month,
    required this.orders,
    required this.revenue,
    required this.newCustomers,
    required this.barColor,
  });
}

class MonthlyReportScreen extends StatefulWidget {
  const MonthlyReportScreen({super.key});

  @override
  State<MonthlyReportScreen> createState() => _MonthlyReportScreenState();
}

class _MonthlyReportScreenState extends State<MonthlyReportScreen> {
  @override
  Widget build(BuildContext context) {
    final reportData = [
      MonthlyReportData(
        month: 'Jan',
        orders: 1200,
        revenue: 65432.10,
        newCustomers: 120,
        barColor: Colors.green,
      ),
      MonthlyReportData(
        month: 'Feb',
        orders: 1350,
        revenue: 72109.87,
        newCustomers: 135,
        barColor: Colors.green,
      ),
      MonthlyReportData(
        month: 'Mar',
        orders: 1420,
        revenue: 78945.63,
        newCustomers: 142,
        barColor: Colors.green,
      ),
      MonthlyReportData(
        month: 'Apr',
        orders: 1580,
        revenue: 85678.42,
        newCustomers: 158,
        barColor: Colors.green,
      ),
      MonthlyReportData(
        month: 'May',
        orders: 1650,
        revenue: 92345.71,
        newCustomers: 165,
        barColor: Colors.green,
      ),
      MonthlyReportData(
        month: 'Jun',
        orders: 1820,
        revenue: 98765.30,
        newCustomers: 182,
        barColor: Colors.green,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly Report'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Monthly Performance Report',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Orders',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '9,020',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Revenue',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '\$593,637',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'New Customers',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '902',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Avg. Order Value',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '\$65.81',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Orders',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 200,
                            child: charts.LineChart(
                              [
                                charts.Series<MonthlyReportData, num>(
                                  id: 'Orders',
                                  domainFn: (MonthlyReportData data, int? index) => index ?? 0,
                                  measureFn: (MonthlyReportData data, _) => data.orders,
                                  colorFn: (MonthlyReportData data, _) => charts.ColorUtil.fromDartColor(data.barColor),
                                  data: reportData,
                                ),
                              ],
                              animate: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Revenue',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 200,
                            child: charts.LineChart(
                              [
                                charts.Series<MonthlyReportData, num>(
                                  id: 'Revenue',
                                  domainFn: (MonthlyReportData data, int? index) => index ?? 0,
                                  measureFn: (MonthlyReportData data, _) => data.revenue,
                                  colorFn: (MonthlyReportData data, _) => charts.ColorUtil.fromDartColor(data.barColor),
                                  data: reportData,
                                ),
                              ],
                              animate: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'New Customers',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 200,
                            child: charts.LineChart(
                              [
                                charts.Series<MonthlyReportData, num>(
                                  id: 'New Customers',
                                  domainFn: (MonthlyReportData data, int? index) => index ?? 0,
                                  measureFn: (MonthlyReportData data, _) => data.newCustomers,
                                  colorFn: (MonthlyReportData data, _) => charts.ColorUtil.fromDartColor(data.barColor),
                                  data: reportData,
                                ),
                              ],
                              animate: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Performance Summary',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const ListTile(
                            leading: const Icon(Icons.trending_up, color: Colors.green),
                            title: const Text('Growth Rate'),
                            trailing: const Text('+12.5%', style: TextStyle(color: Colors.green)),
                          ),
                          const ListTile(
                            leading: const Icon(Icons.thumb_up, color: Colors.blue),
                            title: const Text('Customer Satisfaction'),
                            trailing: const Text('4.7/5', style: TextStyle(color: Colors.blue)),
                          ),
                          const ListTile(
                            leading: const Icon(Icons.delivery_dining, color: Colors.orange),
                            title: const Text('On-Time Delivery'),
                            trailing: const Text('94.2%', style: TextStyle(color: Colors.orange)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],

        ),
      ),
    );
  }
}