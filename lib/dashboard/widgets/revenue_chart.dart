import 'package:flutter/material.dart';
import 'package:community_charts_flutter/community_charts_flutter.dart' as charts;

class RevenueData {
  final String month;
  final double revenue;
  final charts.Color barColor;

  RevenueData({
    required this.month,
    required this.revenue,
    required this.barColor,
  });
}

class RevenueChart extends StatelessWidget {
  const RevenueChart({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      RevenueData(month: 'Jan', revenue: 4500, barColor: charts.ColorUtil.fromDartColor(Colors.blue)),
      RevenueData(month: 'Feb', revenue: 5200, barColor: charts.ColorUtil.fromDartColor(Colors.blue)),
      RevenueData(month: 'Mar', revenue: 4800, barColor: charts.ColorUtil.fromDartColor(Colors.blue)),
      RevenueData(month: 'Apr', revenue: 6100, barColor: charts.ColorUtil.fromDartColor(Colors.blue)),
      RevenueData(month: 'May', revenue: 5700, barColor: charts.ColorUtil.fromDartColor(Colors.blue)),
      RevenueData(month: 'Jun', revenue: 7200, barColor: charts.ColorUtil.fromDartColor(Colors.blue)),
    ];

    List<charts.Series<RevenueData, String>> series = [
      charts.Series<RevenueData, String>(
        id: 'Revenue',
        domainFn: (RevenueData revenue, _) => revenue.month,
        measureFn: (RevenueData revenue, _) => revenue.revenue,
        colorFn: (RevenueData revenue, _) => revenue.barColor,
        data: data,
      )
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: charts.BarChart(
        series,
        animate: true,
        barRendererDecorator: charts.BarLabelDecorator<String>(),
      ),
    );
  }
}
