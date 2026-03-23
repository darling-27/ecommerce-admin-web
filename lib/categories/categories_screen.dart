import 'package:flutter/material.dart';
import 'grocery_categories_screen.dart';

class Category {
  final String id;
  final String name;
  final String imageUrl; // This will be a URL from backend storage
  final bool isActive;
  final int productCount;
  final DateTime createdAt;

  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.isActive,
    required this.productCount,
    required this.createdAt,
  });
}

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final List<Category> _categories = [
    Category(
      id: 'CAT001',
      name: 'Food',
      imageUrl: 'https://via.placeholder.com/150/FF6B6B/FFFFFF?text=Food',
      isActive: true,
      productCount: 45,
      createdAt: DateTime(2023, 1, 15),
    ),
    Category(
      id: 'CAT002',
      name: 'Beverages',
      imageUrl: 'https://via.placeholder.com/150/4ECDC4/FFFFFF?text=Drinks',
      isActive: true,
      productCount: 28,
      createdAt: DateTime(2023, 2, 20),
    ),
    Category(
      id: 'CAT003',
      name: 'Desserts',
      imageUrl: 'https://via.placeholder.com/150/45B7D1/FFFFFF?text=Desserts',
      isActive: false,
      productCount: 18,
      createdAt: DateTime(2023, 3, 10),
    ),
    Category(
      id: 'GROC-001',
      name: 'Grocery',
      imageUrl: 'https://via.placeholder.com/150/58D68D/FFFFFF?text=Grocery',
      isActive: true,
      productCount: 150,
      createdAt: DateTime(2023, 1, 15),
    ),
    Category(
      id: 'SNDR-002',
      name: 'Snacks & Drinks',
      imageUrl: 'https://via.placeholder.com/150/4ECDC4/FFFFFF?text=Snacks',
      isActive: true,
      productCount: 85,
      createdAt: DateTime(2023, 2, 20),
    ),
    Category(
      id: 'BEAU-003',
      name: 'Beauty & Personal Care',
      imageUrl: 'https://via.placeholder.com/150/45B7D1/FFFFFF?text=Beauty',
      isActive: true,
      productCount: 65,
      createdAt: DateTime(2023, 3, 10),
    ),
    Category(
      id: 'HHLD-004',
      name: 'Household',
      imageUrl: 'https://via.placeholder.com/150/F7DC6F/FFFFFF?text=Home',
      isActive: true,
      productCount: 95,
      createdAt: DateTime(2023, 4, 5),
    ),
    Category(
      id: 'ESNT-005',
      name: 'Essentials',
      imageUrl: 'https://via.placeholder.com/150/BB8FCE/FFFFFF?text=Essential',
      isActive: true,
      productCount: 120,
      createdAt: DateTime(2023, 5, 12),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _showAddCategoryDialog,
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
              'Manage Categories',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search categories...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) => _filterCategories(value),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _categories.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.category_outlined,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'No categories found',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        final category = _categories[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: _getCategoryColor(category.name),
                              radius: 25,
                              child: Icon(
                                _getCategoryIcon(category.name),
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            title: Text(
                              category.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('${category.productCount} products'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Switch(
                                  value: category.isActive,
                                  onChanged: (value) => _toggleCategoryStatus(index, value),
                                  activeThumbColor: Colors.green,
                                ),
                                PopupMenuButton<String>(
                                  onSelected: (value) => _handleMenuAction(value, index),
                                  itemBuilder: (context) => [
                                    const PopupMenuItem(
                                      value: 'edit',
                                      child: ListTile(
                                        leading: Icon(Icons.edit, color: Colors.blue),
                                        title: Text('Edit Category'),
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: 'delete',
                                      child: ListTile(
                                        leading: Icon(Icons.delete, color: Colors.red),
                                        title: Text('Delete Category'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            onTap: () {
                              // Navigate to appropriate screen based on category
                              if (category.id.startsWith('GROC') || 
                                  category.id.startsWith('SNDR') || 
                                  category.id.startsWith('BEAU') || 
                                  category.id.startsWith('HHLD') || 
                                  category.id.startsWith('ESNT')) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const GroceryCategoriesScreen(),
                                  ),
                                );
                              } else {
                                // Navigate to existing food items screen
                                Navigator.pushNamed(
                                  context,
                                  '/food-items',
                                  arguments: {'categoryId': category.id, 'categoryName': category.name},
                                );
                              }
                            },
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

  void _filterCategories(String value) {
    // Implement search functionality
  }

  void _toggleCategoryStatus(int index, bool value) {
    setState(() {
      _categories[index] = _categories[index].copyWith(isActive: value);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${_categories[index].name} ${value ? 'activated' : 'deactivated'}',
        ),
        backgroundColor: value ? Colors.green : Colors.orange,
      ),
    );
  }

  Color _getCategoryColor(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'food':
        return Colors.red;
      case 'beverages':
      case 'drinks':
        return Colors.blue;
      case 'desserts':
        return Colors.purple;
      case 'grocery':
        return Colors.green;
      case 'snacks & drinks':
      case 'snacks':
        return Colors.orange;
      case 'beauty & personal care':
      case 'beauty':
        return Colors.pink;
      case 'household':
      case 'home':
        return Colors.yellow[700]!;
      case 'essentials':
        return Colors.deepPurple;
      default:
        return Colors.grey;
    }
  }

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'food':
        return Icons.restaurant;
      case 'beverages':
      case 'drinks':
        return Icons.local_bar;
      case 'desserts':
        return Icons.cake;
      case 'grocery':
        return Icons.local_grocery_store;
      case 'snacks & drinks':
      case 'snacks':
        return Icons.fastfood;
      case 'beauty & personal care':
      case 'beauty':
        return Icons.spa;
      case 'household':
      case 'home':
        return Icons.home;
      case 'essentials':
        return Icons.priority_high;
      default:
        return Icons.category;
    }
  }

  void _handleMenuAction(String value, int index) {
    switch (value) {
      case 'edit':
        _editCategory(index);
        break;
      case 'delete':
        _deleteCategory(index);
        break;
    }
  }

  void _editCategory(int index) {
    final category = _categories[index];
    _showCategoryForm(category, index);
  }

  void _deleteCategory(int index) {
    final category = _categories[index];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Category'),
        content: Text('Are you sure you want to delete "${category.name}"? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _categories.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Category deleted'),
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

  void _showAddCategoryDialog() {
    _showCategoryForm();
  }

  void _showCategoryForm([Category? category, int? index]) {
    final TextEditingController nameController = TextEditingController(text: category?.name);
    final TextEditingController imageUrlController = TextEditingController(text: category?.imageUrl);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(category != null ? 'Edit Category' : 'Add New Category'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Category Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: imageUrlController,
              decoration: const InputDecoration(
                labelText: 'Image URL',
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
              if (nameController.text.isNotEmpty) {
                final newCategory = Category(
                  id: category?.id ?? 'CAT-${DateTime.now().millisecondsSinceEpoch}',
                  name: nameController.text,
                  imageUrl: imageUrlController.text.isEmpty
                      ? 'https://via.placeholder.com/150'
                      : imageUrlController.text,
                  isActive: true,
                  productCount: category?.productCount ?? 0,
                  createdAt: category?.createdAt ?? DateTime.now(),
                );

                setState(() {
                  if (index != null && category != null) {
                    _categories[index] = newCategory;
                  } else {
                    _categories.add(newCategory);
                  }
                });

                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Category ${category != null ? 'updated' : 'added'}'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: Text(category != null ? 'Update' : 'Add'),
          ),
        ],
      ),
    );
  }
}

extension on Category {
  Category copyWith({
    String? id,
    String? name,
    String? imageUrl,
    bool? isActive,
    int? productCount,
    DateTime? createdAt,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      productCount: productCount ?? this.productCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}