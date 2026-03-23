import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/admin_controller.dart';

class SellersScreen extends StatefulWidget {
  const SellersScreen({super.key});

  @override
  State<SellersScreen> createState() => _SellersScreenState();
}

class _SellersScreenState extends State<SellersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<AdminController>().loadSellers());
  }

  Future<void> _approve(BuildContext context, String id) async {
    await context.read<AdminController>().approveSeller(id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Seller approved')));
  }

  Future<void> _reject(BuildContext context, String id) async {
    await context.read<AdminController>().rejectSeller(id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Seller rejected')));
  }

  Future<void> _delete(BuildContext context, String id, String name) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Seller'),
        content: Text('Delete seller $name?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok ?? false) {
      await context.read<AdminController>().deleteSeller(id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Seller deleted')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AdminController>();
    final sellers = controller.sellers;
    final loading = controller.sellersLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Sellers')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: sellers.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final s = sellers[index];
                return Card(
                  child: ListTile(
                    title: Text(s.name),
                    subtitle: Text('${s.email} • ${s.status}'),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      if (s.status != 'approved') IconButton(onPressed: () => _approve(context, s.id), icon: const Icon(Icons.check, color: Colors.green)),
                      if (s.status != 'rejected') IconButton(onPressed: () => _reject(context, s.id), icon: const Icon(Icons.close, color: Colors.orange)),
                      IconButton(onPressed: () => _delete(context, s.id, s.name), icon: const Icon(Icons.delete, color: Colors.red)),
                    ]),
                  ),
                );
              },
            ),
    );
  }
}
