import 'package:flutter/material.dart';

class OrderStatusTimeline extends StatelessWidget {
  final String currentStatus;

  const OrderStatusTimeline({super.key, required this.currentStatus});

  @override
  Widget build(BuildContext context) {
    final statuses = [
      {
        'name': 'Ordered',
        'icon': Icons.shopping_bag,
      },
      {
        'name': 'Confirmed',
        'icon': Icons.check_circle,
      },
      {
        'name': 'Prepared',
        'icon': Icons.restaurant,
      },
      {
        'name': 'Picked Up',
        'icon': Icons.local_shipping,
      },
      {
        'name': 'In Transit',
        'icon': Icons.motorcycle,
      },
      {
        'name': 'Delivered',
        'icon': Icons.done_all,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Timeline',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: statuses.length,
              separatorBuilder: (context, index) => const SizedBox(width: 20),
              itemBuilder: (context, index) {
                final status = statuses[index];
                final isActive = _getStatusIndex(currentStatus) >= index;
                
                return Column(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: isActive ? Colors.blue : Colors.grey.shade300,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        status['icon'] as IconData,
                        color: isActive ? Colors.white : Colors.grey.shade600,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      status['name'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: isActive ? Colors.blue : Colors.grey.shade600,
                        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (index < statuses.length - 1) ...[
                      Container(
                        width: 20,
                        height: 2,
                        color: isActive ? Colors.blue : Colors.grey.shade300,
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  int _getStatusIndex(String status) {
    switch (status) {
      case 'ordered':
        return 0;
      case 'confirmed':
        return 1;
      case 'preparing':
        return 2;
      case 'ready':
        return 3;
      case 'in_transit':
        return 4;
      case 'delivered':
        return 5;
      default:
        return 0;
    }
  }
}