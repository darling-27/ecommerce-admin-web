import 'package:flutter/material.dart';

class FoodItem {
  final String id;
  final String name;
  final String categoryId;
  final String categoryName;
  final String description;
  final String imageUrl; // This will be a URL from backend storage
  final bool isActive;
  final int productCount;
  final DateTime createdAt;

  FoodItem({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.categoryName,
    required this.description,
    required this.imageUrl,
    required this.isActive,
    required this.productCount,
    required this.createdAt,
  });
}

class FoodItemsScreen extends StatefulWidget {
  final String categoryId;
  final String categoryName;

  const FoodItemsScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<FoodItemsScreen> createState() => _FoodItemsScreenState();
}

class _FoodItemsScreenState extends State<FoodItemsScreen> {
  final List<FoodItem> _allFoodItems = [
    FoodItem(
      id: 'FI001',
      name: 'Burgers',
      categoryId: 'CAT001',
      categoryName: 'Food',
      description: 'Delicious beef and chicken burgers',
      imageUrl: 'https://via.placeholder.com/150/FF6B6B/FFFFFF?text=Burgers',
      isActive: true,
      productCount: 12,
      createdAt: DateTime(2023, 1, 15),
    ),
    FoodItem(
      id: 'FI002',
      name: 'Pizza',
      categoryId: 'CAT001',
      categoryName: 'Food',
      description: 'Freshly baked pizzas with various toppings',
      imageUrl: 'https://via.placeholder.com/150/4ECDC4/FFFFFF?text=Pizza',
      isActive: true,
      productCount: 8,
      createdAt: DateTime(2023, 1, 20),
    ),
    FoodItem(
      id: 'FI003',
      name: 'Soft Drinks',
      categoryId: 'CAT002',
      categoryName: 'Beverages',
      description: 'Refreshing carbonated beverages',
      imageUrl: 'https://via.placeholder.com/150/A8E6CF/FFFFFF?text=Drinks',
      isActive: true,
      productCount: 6,
      createdAt: DateTime(2023, 2, 20),
    ),
    FoodItem(
      id: 'FI004',
      name: 'Coffee',
      categoryId: 'CAT002',
      categoryName: 'Beverages',
      description: 'Premium coffee blends and espresso',
      imageUrl: 'https://via.placeholder.com/150/DDA0DD/FFFFFF?text=Coffee',
      isActive: true,
      productCount: 4,
      createdAt: DateTime(2023, 2, 25),
    ),
    FoodItem(
      id: 'FI005',
      name: 'Ice Cream',
      categoryId: 'CAT003',
      categoryName: 'Desserts',
      description: 'Creamy ice cream flavors',
      imageUrl: 'https://via.placeholder.com/150/FFB347/FFFFFF?text=Ice+Cream',
      isActive: false,
      productCount: 5,
      createdAt: DateTime(2023, 3, 10),
    ),
  ];

  late List<FoodItem> _filteredFoodItems;

  @override
  void initState() {
    super.initState();
    _filterFoodItems();
  }

