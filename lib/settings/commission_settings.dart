import 'package:flutter/material.dart';
import '../services/admin_api.dart';

class CommissionSettingsScreen extends StatefulWidget {
  const CommissionSettingsScreen({super.key});

  @override
  State<CommissionSettingsScreen> createState() => _CommissionSettingsScreenState();
}

class _CommissionSettingsScreenState extends State<CommissionSettingsScreen> {
  final AdminApi _api = AdminApi.instance;

  List<CommissionSettingModel> _commissionSettings = [];
  final TextEditingController _searchController = TextEditingController();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    if (!mounted) return;
    setState(() => _loading = true);
    final data = await _api.getCommissionSettings();
    if (!mounted) return;
    setState(() {
      _commissionSettings = data;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddSettingDialog() {
    final nameController = TextEditingController();
    final descController = TextEditingController();
    final percentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Commission Setting'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
            const SizedBox(height: 8),
            TextField(controller: percentController, decoration: const InputDecoration(labelText: 'Percentage'), keyboardType: TextInputType.number),
            const SizedBox(height: 8),
            TextField(controller: descController, decoration: const InputDecoration(labelText: 'Description')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final name = nameController.text.trim();
              final desc = descController.text.trim();
              final pct = double.tryParse(percentController.text) ?? 0.0;
              if (name.isEmpty) return;
              
              final ok = await _api.createCommissionSetting(name, pct, desc);
              if (!mounted) return;
              
              if (ok) {
                await _loadSettings();
                if (!mounted) return;
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Commission setting added'), backgroundColor: Colors.green));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to add setting'), backgroundColor: Colors.red));
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEditSettingDialog(int index) {
    final setting = _commissionSettings[index];
    final nameController = TextEditingController(text: setting.name);
    final descController = TextEditingController(text: setting.description);
    final percentController = TextEditingController(text: setting.percentage.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Commission Setting'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
            const SizedBox(height: 8),
            TextField(controller: percentController, decoration: const InputDecoration(labelText: 'Percentage'), keyboardType: TextInputType.number),
            const SizedBox(height: 8),
            TextField(controller: descController, decoration: const InputDecoration(labelText: 'Description')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final name = nameController.text.trim();
              final desc = descController.text.trim();
              final pct = double.tryParse(percentController.text) ?? setting.percentage;
              
              // Fixed: Using positional arguments as defined in AdminApi
              final ok = await _api.updateCommissionSetting(setting.id, name, pct, desc);
              
              if (!mounted) return;
              if (ok) {
                setState(() {
                  _commissionSettings[index] = CommissionSettingModel(
                    id: setting.id,
                    name: name,
                    percentage: pct,
                    description: desc,
                  );
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Commission setting updated'), backgroundColor: Colors.blue));
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _showCommissionHistory() async {
    if (!mounted) return;
    setState(() => _loading = true);
    final history = await _api.getCommissionHistory();
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => CommissionHistoryScreen(records: history)));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _commissionSettings.where((s) => s.name.toLowerCase().contains(_searchController.text.toLowerCase()) || s.description.toLowerCase().contains(_searchController.text.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Commission Settings'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Commission Settings',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search settings...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _showAddSettingDialog,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Add Setting'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _loading ? null : _showCommissionHistory,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: _loading ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('View History'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final setting = filtered[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ExpansionTile(
                            title: Text(setting.name),
                            subtitle: Text('${setting.percentage}% • ${setting.description}'),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('ID: ${setting.id}'),
                                    const SizedBox(height: 8),
                                    Text('Description: ${setting.description}'),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        const Spacer(),
                                        ElevatedButton(
                                          onPressed: () => _showEditSettingDialog(_commissionSettings.indexWhere((s) => s.id == setting.id)),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue,
                                            foregroundColor: Colors.white,
                                          ),
                                          child: const Text('Edit'),
                                        ),
                                        const SizedBox(width: 8),
                                        ElevatedButton(
                                          onPressed: () async {
                                            final ok = await _api.deleteCommissionSetting(setting.id);
                                            if (!mounted) return;
                                            if (ok) {
                                              setState(() => _commissionSettings.removeWhere((s) => s.id == setting.id));
                                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Commission setting deleted'), backgroundColor: Colors.red));
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.red,
                                            foregroundColor: Colors.white,
                                          ),
                                          child: const Text('Delete'),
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
}

class CommissionHistoryScreen extends StatelessWidget {
  final List<CommissionRecord> records;
  const CommissionHistoryScreen({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Commission History')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: records.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final r = records[index];
          return Card(
            child: ListTile(
              title: Text('${r.type.toUpperCase()} • ${r.relatedId}'),
              subtitle: Text('Percentage: ${r.percentage} • ${r.createdAt.toLocal()}'),
              trailing: Text('₹${r.amount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
    );
  }
}
