import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../controllers/order_controller.dart';
import 'order_details_screen.dart';
import 'widgets/assign_rider_dialog.dart';

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({super.key});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  final OrderController _orderController = OrderController();
  List<OrderModel> _filteredOrders = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredOrders = _orderController.orders;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _filteredOrders = _orderController.orders
          .where((order) =>
              order.id.toLowerCase().contains(_searchController.text.toLowerCase()) ||
              order.customerName.toLowerCase().contains(_searchController.text.toLowerCase()) ||
              order.customerId.toLowerCase().contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'All Orders',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search orders by ID, customer name, or customer ID...',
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
              child: _filteredOrders.isEmpty
                  ? const Center(child: Text('No orders found'))
                  : ListView.builder(
                      itemCount: _filteredOrders.length,
                      itemBuilder: (context, index) {
                        final order = _filteredOrders[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      order.id,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: _getStatusColor(order.status).withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        order.status.replaceAll('_', ' ').toUpperCase(),
                                        style: TextStyle(
                                          color: _getStatusColor(order.status),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Customer: ${order.customerName}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                                Text(
                                  'Amount: \$${order.amount.toStringAsFixed(2)}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                                Text(
                                  'Date: ${order.orderDate}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                                if (order.riderName.isNotEmpty)
                                  Text(
                                    'Rider: ${order.riderName}',
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => OrderDetailsScreen(order: order),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text('View Details'),
                                    ),
                                    const SizedBox(width: 8),
                                    if (order.status == 'placed')
                                      ElevatedButton(
                                        onPressed: () {
                                          _confirmOrder(context, order);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green,
                                          foregroundColor: Colors.white,
                                        ),
                                        child: const Text('Confirm'),
                                      ),
                                    const SizedBox(width: 8),
                                    if (order.status == 'confirmed' && order.riderId.isEmpty)
                                      ElevatedButton(
                                        onPressed: () {
                                          _assignRider(context, order);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.orange,
                                          foregroundColor: Colors.white,
                                        ),
                                        child: const Text('Assign Rider'),
                                      ),
                                    const SizedBox(width: 8),
                                    if (order.prepStatus == 'confirmed' || order.prepStatus == 'preparing')
                                      ElevatedButton(
                                        onPressed: () {
                                          _markReady(context, order);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.purple,
                                          foregroundColor: Colors.white,
                                        ),
                                        child: const Text('Mark Ready'),
                                      ),
                                    const SizedBox(width: 8),
                                    if (order.status == 'ready' || order.prepStatus == 'ready')
                                      ElevatedButton(
                                        onPressed: () {
                                          _pickUpOrder(context, order);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.indigo,
                                          foregroundColor: Colors.white,
                                        ),
                                        child: const Text('Pick Up'),
                                      ),
                                    const SizedBox(width: 8),
                                    if (order.status == 'picked_up')
                                      ElevatedButton(
                                        onPressed: () {
                                          _deliverOrder(context, order);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.teal,
                                          foregroundColor: Colors.white,
                                        ),
                                        child: const Text('Deliver'),
                                      ),
                                  ],
                                ),
                              ],
                            ),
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'delivered':
        return Colors.green;
      case 'on_the_way':
        return Colors.indigo;
      case 'picked_up':
        return Colors.purple;
      case 'assigned':
        return Colors.orange;
      case 'confirmed':
        return Colors.green;
      case 'placed':
        return Colors.blue;
      case 'in_transit':
        return Colors.orange;
      case 'processing':
        return Colors.blue;
      case 'ready':
        return Colors.purple;
      case 'preparing':
        return Colors.yellow[700]!;
      default:
        return Colors.grey;
    }
  }

  void _confirmOrder(BuildContext context, OrderModel order) {
    final updatedOrder = order.copyWith(status: 'confirmed');
    final orderIndex = _orderController.orders.indexWhere((o) => o.id == order.id);
    if (orderIndex != -1) {
      setState(() {
        final ordersCopy = List<OrderModel>.from(_orderController.orders);
        ordersCopy[orderIndex] = updatedOrder;
        _filteredOrders = ordersCopy.where((o) =>
            o.id.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            o.customerName.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            o.customerId.toLowerCase().contains(_searchController.text.toLowerCase())).toList();
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.id} confirmed'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _assignRider(BuildContext context, OrderModel order) {
    showDialog(
      context: context,
      builder: (context) => const AssignRiderDialog(),
    ).then((selectedRiderId) async {
      if (selectedRiderId != null) {
        final updatedOrder = order.copyWith(
          riderId: selectedRiderId,
          riderName: selectedRiderId.substring(0, 2) + " Rider", // Simple name generation
          status: 'assigned',
        );
        
        final orderIndex = _orderController.orders.indexWhere((o) => o.id == order.id);
        if (orderIndex != -1) {
          setState(() {
            final ordersCopy = List<OrderModel>.from(_orderController.orders);
            ordersCopy[orderIndex] = updatedOrder;
            _filteredOrders = ordersCopy.where((o) =>
                o.id.toLowerCase().contains(_searchController.text.toLowerCase()) ||
                o.customerName.toLowerCase().contains(_searchController.text.toLowerCase()) ||
                o.customerId.toLowerCase().contains(_searchController.text.toLowerCase())).toList();
          });
        }
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Rider assigned to order ${order.id}'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    });
  }

  void _markReady(BuildContext context, OrderModel order) {
    final updatedOrder = order.copyWith(
      prepStatus: 'ready',
      status: 'ready',
    );
    final orderIndex = _orderController.orders.indexWhere((o) => o.id == order.id);
    if (orderIndex != -1) {
      setState(() {
        final ordersCopy = List<OrderModel>.from(_orderController.orders);
        ordersCopy[orderIndex] = updatedOrder;
        _filteredOrders = ordersCopy.where((o) =>
            o.id.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            o.customerName.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            o.customerId.toLowerCase().contains(_searchController.text.toLowerCase())).toList();
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.id} marked as ready'),
        backgroundColor: Colors.purple,
      ),
    );
  }

  void _pickUpOrder(BuildContext context, OrderModel order) {
    final updatedOrder = order.copyWith(
      status: 'picked_up',
    );
    final orderIndex = _orderController.orders.indexWhere((o) => o.id == order.id);
    if (orderIndex != -1) {
      setState(() {
        final ordersCopy = List<OrderModel>.from(_orderController.orders);
        ordersCopy[orderIndex] = updatedOrder;
        _filteredOrders = ordersCopy.where((o) =>
            o.id.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            o.customerName.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            o.customerId.toLowerCase().contains(_searchController.text.toLowerCase())).toList();
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.id} picked up'),
        backgroundColor: Colors.indigo,
      ),
    );
  }

  void _deliverOrder(BuildContext context, OrderModel order) {
    final updatedOrder = order.copyWith(
      status: 'delivered',
    );
    final orderIndex = _orderController.orders.indexWhere((o) => o.id == order.id);
    if (orderIndex != -1) {
      setState(() {
        final ordersCopy = List<OrderModel>.from(_orderController.orders);
        ordersCopy[orderIndex] = updatedOrder;
        _filteredOrders = ordersCopy.where((o) =>
            o.id.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            o.customerName.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            o.customerId.toLowerCase().contains(_searchController.text.toLowerCase())).toList();
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.id} delivered'),
        backgroundColor: Colors.teal,
      ),
    );
  }
}