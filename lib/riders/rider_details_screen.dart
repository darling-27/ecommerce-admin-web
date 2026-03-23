import 'package:flutter/material.dart';
import '../models/rider_model.dart';

class RiderDetailsScreen extends StatelessWidget {
  final RiderModel rider;

  const RiderDetailsScreen({super.key, required this.rider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rider Details'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) => _handleMenuAction(context, value),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: ListTile(
                  leading: Icon(Icons.edit, color: Colors.blue),
                  title: Text('Edit Rider'),
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete, color: Colors.red),
                  title: Text('Delete Rider'),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            _buildProfileHeader(),
            const SizedBox(height: 24),
            
            // Action Buttons
            _buildActionButtons(context),
            const SizedBox(height: 24),
            
            // Rider Information
            _buildInfoSection('Personal Information', [
              _buildInfoRow('Name', rider.name),
              _buildInfoRow('Phone', rider.phone),
              _buildInfoRow('Email', rider.email),
              _buildInfoRow('Joined Date', rider.joinedDate),
              _buildInfoRow('Status', rider.status),
              _buildInfoRow('PAN Card Number', rider.panCardNumber),
            ]),
            const SizedBox(height: 16),
            
            // Store Information
            _buildInfoSection('Store Information', [
              _buildInfoRow('Store Name', rider.storeName),
              _buildInfoRow('Store Address', rider.storeAddress),
            ]),
            const SizedBox(height: 16),
            
            // Statistics
            _buildInfoSection('Statistics', [
              _buildInfoRow('Total Orders', rider.totalOrders.toString()),
              _buildInfoRow('Rating', rider.rating.toString()),
            ]),
            const SizedBox(height: 16),
            
            // Vehicle Information
            _buildVehicleInfoSection(),
            const SizedBox(height: 16),
            
            // Document Information
            _buildDocumentInfoSection(),
            const SizedBox(height: 16),
            
            // Driving License Information
            _buildDrivingLicenseInfoSection(),
            const SizedBox(height: 16),
            
            // Ratings & Reviews
            _buildRatingsReviewsSection(),
            const SizedBox(height: 16),
            
            // Online Status Toggle
            _buildStatusToggleSection(context),
            const SizedBox(height: 24),
            
            // Additional Actions
            _buildAdditionalActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: Colors.blue.withValues(alpha: 0.1),
          child: Icon(
            Icons.person,
            size: 40,
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rider.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'ID: ${rider.id}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    rider.status == 'active' ? Icons.check_circle : Icons.error,
                    color: rider.status == 'active' ? Colors.green : Colors.red,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    rider.status.toUpperCase(),
                    style: TextStyle(
                      color: rider.status == 'active' ? Colors.green : Colors.red,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _getRatingColor(rider.rating).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                Icons.star,
                color: _getRatingColor(rider.rating),
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                '${rider.rating}',
                style: TextStyle(
                  color: _getRatingColor(rider.rating),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildActionButton(
          context,
          'Edit Info',
          Icons.edit,
          Colors.blue,
          () => _handleEdit(context, rider),
        ),
        _buildActionButton(
          context,
          'Documents',
          Icons.document_scanner,
          Colors.green,
          () => _viewDocuments(context, rider),
        ),
        _buildActionButton(
          context,
          'Orders',
          Icons.shopping_cart,
          Colors.orange,
          () => _viewOrders(context, rider),
        ),
        _buildActionButton(
          context,
          'Chat',
          Icons.chat,
          Colors.purple,
          () => _openChat(context, rider),
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, String title, IconData icon, Color color, VoidCallback onPressed) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdditionalActions(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Administrator Actions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildOutlinedAction(
                  context,
                  'Suspend',
                  Icons.block,
                  Colors.red,
                  () => _handleMenuAction(context, 'delete'),
                ),
                _buildOutlinedAction(
                  context,
                  'Notify',
                  Icons.notification_add,
                  Colors.orange,
                  () => _showNotificationForm(context, rider),
                ),
                _buildOutlinedAction(
                  context,
                  'Messages',
                  Icons.message,
                  Colors.blue,
                  () => _showMessageForm(context, rider),
                ),
                _buildOutlinedAction(
                  context,
                  'History',
                  Icons.history,
                  Colors.green,
                  () => _showHistory(context, rider),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOutlinedAction(BuildContext context, String title, IconData icon, Color color, VoidCallback onPressed) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16, color: color),
      label: Text(title, style: TextStyle(color: color)),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: color),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 4.5) return Colors.green;
    if (rating >= 4.0) return Colors.lightGreen;
    if (rating >= 3.5) return Colors.orange;
    return Colors.red;
  }

  Widget _buildVehicleInfoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.directions_car, color: Colors.blue),
              SizedBox(width: 8),
              Text(
                'Vehicle Information',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoRow('Vehicle Type', rider.vehicleType),
          _buildInfoRow('Vehicle Number', rider.vehicleNumber),
          _buildInfoRow('RC Number', rider.rcNumber),
          _buildInfoRow('Number Plate', rider.numberPlate),
        ],
      ),
    );
  }

  Widget _buildDocumentInfoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.picture_as_pdf, color: Colors.red),
              SizedBox(width: 8),
              Text(
                'Document Information',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoRow('PAN Card Number', rider.panCardNumber),
          _buildDocumentViewButton('View PAN Card', rider.panCardImageUrl),
          _buildInfoRow('RC Number', rider.rcNumber),
          _buildDocumentViewButton('View RC Document', rider.rcImageUrl),
        ],
      ),
    );
  }

  Widget _buildDrivingLicenseInfoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.card_membership, color: Colors.green),
              SizedBox(width: 8),
              Text(
                'Driving License Information',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoRow('License Number', rider.drivingLicenseNumber),
          _buildDocumentViewButton('View Driving License', rider.drivingLicenseImageUrl),
        ],
      ),
    );
  }

  Widget _buildDocumentViewButton(String label, String url) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton.icon(
        onPressed: () {
          // Open document viewer
        },
        icon: const Icon(Icons.visibility),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }

  Widget _buildRatingsReviewsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.reviews, color: Colors.orange),
              SizedBox(width: 8),
              Text(
                'Ratings & Reviews',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.star, color: _getRatingColor(rider.rating), size: 20),
              const SizedBox(width: 4),
              Text('${rider.rating}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              Text('(${rider.totalOrders} reviews)', style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 12),
          const ListTile(
            leading: CircleAvatar(
              radius: 16,
              child: Text('JD', style: TextStyle(fontSize: 12)),
            ),
            title: Text('John Doe', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.grey, size: 16),
                  ],
                ),
                SizedBox(height: 4),
                Text('Great service! Delivered on time.', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
          const ListTile(
            leading: CircleAvatar(
              radius: 16,
              child: Text('SJ', style: TextStyle(fontSize: 12)),
            ),
            title: Text('Sarah Johnson', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                  ],
                ),
                SizedBox(height: 4),
                Text('Excellent delivery experience!', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusToggleSection(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.power_settings_new, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Online/Offline Status',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Online Status', style: TextStyle(fontSize: 16)),
                Switch(
                  value: rider.status == 'active',
                  onChanged: (bool value) {
                    _toggleOnlineStatus(context, value);
                  },
                  thumbColor: MaterialStateProperty.all(Colors.green),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Block/Activate Rider', style: TextStyle(fontSize: 16)),
                Switch(
                  value: rider.status != 'blocked',
                  onChanged: (bool value) {
                    _toggleBlockStatus(context, value);
                  },
                  thumbColor: MaterialStateProperty.all(Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _toggleOnlineStatus(BuildContext context, bool online) {
    String newStatus = online ? 'active' : 'offline';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Rider status updated to ${newStatus.toUpperCase()}')),
    );
  }

  void _toggleBlockStatus(BuildContext context, bool activate) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Rider has been ${activate ? 'activated' : 'blocked'}')),
    );
  }

  void _handleMenuAction(BuildContext context, String action) {
    switch (action) {
      case 'edit':
        _handleEdit(context, rider);
        break;
      case 'delete':
        _showDeleteConfirmation(context, rider);
        break;
    }
  }

  void _handleEdit(BuildContext context, RiderModel rider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit rider: ${rider.name}')),
    );
  }

  void _viewDocuments(BuildContext context, RiderModel rider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('View documents for: ${rider.name}')),
    );
  }

  void _viewOrders(BuildContext context, RiderModel rider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('View orders for: ${rider.name}')),
    );
  }

  void _openChat(BuildContext context, RiderModel rider) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(rider: rider),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, RiderModel rider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Rider'),
        content: Text('Are you sure you want to delete ${rider.name}? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Rider ${rider.name} deleted'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showNotificationForm(BuildContext context, RiderModel rider) {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController messageController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Send Notification'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: messageController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Message',
                border: OutlineInputBorder(),
              ),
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
                const SnackBar(
                  content: Text('Notification sent successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  void _showMessageForm(BuildContext context, RiderModel rider) {
    final TextEditingController messageController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Send Message'),
        content: TextField(
          controller: messageController,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Message',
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
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Message sent successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  void _showHistory(BuildContext context, RiderModel rider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Show history for: ${rider.name}')),
    );
  }
}

class ChatScreen extends StatelessWidget {
  final RiderModel rider;

  const ChatScreen({super.key, required this.rider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat with ${rider.name}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 5, // Sample messages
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
                        : 'Hi, this is a sample message from ${rider.name}.',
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
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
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