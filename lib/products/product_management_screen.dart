import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final String categoryId;
  final String categoryName;
  final String foodItemId;
  final String foodItemName;
  final double price;
  final String imageUrl;
  bool available;
  final double discount;
  final bool isBestseller;
  final int stock;

  Product({
    required this.id,
    required this.name,
    this.description = '',
    required this.categoryId,
    required this.categoryName,
    required this.foodItemId,
    required this.foodItemName,
    required this.price,
    required this.imageUrl,
    required this.available,
    required this.discount,
    required this.isBestseller,
    required this.stock,
  });
}

class ProductManagementScreen extends StatefulWidget {
  const ProductManagementScreen({super.key});

  @override
  State<ProductManagementScreen> createState() => _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  final List<Product> _products = [
    Product(
      id: 'P001',
      name: 'Cheeseburger',
      description: 'Delicious cheeseburger with fresh ingredients and premium beef patty',
      categoryId: 'CAT001',
      categoryName: 'Food',
      foodItemId: 'FI001',
      foodItemName: 'Burgers',
      price: 12.99,
      imageUrl: 'https://via.placeholder.com/150/FF6B6B/FFFFFF?text=Burger',
      available: true,
      discount: 10.0,
      isBestseller: true,
      stock: 50,
    ),
    Product(
      id: 'P002',
      name: 'Margherita Pizza',
      description: 'Classic Margherita pizza with fresh mozzarella, basil, and tomato sauce',
      categoryId: 'CAT001',
      categoryName: 'Food',
      foodItemId: 'FI002',
      foodItemName: 'Pizza',
      price: 18.50,
      imageUrl: 'https://via.placeholder.com/150/4ECDC4/FFFFFF?text=Pizza',
      available: true,
      discount: 0.0,
      isBestseller: false,
      stock: 30,
    ),
  ];

  final List<Map<String, String>> _categories = [
    {'id': 'CAT001', 'name': 'Food'},
    {'id': 'CAT002', 'name': 'Beverages'},
    {'id': 'CAT003', 'name': 'Desserts'},
  ];

