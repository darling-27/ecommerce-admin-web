import 'package:flutter/material.dart';

class SupportTicket {
  final String id;
  final String title;
  final String description;
  final String category; // 'rider', 'order', 'general', etc.
  final String userId; // rider id or customer id
  final String userName;
  final String status; // 'open', 'in_progress', 'resolved', 'closed'
  final DateTime createdAt;
  final DateTime updatedAt;
  final String priority; // 'low', 'medium', 'high', 'urgent'

  SupportTicket({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.userId,
    required this.userName,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.priority = 'medium',
  });
}

class SupportTicketsScreen extends StatefulWidget {
  const SupportTicketsScreen({super.key});

  @override
  State<SupportTicketsScreen> createState() => _SupportTicketsScreenState();
}

class _SupportTicketsScreenState extends State<SupportTicketsScreen> {
  final List<SupportTicket> _tickets = [
    SupportTicket(
      id: 'TKT-001',
      title: 'Rider not responding',
      description: 'Customer reported that rider John Smith is not responding to calls.',
      category: 'rider',
      userId: 'R001',
      userName: 'John Smith',
      status: 'in_progress',
      createdAt: DateTime(2023, 6, 15, 10, 30),
      updatedAt: DateTime(2023, 6, 15, 11, 45),
      priority: 'high',
    ),
    SupportTicket(
      id: 'TKT-002',
      title: 'Order delivery delayed',
      description: 'Order #ORD-003 is 30 minutes behind schedule.',
      category: 'order',
      userId: 'C003',
      userName: 'Bob Johnson',
      status: 'open',
      createdAt: DateTime(2023, 6, 15, 12, 15),
      updatedAt: DateTime(2023, 6, 15, 12, 15),
      priority: 'medium',
    ),
    SupportTicket(
      id: 'TKT-003',
      title: 'Payment issue',
      description: 'Customer unable to complete payment for order #ORD-005.',
      category: 'order',
      userId: 'C005',
      userName: 'David Wilson',
      status: 'resolved',
      createdAt: DateTime(2023, 6, 14, 14, 20),
      updatedAt: DateTime(2023, 6, 14, 15, 30),
      priority: 'high',
    ),
    SupportTicket(
      id: 'TKT-004',
      title: 'Document upload issue',
      description: 'Rider Emma Johnson unable to upload driving license document.',
      category: 'rider',
      userId: 'R002',
      userName: 'Emma Johnson',
      status: 'open',
      createdAt: DateTime(2023, 6, 15, 9, 45),
      updatedAt: DateTime(2023, 6, 15, 9, 45),
      priority: 'low',
    ),
  ];

