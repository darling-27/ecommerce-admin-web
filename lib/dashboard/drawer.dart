import 'package:flutter/material.dart';

class DrawerItem {
  final String title;
  final IconData icon;
  final String route;
  final bool replace;

  const DrawerItem({
    required this.title,
    required this.icon,
    required this.route,
    this.replace = false,
  });
}

const List<DrawerItem> _primaryItems = [
  DrawerItem(title: 'Dashboard', icon: Icons.dashboard, route: '/dashboard'),
  DrawerItem(title: 'Orders', icon: Icons.shopping_cart, route: '/orders'),
  DrawerItem(title: 'Customers', icon: Icons.people, route: '/customers'),
  DrawerItem(title: 'Products', icon: Icons.inventory, route: '/products'),
  DrawerItem(title: 'Categories', icon: Icons.category, route: '/categories'),
  DrawerItem(title: 'Food Items', icon: Icons.fastfood, route: '/food-items'),
  DrawerItem(title: 'Payments', icon: Icons.payment, route: '/payments'),
  DrawerItem(title: 'Reports', icon: Icons.bar_chart, route: '/reports'),
];

const List<DrawerItem> _supportItems = [
  DrawerItem(title: 'Documents', icon: Icons.description, route: '/documents'),
  DrawerItem(title: 'Support Tickets', icon: Icons.help_outline, route: '/support-tickets'),
  DrawerItem(title: 'Notifications', icon: Icons.notifications, route: '/notifications'),
];

const List<DrawerItem> _adminItems = [
  DrawerItem(title: 'Banners', icon: Icons.photo, route: '/admin/banners'),
  DrawerItem(title: 'Admin Payments', icon: Icons.receipt_long, route: '/admin/payments'),
  DrawerItem(title: 'Sellers', icon: Icons.store, route: '/admin/sellers'),
  DrawerItem(title: 'Users', icon: Icons.person_outline, route: '/admin/users'),
  DrawerItem(title: 'Settings', icon: Icons.settings, route: '/settings'),
];

class AppDrawer extends StatelessWidget {
  const AppDrawer({Key? key}) : super(key: key);

  Widget _buildSection(BuildContext context, String title, List<DrawerItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Text(title, style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w600)),
        ),
        ...items.map((item) {
          return ListTile(
            leading: Icon(item.icon, color: Colors.grey[800]),
            title: Text(item.title),
            onTap: () {
              Navigator.pop(context);
              if (item.replace) {
                Navigator.pushReplacementNamed(context, item.route);
              } else {
                Navigator.pushNamed(context, item.route);
              }
            },
          );
        }).toList(),
        const Divider(height: 1),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(radius: 28, backgroundColor: Colors.white, child: Icon(Icons.person, color: Colors.blue, size: 32)),
                  SizedBox(height: 12),
                  Text('Admin Panel', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Text('admin@example.com', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildSection(context, 'Main', _primaryItems),
                  _buildSection(context, 'Support', _supportItems),
                  _buildSection(context, 'Management', _adminItems),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
    );
  }
}