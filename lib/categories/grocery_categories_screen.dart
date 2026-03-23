import 'package:flutter/material.dart';

class GroceryCategory {
  final String id;
  final String name;
  final String imageUrl;
  final bool isActive;
  final int productCount;
  final DateTime createdAt;

  GroceryCategory({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.isActive,
    required this.productCount,
    required this.createdAt,
  });
}

class GrocerySubCategory {
  final String id;
  final String name;
  final String parentId;
  final String categoryName;
  final String description;
  final String imageUrl;
  final bool isActive;
  final int productCount;
  final DateTime createdAt;

  GrocerySubCategory({
    required this.id,
    required this.name,
    required this.parentId,
    required this.categoryName,
    required this.description,
    required this.imageUrl,
    required this.isActive,
    required this.productCount,
    required this.createdAt,
  });
}

class GroceryCategoriesScreen extends StatefulWidget {
  const GroceryCategoriesScreen({super.key});

  @override
  State<GroceryCategoriesScreen> createState() => _GroceryCategoriesScreenState();
}

class _GroceryCategoriesScreenState extends State<GroceryCategoriesScreen> {
  final List<GroceryCategory> _categories = [
    GroceryCategory(
      id: 'GROC-001',
      name: 'Grocery',
      imageUrl: 'https://via.placeholder.com/150/FF6B6B/FFFFFF?text=Grocery',
      isActive: true,
      productCount: 150,
      createdAt: DateTime(2023, 1, 15),
    ),
    GroceryCategory(
      id: 'SNDR-002',
      name: 'Snacks & Drinks',
      imageUrl: 'https://via.placeholder.com/150/4ECDC4/FFFFFF?text=Snacks',
      isActive: true,
      productCount: 85,
      createdAt: DateTime(2023, 2, 20),
    ),
    GroceryCategory(
      id: 'BEAU-003',
      name: 'Beauty & Personal Care',
      imageUrl: 'https://via.placeholder.com/150/45B7D1/FFFFFF?text=Beauty',
      isActive: true,
      productCount: 65,
      createdAt: DateTime(2023, 3, 10),
    ),
    GroceryCategory(
      id: 'HHLD-004',
      name: 'Household',
      imageUrl: 'https://via.placeholder.com/150/F7DC6F/FFFFFF?text=Home',
      isActive: true,
      productCount: 95,
      createdAt: DateTime(2023, 4, 5),
    ),
    GroceryCategory(
      id: 'ESNT-005',
      name: 'Essentials',
      imageUrl: 'https://via.placeholder.com/150/BB8FCE/FFFFFF?text=Essential',
      isActive: true,
      productCount: 120,
      createdAt: DateTime(2023, 5, 12),
    ),
  ];

