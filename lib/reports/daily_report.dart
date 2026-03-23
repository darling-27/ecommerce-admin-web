import 'package:flutter/material.dart';
import 'package:community_charts_flutter/community_charts_flutter.dart' as charts;

class DailyReportData {
  final String day;
  final int orders;
  final double revenue;
  final charts.Color barColor; // use charts.Color here

  DailyReportData({
    required this.day,
    required this.orders,
    required this.revenue,
    required this.barColor,
  });

  factory DailyReportData.fromJson(Map<String, dynamic> json) {
    return DailyReportData(
      day: json['day'],
      orders: json['orders'],
      revenue: (json['revenue'] as num).toDouble(),
      barColor: charts.ColorUtil.fromDartColor(Color(json['barColor'] as int)),
    );
  }

  Map<String, dynamic> toJson() {
    final dartColor = charts.ColorUtil.toDartColor(barColor);
    return {
      'day': day,
      'orders': orders,
      'revenue': revenue,
      'barColor': dartColor.toARGB32(),
    };
  }
}


class DailyReportScreen extends StatefulWidget {
  const DailyReportScreen({super.key});

  @override
  State<DailyReportScreen> createState() => _DailyReportScreenState();
}


class _DailyReportScreenState extends State<DailyReportScreen> {
  // DateTime _selectedDate = DateTime.now(); // Unused field

  @override
  Widget build(BuildContext context) {
    final reportData = [
      DailyReportData(
        day: 'Mon',
        orders: 45,
        revenue: 2345.67,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      DailyReportData(
        day: 'Tue',
        orders: 52,
        revenue: 2890.45,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      DailyReportData(
        day: 'Wed',
        orders: 38,
        revenue: 1987.23,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      DailyReportData(
        day: 'Thu',
        orders: 61,
        revenue: 3456.78,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      DailyReportData(
        day: 'Fri',
        orders: 55,
        revenue: 3123.45,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      DailyReportData(
        day: 'Sat',
        orders: 72,
        revenue: 4123.56,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
      DailyReportData(
        day: 'Sun',
        orders: 68,
        revenue: 3876.90,
        barColor: charts.ColorUtil.fromDartColor(Colors.blue),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Report'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Daily Performance Report',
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
                            '450',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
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
                            '\$24,560',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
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
                            '\$54.58',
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
                            child: charts.BarChart(
                              [
                                charts.Series<DailyReportData, String>(
                                  id: 'Orders',
                                  domainFn: (DailyReportData data, _) => data.day,
                                  measureFn: (DailyReportData data, _) => data.orders,
                                  colorFn: (DailyReportData data, _) => data.barColor,
                                  data: reportData,
                                ),
                              ],
                              animate: true,
                              vertical: false,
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
                            child: charts.BarChart(
                              [
                                charts.Series<DailyReportData, String>(
                                  id: 'Revenue',
                                  domainFn: (DailyReportData data, _) => data.day,
                                  measureFn: (DailyReportData data, _) => data.revenue,
                                  colorFn: (DailyReportData data, _) => data.barColor,
                                  data: reportData,
                                ),
                              ],
                              animate: true,
                              vertical: false,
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
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Top Performing Riders',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DataTable(
                      columns: const [
                        DataColumn(label: Text('Rider')),
                        DataColumn(label: Text('Orders')),
                        DataColumn(label: Text('Earnings')),
                      ],
                      rows: const [
                        DataRow(cells: [
                          DataCell(Text('John Smith')),
                          DataCell(Text('24')),
                          DataCell(Text('\$245.50')),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Emma Johnson')),
                          DataCell(Text('22')),
                          DataCell(Text('\$230.75')),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Michael Brown')),
                          DataCell(Text('19')),
                          DataCell(Text('\$195.25')),
                        ]),
                      ],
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
}