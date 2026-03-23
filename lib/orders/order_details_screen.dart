import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../models/rider_model.dart';
import '../customers/customer_list_screen.dart';
import '../customers/customer_details_screen.dart';
import '../riders/rider_details_screen.dart';
import 'widgets/assign_rider_dialog.dart';

class OrderDetailsScreen extends StatelessWidget {
  final OrderModel order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Details - ${order.id}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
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
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _getStatusColor(order.status).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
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
                    const SizedBox(height: 16),
                    _buildDetailRow('Customer:', order.customerName),
                    _buildDetailRow('Customer ID:', order.customerId),
                    _buildDetailRow('Customer Phone:', order.customerPhone),
                    _buildDetailRow('Customer Address:', order.customerAddress),
                    _buildDetailRow('Amount:', '₹${order.amount.toStringAsFixed(2)}'),
                    _buildDetailRow('Date:', order.orderDate),
                    if (order.riderName.isNotEmpty) ...[
                      _buildDetailRow('Assigned Rider:', order.riderName),
                      _buildDetailRow('Rider ID:', order.riderId),
                    ] else
                      _buildDetailRow('Assigned Rider:', 'Not assigned'),
                    if (order.sellerName.isNotEmpty) ...[
                      _buildDetailRow('Seller:', order.sellerName),
                      _buildDetailRow('Seller Email:', order.sellerEmail),
                      _buildDetailRow('Seller Phone:', order.sellerPhone),
                      _buildDetailRow('Store Name:', order.sellerStoreName),
                      _buildDetailRow('Store Address:', order.sellerStoreAddress),
                    ],
                    _buildDetailRow('Preparation Status:', order.prepStatus.isNotEmpty ? order.prepStatus : 'N/A'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Timeline',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Column(
                      children: [
                        _buildTimelineItem('Order Placed', order.orderDate, _isStatusReached('placed')),
                        _buildTimelineItem('Order Confirmed', order.orderDate, _isStatusReached('confirmed')),
                        _buildTimelineItem('Preparing', order.orderDate, _isStatusReached('preparing')),
                        _buildTimelineItem('Ready', order.orderDate, _isStatusReached('ready')),
                        _buildTimelineItem('Rider Assigned', order.orderDate, _isStatusReached('assigned')),
                        _buildTimelineItem('Picked Up', order.orderDate, _isStatusReached('picked_up')),
                        _buildTimelineItem('On the Way', order.orderDate, _isStatusReached('on_the_way')),
                        _buildTimelineItem('Delivered', order.deliveryDate, _isStatusReached('delivered')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Actions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (order.status == 'placed') ...[
                      ElevatedButton(
                        onPressed: () {
                          // Confirm order
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Confirm Order'),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (order.status == 'confirmed' && order.riderName.isEmpty) ...[
                      ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => const AssignRiderDialog(),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Assign Rider'),
                      ),
                      const SizedBox(height: 8),
                    ],
                    // Preparation status buttons
                    if (order.prepStatus != 'preparing' && order.status == 'confirmed') ...[
                      ElevatedButton(
                        onPressed: () {
                          // Mark as preparing
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Start Preparing'),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (order.prepStatus == 'preparing') ...[
                      ElevatedButton(
                        onPressed: () {
                          // Mark as ready
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Mark Ready'),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (order.status == 'ready' || order.prepStatus == 'ready') ...[
                      ElevatedButton(
                        onPressed: () {
                          // Mark as picked up
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Mark as Picked Up'),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (order.status == 'picked_up') ...[
                      ElevatedButton(
                        onPressed: () {
                          // Mark as on the way
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Mark On the Way'),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (order.status == 'on_the_way') ...[
                      ElevatedButton(
                        onPressed: () {
                          // Mark as delivered
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Mark as Delivered'),
                      ),
                      const SizedBox(height: 8),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              _updateOrderStatus(context, order);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Update Status'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              _viewCustomerDetails(context, order);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('View Customer'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (order.riderName.isNotEmpty) ...[
                      ElevatedButton(
                        onPressed: () {
                          _viewRiderDetails(context, order);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('View Rider'),
                      ),
                    ],
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        _reportIssue(context, order);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Report Issue'),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        _openSupportChat(context, order);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Open Support Chat'),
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

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Flexible(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(String title, String time, bool isActive) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? Colors.green : Colors.grey,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isActive ? Colors.black : Colors.grey,
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    color: isActive ? Colors.grey : Colors.grey.shade400,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _isStatusReached(String statusToCheck) {
    // Define the order of statuses
    final statusOrder = ['placed', 'confirmed', 'preparing', 'ready', 'assigned', 'picked_up', 'on_the_way', 'delivered'];
    
    // Find the current status index
    final currentStatusIndex = statusOrder.indexOf(order.status);
    final targetStatusIndex = statusOrder.indexOf(statusToCheck);
    
    // If current status is not found, return false
    if (currentStatusIndex == -1) return false;
    
    // Return true if current status is at or beyond the target status
    return currentStatusIndex >= targetStatusIndex;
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

  void _reportIssue(BuildContext context, OrderModel order) {
    final TextEditingController issueController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Issue'),
        content: TextField(
          controller: issueController,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Describe the issue...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (issueController.text.isNotEmpty) {
                // Add issue to order
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Issue reported for order ${order.id}'),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  void _updateOrderStatus(BuildContext context, OrderModel order) {
    // Show status update dialog
    final List<String> statuses = [
      'placed', 'confirmed', 'preparing', 'ready', 'assigned', 
      'picked_up', 'on_the_way', 'delivered'
    ];
    
    String selectedStatus = order.status;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Order Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Select new status:'),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: selectedStatus,
              isExpanded: true,
              items: statuses.map((status) => DropdownMenuItem(
                value: status,
                child: Text(status.replaceAll('_', ' ').toUpperCase()),
              )).toList(),
              onChanged: (value) => selectedStatus = value!,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Order ${order.id} status updated to ${selectedStatus.toUpperCase()}'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _viewCustomerDetails(BuildContext context, OrderModel order) {
    // Navigate to customer details screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CustomerDetailsScreen(
          customer: Customer(
            id: order.customerId,
            name: order.customerName,
            email: order.customerEmail,
            phone: order.customerPhone,
            address: order.customerAddress,
            totalOrders: 15,
            totalSpent: 450.0,
            joinDate: '2023-01-15',
          ),
        ),
      ),
    );
  }

  void _viewRiderDetails(BuildContext context, OrderModel order) {
    // Navigate to rider details screen
    if (order.riderId.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RiderDetailsScreen(
            rider: RiderModel(
              id: order.riderId,
              name: order.riderName,
              email: 'rider@example.com',
              phone: '+1234567890',
              status: 'active',
              rating: 4.8,
              totalOrders: 120,
              vehicleType: 'Motorcycle',
              vehicleNumber: 'XYZ-1234',
              rcNumber: 'RC123456789',
              numberPlate: 'XYZ-1234',
              panCardNumber: 'ABCDE1234F',
              drivingLicenseNumber: 'DL123456789',
              storeName: 'Sample Store',
              storeAddress: '123 Main St',
              joinedDate: '2023-03-15',
              panCardImageUrl: '',
              rcImageUrl: '',
              drivingLicenseImageUrl: '',
            ),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No rider assigned to this order'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  void _openSupportChat(BuildContext context, OrderModel order) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SupportChatScreen(order: order),
      ),
    );
  }
}

class SupportChatScreen extends StatelessWidget {
  final OrderModel order;

  const SupportChatScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Support Chat - Order ${order.id}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 3, // Sample messages
              itemBuilder: (context, index) {
                bool isMe = index % 2 == 0;
                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isMe ? Colors.blue : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isMe 
                        ? 'Hello, this is a sample message from admin.' 
                        : 'Hi, this is a sample support message regarding your order.',
                      style: TextStyle(
                        color: isMe ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    // Send message
                  },
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
