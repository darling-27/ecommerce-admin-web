import 'package:flutter/material.dart';

class CityZone {
  String id;
  String name;
  String city;
  double deliveryFee;
  bool isActive;

  CityZone({
    required this.id,
    required this.name,
    required this.city,
    required this.deliveryFee,
    required this.isActive,
  });
}

class CityZoneSettingsScreen extends StatefulWidget {
  const CityZoneSettingsScreen({super.key});

  @override
  State<CityZoneSettingsScreen> createState() => _CityZoneSettingsScreenState();
}

class _CityZoneSettingsScreenState extends State<CityZoneSettingsScreen> {
  final List<CityZone> _zones = [
    CityZone(
      id: 'ZONE-001',
      name: 'Downtown',
      city: 'New York',
      deliveryFee: 2.50,
      isActive: true,
    ),
    CityZone(
      id: 'ZONE-002',
      name: 'Uptown',
      city: 'New York',
      deliveryFee: 3.00,
      isActive: true,
    ),
    CityZone(
      id: 'ZONE-003',
      name: 'Midtown',
      city: 'Los Angeles',
      deliveryFee: 2.75,
      isActive: true,
    ),
    CityZone(
      id: 'ZONE-004',
      name: 'Downtown',
      city: 'Los Angeles',
      deliveryFee: 3.25,
      isActive: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('City & Zone Settings'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'City & Zone Settings',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search zones...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    // Show add zone dialog
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Add Zone'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _zones.length,
                itemBuilder: (context, index) {
                  final zone = _zones[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ExpansionTile(
                      title: Row(
                        children: [
                          Text(zone.name),
                          const SizedBox(width: 8),
                          Text(
                            '(${zone.city})',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      subtitle: Text('\$${zone.deliveryFee.toStringAsFixed(2)} delivery fee'),
                      trailing: Switch(
                        value: zone.isActive,
                        onChanged: (bool value) {
                          setState(() {
                            zone.isActive = value;
                          });
                        },
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('ID: ${zone.id}'),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      initialValue: zone.deliveryFee.toString(),
                                      decoration: const InputDecoration(
                                        labelText: 'Delivery Fee',
                                        border: OutlineInputBorder(),
                                      ),
                                      keyboardType: TextInputType.number,
                                      onChanged: (value) {
                                        setState(() {
                                          zone.deliveryFee = double.tryParse(value) ?? 0.0;
                                        });
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                    ),
                                    child: const Text('Update'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text('Delete'),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}