  void _filterFoodItems() {
    setState(() {
      _filteredFoodItems = _allFoodItems
          .where((item) => item.categoryId == widget.categoryId)
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.categoryName} - Food Items'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _showAddFoodItemDialog,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manage Food Items in ${widget.categoryName}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search food items...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) => _filterFoodItemsByName(value),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _filteredFoodItems.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.restaurant_menu,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No food items found',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Add your first food item to get started',
                            style: TextStyle(
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredFoodItems.length,
                      itemBuilder: (context, index) {
                        final foodItem = _filteredFoodItems[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: _getFoodItemColor(foodItem.name),
                              radius: 25,
                              child: Icon(
                                _getFoodItemIcon(foodItem.name),
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            title: Text(
                              foodItem.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(foodItem.description),
                                Text('${foodItem.productCount} products'),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Switch(
                                  value: foodItem.isActive,
                                  onChanged: (value) => _toggleFoodItemStatus(index, value),
                                  activeThumbColor: Colors.green,
                                ),
                                PopupMenuButton<String>(
                                  onSelected: (value) => _handleMenuAction(value, index),
                                  itemBuilder: (context) => [
                                    const PopupMenuItem(
                                      value: 'edit',
                                      child: Row(
                                        children: [
                                          Icon(Icons.edit, size: 20),
                                          SizedBox(width: 8),
                                          Text('Edit'),
                                        ],
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: 'products',
                                      child: Row(
                                        children: [
                                          Icon(Icons.inventory, size: 20),
                                          SizedBox(width: 8),
                                          Text('View Products'),
                                        ],
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: 'delete',
                                      child: Row(
                                        children: [
                                          Icon(Icons.delete, size: 20, color: Colors.red),
                                          SizedBox(width: 8),
                                          Text('Delete', style: TextStyle(color: Colors.red)),
                                        ],
                                      ),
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

  void _filterFoodItemsByName(String query) {
    setState(() {
      if (query.isEmpty) {
        _filterFoodItems();
      } else {
        _filteredFoodItems = _allFoodItems
            .where((item) =>
                item.categoryId == widget.categoryId &&
                item.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _showAddFoodItemDialog() {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    String imageUrl = 'https://via.placeholder.com/150/DDDDDD/888888?text=Food+Item';
    bool isActive = true;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add New Food Item'),
          content: SizedBox(
            width: 400,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Food Item Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Image URL (from backend storage)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => imageUrl = value,
                  ),
                  const SizedBox(height: 16),
                  // Preview of the image
                  if (imageUrl.isNotEmpty)
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.image_not_supported, size: 40);
                          },
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Active Status'),
                      Switch(
                        value: isActive,
                        onChanged: (value) => setState(() => isActive = value),
                        activeThumbColor: Colors.green,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  _addFoodItem(
                    nameController.text,
                    descriptionController.text,
                    imageUrl,
                    isActive,
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  void _addFoodItem(String name, String description, String imageUrl, bool isActive) {
    setState(() {
      _allFoodItems.add(
        FoodItem(
          id: 'FI${DateTime.now().millisecondsSinceEpoch}',
          name: name,
          categoryId: widget.categoryId,
          categoryName: widget.categoryName,
          description: description,
          imageUrl: imageUrl,
          isActive: isActive,
          productCount: 0,
          createdAt: DateTime.now(),
        ),
      );
      _filterFoodItems();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Food item "$name" added successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _toggleFoodItemStatus(int index, bool isActive) {
    setState(() {
      final originalIndex = _allFoodItems.indexOf(_filteredFoodItems[index]);
      _allFoodItems[originalIndex] = FoodItem(
        id: _allFoodItems[originalIndex].id,
        name: _allFoodItems[originalIndex].name,
        categoryId: _allFoodItems[originalIndex].categoryId,
        categoryName: _allFoodItems[originalIndex].categoryName,
        description: _allFoodItems[originalIndex].description,
        imageUrl: _allFoodItems[originalIndex].imageUrl,
        isActive: isActive,
        productCount: _allFoodItems[originalIndex].productCount,
        createdAt: _allFoodItems[originalIndex].createdAt,
      );
      _filteredFoodItems[index] = _allFoodItems[originalIndex];
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Food item "${_filteredFoodItems[index].name}" marked as ${isActive ? 'active' : 'inactive'}'),
        backgroundColor: isActive ? Colors.green : Colors.orange,
      ),
    );
  }

  void _handleMenuAction(String action, int index) {
    switch (action) {
      case 'edit':
        _showEditFoodItemDialog(index);
        break;
      case 'products':
        _navigateToProducts(index);
        break;
      case 'delete':
        _showDeleteConfirmation(index);
        break;
    }
  }

  void _showEditFoodItemDialog(int index) {
    final foodItem = _filteredFoodItems[index];
    final nameController = TextEditingController(text: foodItem.name);
    final descriptionController = TextEditingController(text: foodItem.description);
    String imageUrl = foodItem.imageUrl;
    bool isActive = foodItem.isActive;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Edit Food Item'),
          content: SizedBox(
            width: 400,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Food Item Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: TextEditingController(text: imageUrl),
                    decoration: const InputDecoration(
                      labelText: 'Image URL (from backend storage)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => setState(() => imageUrl = value),
                  ),
                  const SizedBox(height: 16),
                  // Preview of the image
                  if (imageUrl.isNotEmpty)
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.image_not_supported, size: 40);
                          },
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Active Status'),
                      Switch(
                        value: isActive,
                        onChanged: (value) => setState(() => isActive = value),
                        activeThumbColor: Colors.green,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                _updateFoodItem(index, nameController.text, descriptionController.text, imageUrl, isActive);
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _updateFoodItem(int index, String name, String description, String imageUrl, bool isActive) {
    setState(() {
      final originalIndex = _allFoodItems.indexOf(_filteredFoodItems[index]);
      _allFoodItems[originalIndex] = FoodItem(
        id: _allFoodItems[originalIndex].id,
        name: name,
        categoryId: _allFoodItems[originalIndex].categoryId,
        categoryName: _allFoodItems[originalIndex].categoryName,
        description: description,
        imageUrl: imageUrl,
        isActive: isActive,
        productCount: _allFoodItems[originalIndex].productCount,
        createdAt: _allFoodItems[originalIndex].createdAt,
      );
      _filteredFoodItems[index] = _allFoodItems[originalIndex];
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Food item "$name" updated successfully'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _navigateToProducts(int index) {
    final foodItem = _filteredFoodItems[index];
    // Navigate to products screen (to be implemented)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigate to products for "${foodItem.name}"'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _showDeleteConfirmation(int index) {
    final foodItem = _filteredFoodItems[index];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Food Item'),
        content: Text('Are you sure you want to delete "${foodItem.name}"? This action cannot be undone and will affect ${foodItem.productCount} products.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteFoodItem(index);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _deleteFoodItem(int index) {
    final foodItem = _filteredFoodItems[index];
    final originalIndex = _allFoodItems.indexOf(foodItem);
    setState(() {
      _allFoodItems.removeAt(originalIndex);
      _filterFoodItems();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Food item "${foodItem.name}" deleted (${foodItem.productCount} products affected)'),
        backgroundColor: Colors.red,
      ),
    );
  }

  Color _getFoodItemColor(String itemName) {
    switch (itemName.toLowerCase()) {
      case 'burgers':
        return Colors.red;
      case 'pizza':
        return Colors.orange;
      case 'soft drinks':
      case 'drinks':
        return Colors.blue;
      case 'coffee':
        return Colors.brown;
      case 'ice cream':
        return Colors.pink;
      default:
        return Colors.grey;
    }
  }

  IconData _getFoodItemIcon(String itemName) {
    switch (itemName.toLowerCase()) {
      case 'burgers':
        return Icons.lunch_dining;
      case 'pizza':
        return Icons.local_pizza;
      case 'soft drinks':
      case 'drinks':
        return Icons.local_bar;
      case 'coffee':
        return Icons.local_cafe;
      case 'ice cream':
        return Icons.icecream;
      default:
        return Icons.restaurant;
    }
  }
}