  final List<Map<String, String>> _foodItems = [
    {'id': 'FI001', 'name': 'Burgers', 'categoryId': 'CAT001'},
    {'id': 'FI002', 'name': 'Pizza', 'categoryId': 'CAT001'},
    {'id': 'FI003', 'name': 'Soft Drinks', 'categoryId': 'CAT002'},
    {'id': 'FI004', 'name': 'Coffee', 'categoryId': 'CAT002'},
    {'id': 'FI005', 'name': 'Ice Cream', 'categoryId': 'CAT003'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddProductDialog,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Products',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  final product = _products[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: _getProductColor(product.categoryName),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          _getProductIcon(product.categoryName),
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${product.categoryName} > ${product.foodItemName}'),
                          if (product.description.isNotEmpty) ...[
                            Text(product.description, 
                                 style: const TextStyle(color: Colors.grey, fontSize: 12),
                                 maxLines: 2,
                                 overflow: TextOverflow.ellipsis),
                          ],
                          Text('₹${product.price.toStringAsFixed(2)} - Stock: ${product.stock}', 
                               style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w500)),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Switch(
                            value: product.available,
                            activeThumbColor: Colors.blue,
                            onChanged: (value) {
                              setState(() {
                                product.available = value;
                              });
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _showEditProductDialog(index),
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

  void _showAddProductDialog() {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final stockController = TextEditingController();
    final imageUrlController = TextEditingController(text: 'https://via.placeholder.com/150');
    String? selectedCategory;
    String? selectedFoodItem;
    bool available = true;
      
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add New Product'),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Product Name', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: imageUrlController,
                    decoration: const InputDecoration(
                      labelText: 'Image URL',
                      border: OutlineInputBorder(),
                      helperText: 'Enter a valid image URL (jpg, png, webp)',
                    ),
                    onChanged: (value) => setState(() {}),
                  ),
                  const SizedBox(height: 8),
                  if (imageUrlController.text.isNotEmpty && _isValidImageUrl(imageUrlController.text)) ...[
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
                          imageUrlController.text,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 40),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  DropdownButtonFormField<String>(
                    value: selectedCategory,
                    decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                    items: _categories.map((category) => DropdownMenuItem(
                      value: category['id'],
                      child: Text(category['name']!),
                    )).toList(),
                    onChanged: (value) => setState(() {
                      selectedCategory = value;
                      selectedFoodItem = null;
                    }),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedFoodItem,
                    decoration: const InputDecoration(labelText: 'Food Item', border: OutlineInputBorder()),
                    items: _foodItems
                        .where((item) => item['categoryId'] == selectedCategory)
                        .map((item) => DropdownMenuItem(
                          value: item['id'],
                          child: Text(item['name']!),
                        )).toList(),
                    onChanged: (value) => setState(() => selectedFoodItem = value),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: priceController,
                          decoration: const InputDecoration(labelText: 'Price (₹)', border: OutlineInputBorder()),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: stockController,
                          decoration: const InputDecoration(labelText: 'Stock', border: OutlineInputBorder()),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Available'),
                    value: available,
                    onChanged: (value) => setState(() => available = value),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty && 
                    selectedCategory != null && 
                    selectedFoodItem != null &&
                    _isValidImageUrl(imageUrlController.text)) {
                  this.setState(() {
                    _products.add(Product(
                      id: 'P${DateTime.now().millisecondsSinceEpoch}',
                      name: nameController.text,
                      categoryId: selectedCategory!,
                      categoryName: _categories.firstWhere((c) => c['id'] == selectedCategory)['name']!,
                      foodItemId: selectedFoodItem!,
                      foodItemName: _foodItems.firstWhere((i) => i['id'] == selectedFoodItem)['name']!,
                      price: double.tryParse(priceController.text) ?? 0.0,
                      imageUrl: imageUrlController.text,
                      available: available,
                      discount: 0.0,
                      isBestseller: false,
                      stock: int.tryParse(stockController.text) ?? 0,
                    ));
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Product added successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  bool _isValidImageUrl(String url) {
    if (url.isEmpty) return false;
    
    // Basic URL validation
    try {
      final uri = Uri.parse(url);
      if (!uri.hasScheme || !uri.hasAuthority) return false;
      
      // Check if it's a valid image URL (jpg, png, webp, gif)
      final path = uri.path.toLowerCase();
      return path.endsWith('.jpg') || 
             path.endsWith('.jpeg') || 
             path.endsWith('.png') || 
             path.endsWith('.webp') || 
             path.endsWith('.gif');
    } catch (e) {
      return false;
    }
  }

  Color _getProductColor(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'food':
        return Colors.red;
      case 'beverages':
        return Colors.blue;
      case 'desserts':
        return Colors.purple;
      case 'grocery':
        return Colors.green;
      case 'snacks':
        return Colors.orange;
      case 'beauty':
        return Colors.pink;
      case 'household':
        return Colors.yellow[700]!;
      case 'essentials':
        return Colors.deepPurple;
      default:
        return Colors.grey;
    }
  }

  IconData _getProductIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'food':
        return Icons.restaurant;
      case 'beverages':
        return Icons.local_bar;
      case 'desserts':
        return Icons.cake;
      case 'grocery':
        return Icons.local_grocery_store;
      case 'snacks':
        return Icons.fastfood;
      case 'beauty':
        return Icons.spa;
      case 'household':
        return Icons.home;
      case 'essentials':
        return Icons.priority_high;
      default:
        return Icons.category;
    }
  }

  void _showEditProductDialog(int index) {
    final product = _products[index];
    final nameController = TextEditingController(text: product.name);
    final priceController = TextEditingController(text: product.price.toString());
    final stockController = TextEditingController(text: product.stock.toString());
    String? selectedCategory = product.categoryId;
    String? selectedFoodItem = product.foodItemId;
    bool available = product.available;
    
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Edit Product'),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Product Name', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedCategory,
                    decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                    items: _categories.map((category) => DropdownMenuItem(
                      value: category['id'],
                      child: Text(category['name']!),
                    )).toList(),
                    onChanged: (value) => setState(() {
                      selectedCategory = value!;
                      selectedFoodItem = _foodItems
                          .where((item) => item['categoryId'] == value)
                          .first['id']!;
                    }),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedFoodItem,
                    decoration: const InputDecoration(labelText: 'Food Item', border: OutlineInputBorder()),
                    items: _foodItems
                        .where((item) => item['categoryId'] == selectedCategory)
                        .map((item) => DropdownMenuItem(
                          value: item['id'],
                          child: Text(item['name']!),
                        )).toList(),
                    onChanged: (value) => setState(() => selectedFoodItem = value!),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: priceController,
                          decoration: const InputDecoration(labelText: 'Price (₹)', border: OutlineInputBorder()),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: stockController,
                          decoration: const InputDecoration(labelText: 'Stock', border: OutlineInputBorder()),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Available'),
                    value: available,
                    onChanged: (value) => setState(() => available = value),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty && selectedCategory != null && selectedFoodItem != null) {
                  this.setState(() {
                    _products[index] = Product(
                      id: product.id,
                      name: nameController.text,
                      categoryId: selectedCategory!,
                      categoryName: _categories.firstWhere((c) => c['id'] == selectedCategory)['name']!,
                      foodItemId: selectedFoodItem!,
                      foodItemName: _foodItems.firstWhere((i) => i['id'] == selectedFoodItem)['name']!,
                      price: double.tryParse(priceController.text) ?? 0.0,
                      imageUrl: product.imageUrl,
                      available: available,
                      discount: product.discount,
                      isBestseller: product.isBestseller,
                      stock: int.tryParse(stockController.text) ?? 0,
                    );
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Product \'${product.name}\' updated successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              child: const Text('Update'),
            ),
          ],
        ),
      ),
    );
  }
}
