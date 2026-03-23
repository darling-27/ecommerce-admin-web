import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/admin_api.dart';
import '../controllers/admin_controller.dart';

class BannersScreen extends StatefulWidget {
  const BannersScreen({super.key});

  @override
  State<BannersScreen> createState() => _BannersScreenState();
}

class _BannersScreenState extends State<BannersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<AdminController>().loadBanners();
    });
  }

  Future<void> _createBanner(BuildContext context) async {
    final titleController = TextEditingController();
    final urlController = TextEditingController();
    
    if (!mounted) return;
    
    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Create Banner'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
            const SizedBox(height: 8),
            TextField(controller: urlController, decoration: const InputDecoration(labelText: 'Image URL')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final title = titleController.text.trim();
              final url = urlController.text.trim();
              if (title.isEmpty) return;
              
              final adminController = dialogContext.read<AdminController>();
              await adminController.createBanner(title, url);
              if (dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  Future<void> _editBanner(BuildContext context, BannerModel b) async {
    final titleController = TextEditingController(text: b.title);
    final urlController = TextEditingController(text: b.imageUrl);
    
    if (!mounted) return;

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Banner'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
            const SizedBox(height: 8),
            TextField(controller: urlController, decoration: const InputDecoration(labelText: 'Image URL')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final title = titleController.text.trim();
              final url = urlController.text.trim();
              
              final adminController = dialogContext.read<AdminController>();
              // Fixed: Using positional arguments
              await adminController.updateBanner(b.id, title, url);
              if (dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteBanner(BuildContext context, BannerModel b) async {
    if (!mounted) return;
    
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Banner'),
        content: Text('Delete "${b.title}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Delete')),
        ],
      ),
    );
    
    if (result == true && mounted) {
      await context.read<AdminController>().deleteBanner(b.id);
    }
  }

  Future<void> _move(BuildContext context, int idx, int delta) async {
    final controller = context.read<AdminController>();
    final bannersIds = List<String>.from(controller.banners.map((b) => b.id));
    final newIdx = idx + delta;
    if (newIdx < 0 || newIdx >= bannersIds.length) return;
    final id = bannersIds.removeAt(idx);
    bannersIds.insert(newIdx, id);
    await controller.reorderBanners(bannersIds);
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AdminController>();
    final bannersList = controller.banners;
    final loading = controller.bannersLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Banners')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: ListView.separated(
                itemCount: bannersList.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final bannerItem = bannersList[index];
                  return Card(
                    child: ListTile(
                      leading: SizedBox(
                        width: 72, 
                        height: 48, 
                        child: Image.network(
                          bannerItem.imageUrl, 
                          fit: BoxFit.cover, 
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported)
                        )
                      ),
                      title: Text(bannerItem.title),
                      subtitle: Text('Order: ${bannerItem.order}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min, 
                        children: [
                          IconButton(onPressed: () => _move(context, index, -1), icon: const Icon(Icons.arrow_upward)),
                          IconButton(onPressed: () => _move(context, index, 1), icon: const Icon(Icons.arrow_downward)),
                          IconButton(onPressed: () => _editBanner(context, bannerItem), icon: const Icon(Icons.edit)),
                          IconButton(onPressed: () => _deleteBanner(context, bannerItem), icon: const Icon(Icons.delete, color: Colors.red)),
                        ]
                      ),
                    ),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(onPressed: () => _createBanner(context), child: const Icon(Icons.add)),
    );
  }
}
