import 'package:flutter/material.dart';
import '../models/rider_model.dart';
import '../controllers/rider_controller.dart';
import 'rider_details_screen.dart';
import 'rider_performance_screen.dart';
import 'widgets/rider_card.dart';

class RiderListScreen extends StatefulWidget {
  const RiderListScreen({super.key});

  @override
  State<RiderListScreen> createState() => _RiderListScreenState();
}

class _RiderListScreenState extends State<RiderListScreen> {
  final RiderController _riderController = RiderController();
  List<RiderModel> _filteredRiders = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredRiders = _riderController.riders;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _filteredRiders = _riderController.riders
          .where((rider) =>
              rider.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
              rider.id.toLowerCase().contains(_searchController.text.toLowerCase()) ||
              rider.phone.contains(_searchController.text))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riders Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'All Riders',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name, ID or phone...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => _searchController.clear(),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _filteredRiders.isEmpty
                  ? const Center(child: Text('No riders found'))
                  : ListView.builder(
                      itemCount: _filteredRiders.length,
                      itemBuilder: (context, index) {
                        final rider = _filteredRiders[index];
                        return GestureDetector(
                          onLongPress: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RiderPerformanceScreen(
                                  riderId: rider.id,
                                  riderName: rider.name,
                                ),
                              ),
                            );
                          },
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => RiderDetailsScreen(rider: rider),
                                ),
                              );
                            },
                            child: RiderCard(rider: rider),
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