  String _selectedFilter = 'All';
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support Tickets'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              _showCreateTicketDialog();
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Support Tickets',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search tickets...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) => setState(() {}),
            ),
            const SizedBox(height: 16),
            _buildFilterChips(),
            const SizedBox(height: 16),
            Expanded(
              child: _tickets.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.help_outline,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'No support tickets found',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: () async {
                        // Simulate refresh
                        await Future.delayed(const Duration(seconds: 1));
                      },
                      child: ListView.builder(
                        itemCount: _tickets.length,
                        itemBuilder: (context, index) {
                          final ticket = _tickets[index];
                          if (!_matchesFilter(ticket)) return const SizedBox.shrink();
                          
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ExpansionTile(
                              title: Row(
                                children: [
                                  _buildPriorityIcon(ticket.priority),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          ticket.title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'ID: ${ticket.id}',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      _buildStatusChip(ticket.status),
                                      const SizedBox(width: 8),
                                      _buildCategoryChip(ticket.category),
                                      const SizedBox(width: 8),
                                      Text(
                                        'by ${ticket.userName}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    ticket.description,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Description',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey[700],
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(ticket.description),
                                      const SizedBox(height: 12),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Created: ${_formatDate(ticket.createdAt)}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          Text(
                                            'Updated: ${_formatDate(ticket.updatedAt)}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 16),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: ElevatedButton(
                                              onPressed: () {
                                                _openChat(context, ticket);
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.blue,
                                                foregroundColor: Colors.white,
                                              ),
                                              child: const Text('Open Chat'),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          PopupMenuButton<String>(
                                            onSelected: (value) => _handleTicketAction(value, ticket),
                                            itemBuilder: (context) => [
                                              const PopupMenuItem(
                                                value: 'update_status',
                                                child: ListTile(
                                                  leading: Icon(Icons.update, color: Colors.blue),
                                                  title: Text('Update Status'),
                                                ),
                                              ),
                                              const PopupMenuItem(
                                                value: 'change_priority',
                                                child: ListTile(
                                                  leading: Icon(Icons.priority_high, color: Colors.orange),
                                                  title: Text('Change Priority'),
                                                ),
                                              ),
                                              const PopupMenuItem(
                                                value: 'close_ticket',
                                                child: ListTile(
                                                  leading: Icon(Icons.close, color: Colors.red),
                                                  title: Text('Close Ticket'),
                                                ),
                                              ),
                                            ],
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Wrap(
      spacing: 8,
      children: [
        FilterChip(
          label: const Text('All'),
          selected: _selectedFilter == 'All',
          onSelected: (selected) => setState(() {
            _selectedFilter = selected ? 'All' : '';
          }),
        ),
        FilterChip(
          label: const Text('Open'),
          selected: _selectedFilter == 'Open',
          onSelected: (selected) => setState(() {
            _selectedFilter = selected ? 'Open' : (_selectedFilter == 'Open' ? '' : _selectedFilter);
          }),
        ),
        FilterChip(
          label: const Text('In Progress'),
          selected: _selectedFilter == 'In Progress',
          onSelected: (selected) => setState(() {
            _selectedFilter = selected ? 'In Progress' : (_selectedFilter == 'In Progress' ? '' : _selectedFilter);
          }),
        ),
        FilterChip(
          label: const Text('Resolved'),
          selected: _selectedFilter == 'Resolved',
          onSelected: (selected) => setState(() {
            _selectedFilter = selected ? 'Resolved' : (_selectedFilter == 'Resolved' ? '' : _selectedFilter);
          }),
        ),
        FilterChip(
          label: const Text('Rider'),
          selected: _selectedFilter == 'Rider',
          onSelected: (selected) => setState(() {
            _selectedFilter = selected ? 'Rider' : (_selectedFilter == 'Rider' ? '' : _selectedFilter);
          }),
        ),
        FilterChip(
          label: const Text('Order'),
          selected: _selectedFilter == 'Order',
          onSelected: (selected) => setState(() {
            _selectedFilter = selected ? 'Order' : (_selectedFilter == 'Order' ? '' : _selectedFilter);
          }),
        ),
      ],
    );
  }

  Widget _buildPriorityIcon(String priority) {
    Color color;
    IconData icon;

    switch (priority) {
      case 'urgent':
        color = Colors.red;
        icon = Icons.error;
        break;
      case 'high':
        color = Colors.orange;
        icon = Icons.warning;
        break;
      case 'medium':
        color = Colors.blue;
        icon = Icons.info;
        break;
      case 'low':
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      default:
        color = Colors.grey;
        icon = Icons.info;
    }

    return Icon(
      icon,
      size: 16,
      color: color,
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    String text;

    switch (status) {
      case 'open':
        color = Colors.orange;
        text = 'Open';
        break;
      case 'in_progress':
        color = Colors.blue;
        text = 'In Progress';
        break;
      case 'resolved':
        color = Colors.green;
        text = 'Resolved';
        break;
      case 'closed':
        color = Colors.grey;
        text = 'Closed';
        break;
      default:
        color = Colors.grey;
        text = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    Color color = Colors.purple;
    String text = category;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  bool _matchesFilter(SupportTicket ticket) {
    if (_selectedFilter.isEmpty) return true;
    
    if (_selectedFilter == 'All') return true;
    
    if (_selectedFilter == 'Open' && ticket.status == 'open') return true;
    if (_selectedFilter == 'In Progress' && ticket.status == 'in_progress') return true;
    if (_selectedFilter == 'Resolved' && ticket.status == 'resolved') return true;
    
    if (_selectedFilter == 'Rider' && ticket.category == 'rider') return true;
    if (_selectedFilter == 'Order' && ticket.category == 'order') return true;
    
    return false;
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _handleTicketAction(String value, SupportTicket ticket) {
    switch (value) {
      case 'update_status':
        _updateTicketStatus(ticket);
        break;
      case 'change_priority':
        _changeTicketPriority(ticket);
        break;
      case 'close_ticket':
        _closeTicket(ticket);
        break;
    }
  }

  void _updateTicketStatus(SupportTicket ticket) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Ticket Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Open'),
              value: 'open',
              groupValue: ticket.status,
              onChanged: (value) {},
            ),
            RadioListTile<String>(
              title: const Text('In Progress'),
              value: 'in_progress',
              groupValue: ticket.status,
              onChanged: (value) {},
            ),
            RadioListTile<String>(
              title: const Text('Resolved'),
              value: 'resolved',
              groupValue: ticket.status,
              onChanged: (value) {},
            ),
            RadioListTile<String>(
              title: const Text('Closed'),
              value: 'closed',
              groupValue: ticket.status,
              onChanged: (value) {},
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
              // Update status
              Navigator.pop(context);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _changeTicketPriority(SupportTicket ticket) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Ticket Priority'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Low'),
              value: 'low',
              groupValue: ticket.priority,
              onChanged: (value) {},
            ),
            RadioListTile<String>(
              title: const Text('Medium'),
              value: 'medium',
              groupValue: ticket.priority,
              onChanged: (value) {},
            ),
            RadioListTile<String>(
              title: const Text('High'),
              value: 'high',
              groupValue: ticket.priority,
              onChanged: (value) {},
            ),
            RadioListTile<String>(
              title: const Text('Urgent'),
              value: 'urgent',
              groupValue: ticket.priority,
              onChanged: (value) {},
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
              // Update priority
              Navigator.pop(context);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _closeTicket(SupportTicket ticket) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Close Ticket'),
        content: const Text('Are you sure you want to close this ticket?'),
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
                  content: Text('Ticket ${ticket.id} closed'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Close', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _openChat(BuildContext context, SupportTicket ticket) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SupportChatScreen(ticket: ticket),
      ),
    );
  }

  void _showCreateTicketDialog() {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController descController = TextEditingController();
    String category = 'general';
    String priority = 'medium';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create Support Ticket'),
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
              controller: descController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: category,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: ['general', 'rider', 'order', 'payment', 'account']
                  .map((cat) => DropdownMenuItem(
                        value: cat,
                        child: Text(cat.toUpperCase()),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) category = value;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: priority,
              decoration: const InputDecoration(
                labelText: 'Priority',
                border: OutlineInputBorder(),
              ),
              items: ['low', 'medium', 'high', 'urgent']
                  .map((prio) => DropdownMenuItem(
                        value: prio,
                        child: Text(prio.toUpperCase()),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) priority = value;
              },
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
              if (titleController.text.isNotEmpty && descController.text.isNotEmpty) {
                // Create new ticket
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Ticket created successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }
}

class SupportChatScreen extends StatelessWidget {
  final SupportTicket ticket;

  const SupportChatScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Support Chat - ${ticket.id}'),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isMe ? 'Admin' : ticket.userName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: isMe ? Colors.white : Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isMe 
                            ? 'Hello, I am looking into your issue and will get back to you shortly.' 
                            : 'Hi, I\'m having trouble with ${ticket.description.toLowerCase().split('.').first}.',
                          style: TextStyle(
                            color: isMe ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
                          style: TextStyle(
                            fontSize: 10,
                            color: isMe ? Colors.grey[300] : Colors.grey[600],
                          ),
                        ),
                      ],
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