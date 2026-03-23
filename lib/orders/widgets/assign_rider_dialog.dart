import 'package:flutter/material.dart';

class RiderOption {
  final String id;
  final String name;
  final String status;
  final int ordersToday;
  final double rating;

  RiderOption({
    required this.id,
    required this.name,
    required this.status,
    required this.ordersToday,
    required this.rating,
  });
}

class AssignRiderDialog extends StatefulWidget {
  const AssignRiderDialog({super.key});

  @override
  State<AssignRiderDialog> createState() => _AssignRiderDialogState();
}

class _AssignRiderDialogState extends State<AssignRiderDialog> {
  String? _selectedRider;
  final List<RiderOption> _riders = [
    RiderOption(
      id: 'R001',
      name: 'John Smith',
      status: 'available',
      ordersToday: 12,
      rating: 4.8,
    ),
    RiderOption(
      id: 'R002',
      name: 'Emma Johnson',
      status: 'available',
      ordersToday: 8,
      rating: 4.6,
    ),
    RiderOption(
      id: 'R003',
      name: 'Michael Brown',
      status: 'busy',
      ordersToday: 15,
      rating: 4.9,
    ),
    RiderOption(
      id: 'R004',
      name: 'Sarah Davis',
      status: 'available',
      ordersToday: 5,
      rating: 4.7,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Assign Rider'),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search riders...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _riders.length,
                itemBuilder: (context, index) {
                  final rider = _riders[index];
                  return RadioListTile<String>(
                    title: Text(rider.name),
                    subtitle: Text(
                      'ID: ${rider.id} • Orders Today: ${rider.ordersToday} • Rating: ${rider.rating}',
                    ),
                    value: rider.id,
                    groupValue: _selectedRider,
                    onChanged: (value) {
                      setState(() {
                        _selectedRider = value;
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: _selectedRider != null
              ? () {
                  Navigator.of(context).pop(_selectedRider);
                }
              : null,
          child: const Text('Assign'),
        ),
      ],
    );
  }
}