  final List<GrocerySubCategory> _subCategories = [
    // Grocery Sub Categories
    GrocerySubCategory(
      id: 'SUB-001',
      name: 'Vegetables',
      parentId: 'GROC-001',
      categoryName: 'Grocery',
      description: 'Fresh vegetables and produce',
      imageUrl: 'https://via.placeholder.com/150/58D68D/FFFFFF?text=Veggies',
      isActive: true,
      productCount: 45,
      createdAt: DateTime(2023, 1, 20),
    ),
    GrocerySubCategory(
      id: 'SUB-002',
      name: 'Fruits',
      parentId: 'GROC-001',
      categoryName: 'Grocery',
      description: 'Fresh seasonal fruits',
      imageUrl: 'https://via.placeholder.com/150/F1C40F/FFFFFF?text=Fruits',
      isActive: true,
      productCount: 38,
      createdAt: DateTime(2023, 1, 25),
    ),
    GrocerySubCategory(
      id: 'SUB-003',
      name: 'Meat & Seafood',
      parentId: 'GROC-001',
      categoryName: 'Grocery',
      description: 'Fresh meat and seafood products',
      imageUrl: 'https://via.placeholder.com/150/E74C3C/FFFFFF?text=Meat',
      isActive: true,
      productCount: 22,
      createdAt: DateTime(2023, 2, 5),
    ),
    GrocerySubCategory(
      id: 'SUB-004',
      name: 'Dairy Products',
      parentId: 'GROC-001',
      categoryName: 'Grocery',
      description: 'Milk, cheese, yogurt and dairy items',
      imageUrl: 'https://via.placeholder.com/150/85C1E9/FFFFFF?text=Dairy',
      isActive: true,
      productCount: 30,
      createdAt: DateTime(2023, 2, 10),
    ),
    // Snacks & Drinks Sub Categories
    GrocerySubCategory(
      id: 'SUB-005',
      name: 'Chips & Snacks',
      parentId: 'SNDR-002',
      categoryName: 'Snacks & Drinks',
      description: 'Potato chips, crackers and savory snacks',
      imageUrl: 'https://via.placeholder.com/150/AF7AC5/FFFFFF?text=Snacks',
      isActive: true,
      productCount: 25,
      createdAt: DateTime(2023, 2, 25),
    ),
    GrocerySubCategory(
      id: 'SUB-006',
      name: 'Soft Drinks',
      parentId: 'SNDR-002',
      categoryName: 'Snacks & Drinks',
      description: 'Carbonated beverages and sodas',
      imageUrl: 'https://via.placeholder.com/150/5DADE2/FFFFFF?text=Drinks',
      isActive: true,
      productCount: 35,
      createdAt: DateTime(2023, 3, 1),
    ),
    GrocerySubCategory(
      id: 'SUB-007',
      name: 'Juices',
      parentId: 'SNDR-002',
      categoryName: 'Snacks & Drinks',
      description: 'Fresh and packaged fruit juices',
      imageUrl: 'https://via.placeholder.com/150/58D68D/FFFFFF?text=Juice',
      isActive: true,
      productCount: 28,
      createdAt: DateTime(2023, 3, 5),
    ),
    // Beauty & Personal Care Sub Categories
    GrocerySubCategory(
      id: 'SUB-008',
      name: 'Skincare',
      parentId: 'BEAU-003',
      categoryName: 'Beauty & Personal Care',
      description: 'Moisturizers, cleansers, serums',
      imageUrl: 'https://via.placeholder.com/150/FADBD8/FFFFFF?text=Skin',
      isActive: true,
      productCount: 42,
      createdAt: DateTime(2023, 3, 15),
    ),
    GrocerySubCategory(
      id: 'SUB-009',
      name: 'Haircare',
      parentId: 'BEAU-003',
      categoryName: 'Beauty & Personal Care',
      description: 'Shampoo, conditioner, styling products',
      imageUrl: 'https://via.placeholder.com/150/F5B7B1/FFFFFF?text=Hair',
      isActive: true,
      productCount: 36,
      createdAt: DateTime(2023, 3, 20),
    ),
    GrocerySubCategory(
      id: 'SUB-010',
      name: 'Makeup',
      parentId: 'BEAU-003',
      categoryName: 'Beauty & Personal Care',
      description: 'Cosmetics and makeup products',
      imageUrl: 'https://via.placeholder.com/150/D7BDE2/FFFFFF?text=Makeup',
      isActive: true,
      productCount: 29,
      createdAt: DateTime(2023, 3, 25),
    ),
    // Household Sub Categories
    GrocerySubCategory(
      id: 'SUB-011',
      name: 'Cleaning Supplies',
      parentId: 'HHLD-004',
      categoryName: 'Household',
      description: 'Detergents, soaps, cleaning agents',
      imageUrl: 'https://via.placeholder.com/150/AED6F1/FFFFFF?text=Clean',
      isActive: true,
      productCount: 33,
      createdAt: DateTime(2023, 4, 10),
    ),
    GrocerySubCategory(
      id: 'SUB-012',
      name: 'Laundry',
      parentId: 'HHLD-004',
      categoryName: 'Household',
      description: 'Detergents, fabric softeners',
      imageUrl: 'https://via.placeholder.com/150/85C1E9/FFFFFF?text=Laundry',
      isActive: true,
      productCount: 27,
      createdAt: DateTime(2023, 4, 15),
    ),
    // Essentials Sub Categories
    GrocerySubCategory(
      id: 'SUB-013',
      name: 'Stationery',
      parentId: 'ESNT-005',
      categoryName: 'Essentials',
      description: 'Pens, papers, office supplies',
      imageUrl: 'https://via.placeholder.com/150/F8C471/FFFFFF?text=Office',
      isActive: true,
      productCount: 20,
      createdAt: DateTime(2023, 5, 15),
    ),
    GrocerySubCategory(
      id: 'SUB-014',
      name: 'Medical Supplies',
      parentId: 'ESNT-005',
      categoryName: 'Essentials',
      description: 'First aid, medicines, health items',
      imageUrl: 'https://via.placeholder.com/150/F1948A/FFFFFF?text=Health',
      isActive: true,
      productCount: 18,
      createdAt: DateTime(2023, 5, 20),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grocery Categories'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              // Add new category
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
              'Manage Grocery Categories',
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
                          child: ExpansionTile(
                            title: Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: _getCategoryColor(category.name),
                                  radius: 20,
                                  child: Icon(
                                    _getCategoryIcon(category.name),
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    category.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            subtitle: Text('${category.productCount} products'),
                            trailing: Switch(
                              value: category.isActive,
                              onChanged: (value) => _toggleCategoryStatus(index, value),
                              activeThumbColor: Colors.green,
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Sub Categories',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: _subCategories
                                          .where((subCat) => subCat.parentId == category.id)
                                          .map((subCat) => _buildSubCategoryChip(subCat))
                                          .toList(),
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton.icon(
                                            onPressed: () => _viewSubCategories(context, category),
                                            icon: const Icon(Icons.view_list),
                                            label: const Text('View All'),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.blue,
                                              foregroundColor: Colors.white,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        PopupMenuButton<String>(
                                          onSelected: (value) => _handleCategoryMenuAction(value, index),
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

  Widget _buildSubCategoryChip(GrocerySubCategory subCategory) {
    return FilterChip(
      label: Text(subCategory.name),
      avatar: CircleAvatar(
        backgroundColor: _getSubCategoryColor(subCategory.name),
        radius: 12,
        child: Icon(
          _getSubCategoryIcon(subCategory.name),
          color: Colors.white,
          size: 12,
        ),
      ),
      selected: false,
      onSelected: (selected) {},
      backgroundColor: Colors.grey.shade200,
      selectedColor: Colors.blue.shade100,
      labelStyle: const TextStyle(color: Colors.black),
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

  void _handleCategoryMenuAction(String value, int index) {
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

  void _viewSubCategories(BuildContext context, GroceryCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SubCategoriesScreen(
          category: category,
          subCategories: _subCategories.where((subCat) => subCat.parentId == category.id).toList(),
        ),
      ),
    );
  }

  void _showCategoryForm([GroceryCategory? category, int? index]) {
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
                final newCategory = GroceryCategory(
                  id: category?.id ?? 'GROC-${DateTime.now().millisecondsSinceEpoch}',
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

  Color _getCategoryColor(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'grocery':
        return Colors.green;
      case 'snacks & drinks':
      case 'snacks':
        return Colors.orange;
      case 'beauty & personal care':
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

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'grocery':
        return Icons.local_grocery_store;
      case 'snacks & drinks':
      case 'snacks':
        return Icons.fastfood;
      case 'beauty & personal care':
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

  Color _getSubCategoryColor(String subCategoryName) {
    switch (subCategoryName.toLowerCase()) {
      case 'vegetables':
        return Colors.green;
      case 'fruits':
        return Colors.yellow;
      case 'meat & seafood':
      case 'meat':
        return Colors.red;
      case 'dairy products':
      case 'dairy':
        return Colors.blue;
      case 'chips & snacks':
        return Colors.orange;
      case 'soft drinks':
      case 'drinks':
        return Colors.blue;
      case 'juices':
        return Colors.green;
      case 'skincare':
        return Colors.pink;
      case 'haircare':
        return Colors.brown;
      case 'makeup':
        return Colors.purple;
      case 'cleaning supplies':
      case 'clean':
        return Colors.blue;
      case 'laundry':
        return Colors.blue;
      case 'stationery':
        return Colors.grey;
      case 'medical supplies':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getSubCategoryIcon(String subCategoryName) {
    switch (subCategoryName.toLowerCase()) {
      case 'vegetables':
        return Icons.eco;
      case 'fruits':
        return Icons.apple;
      case 'meat & seafood':
      case 'meat':
        return Icons.restaurant;
      case 'dairy products':
      case 'dairy':
        return Icons.icecream;
      case 'chips & snacks':
        return Icons.lunch_dining;
      case 'soft drinks':
      case 'drinks':
        return Icons.local_bar;
      case 'juices':
        return Icons.local_bar;
      case 'skincare':
        return Icons.face;
      case 'haircare':
        return Icons.boy;
      case 'makeup':
        return Icons.auto_awesome;
      case 'cleaning supplies':
      case 'clean':
        return Icons.clean_hands;
      case 'laundry':
        return Icons.local_laundry_service;
      case 'stationery':
        return Icons.create;
      case 'medical supplies':
        return Icons.local_hospital;
      default:
        return Icons.category;
    }
  }
}

extension on GroceryCategory {
  GroceryCategory copyWith({
    String? id,
    String? name,
    String? imageUrl,
    bool? isActive,
    int? productCount,
    DateTime? createdAt,
  }) {
    return GroceryCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      productCount: productCount ?? this.productCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SubCategoriesScreen extends StatelessWidget {
  final GroceryCategory category;
  final List<GrocerySubCategory> subCategories;

  const SubCategoriesScreen({
    super.key,
    required this.category,
    required this.subCategories,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${category.name} - Sub Categories'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manage Sub Categories in ${category.name}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search sub categories...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: subCategories.isEmpty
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
                            'No sub categories found',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: subCategories.length,
                      itemBuilder: (context, index) {
                        final subCategory = subCategories[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: _getSubCategoryColor(subCategory.name),
                              radius: 25,
                              child: Icon(
                                _getSubCategoryIcon(subCategory.name),
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            title: Text(
                              subCategory.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('${subCategory.productCount} products'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Switch(
                                  value: subCategory.isActive,
                                  onChanged: (value) {
                                    // Update sub category status
                                  },
                                  activeThumbColor: Colors.green,
                                ),
                                PopupMenuButton<String>(
                                  onSelected: (value) => _handleMenuAction(value, subCategory),
                                  itemBuilder: (context) => [
                                    const PopupMenuItem(
                                      value: 'edit',
                                      child: ListTile(
                                        leading: Icon(Icons.edit, color: Colors.blue),
                                        title: Text('Edit Sub Category'),
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: 'delete',
                                      child: ListTile(
                                        leading: Icon(Icons.delete, color: Colors.red),
                                        title: Text('Delete Sub Category'),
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

  void _handleMenuAction(String value, GrocerySubCategory subCategory) {
    // Handle menu actions for sub category
  }

  Color _getSubCategoryColor(String subCategoryName) {
    switch (subCategoryName.toLowerCase()) {
      case 'vegetables':
        return Colors.green;
      case 'fruits':
        return Colors.yellow;
      case 'meat & seafood':
      case 'meat':
        return Colors.red;
      case 'dairy products':
      case 'dairy':
        return Colors.blue;
      case 'chips & snacks':
        return Colors.orange;
      case 'soft drinks':
      case 'drinks':
        return Colors.blue;
      case 'juices':
        return Colors.green;
      case 'skincare':
        return Colors.pink;
      case 'haircare':
        return Colors.brown;
      case 'makeup':
        return Colors.purple;
      case 'cleaning supplies':
      case 'clean':
        return Colors.blue;
      case 'laundry':
        return Colors.blue;
      case 'stationery':
        return Colors.grey;
      case 'medical supplies':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getSubCategoryIcon(String subCategoryName) {
    switch (subCategoryName.toLowerCase()) {
      case 'vegetables':
        return Icons.eco;
      case 'fruits':
        return Icons.apple;
      case 'meat & seafood':
      case 'meat':
        return Icons.restaurant;
      case 'dairy products':
      case 'dairy':
        return Icons.icecream;
      case 'chips & snacks':
        return Icons.lunch_dining;
      case 'soft drinks':
      case 'drinks':
        return Icons.local_bar;
      case 'juices':
        return Icons.local_bar;
      case 'skincare':
        return Icons.face;
      case 'haircare':
        return Icons.boy;
      case 'makeup':
        return Icons.auto_awesome;
      case 'cleaning supplies':
      case 'clean':
        return Icons.clean_hands;
      case 'laundry':
        return Icons.local_laundry_service;
      case 'stationery':
        return Icons.create;
      case 'medical supplies':
        return Icons.local_hospital;
      default:
        return Icons.category;
    }
  }
}