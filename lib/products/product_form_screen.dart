import 'package:flutter/material.dart';
import 'product_model.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;
  const ProductFormScreen({Key? key, this.product}) : super(key: key);

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _stockCtrl;
  late final TextEditingController _discountCtrl;
  late final TextEditingController _imageCtrl;
  bool _available = true;
  bool _bestseller = false;
  String? _categoryId;
  String? _foodItemId;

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
  void initState() {
    super.initState();
    final p = widget.product;
    _nameCtrl = TextEditingController(text: p?.name ?? '');
    _priceCtrl = TextEditingController(text: p?.price.toString() ?? '0.0');
    _stockCtrl = TextEditingController(text: p?.stock.toString() ?? '0');
    _discountCtrl = TextEditingController(text: p?.discount.toString() ?? '0.0');
    _imageCtrl = TextEditingController(text: p?.imageUrl ?? '');
    _available = p?.available ?? true;
    _bestseller = p?.isBestseller ?? false;
    _categoryId = p?.categoryId;
    _foodItemId = p?.foodItemId;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _stockCtrl.dispose();
    _discountCtrl.dispose();
    _imageCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter product name')));
      return;
    }
    final price = double.tryParse(_priceCtrl.text) ?? 0.0;
    final stock = int.tryParse(_stockCtrl.text) ?? 0;
    final discount = double.tryParse(_discountCtrl.text) ?? 0.0;
    final imageUrl = _imageCtrl.text.isEmpty ? 'https://via.placeholder.com/150' : _imageCtrl.text;

    final catName = _categories.firstWhere((c) => c['id'] == _categoryId, orElse: () => {'name': 'Uncategorized'})['name']!;
    final foodName = _foodItems.firstWhere((f) => f['id'] == _foodItemId, orElse: () => {'name': 'Item'})['name']!;

    final existing = widget.product;
    final product = Product(
      id: existing?.id ?? 'P${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      categoryId: _categoryId ?? 'CAT001',
      categoryName: catName,
      foodItemId: _foodItemId ?? 'FI001',
      foodItemName: foodName,
      price: price,
      imageUrl: imageUrl,
      available: _available,
      discount: discount,
      isBestseller: _bestseller,
      stock: stock,
    );

    Navigator.pop(context, product);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.product != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Product' : 'Add Product')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _categoryId,
                decoration: const InputDecoration(labelText: 'Category'),
                items: _categories.map((c) => DropdownMenuItem(value: c['id'], child: Text(c['name']!))).toList(),
                onChanged: (v) => setState(() { _categoryId = v; _foodItemId = null; }),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _foodItemId,
                decoration: const InputDecoration(labelText: 'Food Item'),
                items: _foodItems.where((f) => f['categoryId'] == _categoryId).map((f) => DropdownMenuItem(value: f['id'], child: Text(f['name']!))).toList(),
                onChanged: (v) => setState(() => _foodItemId = v),
              ),
              const SizedBox(height: 8),
              TextField(controller: _priceCtrl, decoration: const InputDecoration(labelText: 'Price'), keyboardType: TextInputType.number),
              const SizedBox(height: 8),
              TextField(controller: _imageCtrl, decoration: const InputDecoration(labelText: 'Image URL')),
              const SizedBox(height: 8),
              TextField(controller: _stockCtrl, decoration: const InputDecoration(labelText: 'Stock'), keyboardType: TextInputType.number),
              const SizedBox(height: 8),
              TextField(controller: _discountCtrl, decoration: const InputDecoration(labelText: 'Discount (%)'), keyboardType: TextInputType.number),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Available'),
                  Switch(value: _available, onChanged: (v) => setState(() => _available = v)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Bestseller'),
                  Switch(value: _bestseller, onChanged: (v) => setState(() => _bestseller = v)),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _save, child: Text(isEdit ? 'Save' : 'Add')),
            ],
          ),
        ),
      ),
    );
  }
}
