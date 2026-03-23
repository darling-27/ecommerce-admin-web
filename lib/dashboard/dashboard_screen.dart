import 'package:flutter/material.dart';
import 'widgets/stats_card.dart';
import 'widgets/revenue_chart.dart';
import 'widgets/active_orders_table.dart';
import 'drawer.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
          ),
          PopupMenuButton<String>(
            onSelected: (String choice) {
              if (choice == 'logout') {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            itemBuilder: (BuildContext context) {
              return {'Logout'}.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice.toLowerCase(),
                  child: Text(choice),
                );
              }).toList();
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Admin',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            
            // Stats Cards Row
            const Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                StatsCard(
                  title: 'Total Orders',
                  value: '1,248',
                  change: '+12%',
                  icon: Icons.shopping_cart,
                  color: Colors.blue,
                ),
                StatsCard(
                  title: 'Active Riders',
                  value: '89',
                  change: '+5%',
                  icon: Icons.motorcycle,
                  color: Colors.green,
                ),
                StatsCard(
                  title: 'Total Revenue',
                  value: '₹24,560',
                  change: '+8%',
                  icon: Icons.attach_money,
                  color: Colors.orange,
                ),
                StatsCard(
                  title: 'Pending Orders',
                  value: '23',
                  change: '-3%',
                  icon: Icons.pending_actions,
                  color: Colors.red,
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Admin quick links
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/admin/banners'),
                  icon: const Icon(Icons.photo),
                  label: const Text('Banners'),
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/admin/payments'),
                  icon: const Icon(Icons.receipt_long),
                  label: const Text('Admin Payments'),
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/admin/sellers'),
                  icon: const Icon(Icons.store),
                  label: const Text('Sellers'),
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/admin/users'),
                  icon: const Icon(Icons.person_outline),
                  label: const Text('Users'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Charts Section
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: _buildChartContainer(const RevenueChart()),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: _buildChartContainer(const ActiveOrdersTable()),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildChartContainer(const RevenueChart()),
                      const SizedBox(height: 16),
                      _buildChartContainer(const ActiveOrdersTable()),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartContainer(Widget child) {
    return Container(
       height: 350,
       decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.circular(12),
         boxShadow: [
           BoxShadow(
             color: Colors.black.withOpacity(0.05),
             blurRadius: 10,
             offset: const Offset(0, 4),
           ),
         ],
       ),
       child: child,
     );
  }
}
