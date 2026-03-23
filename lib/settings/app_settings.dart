import 'package:flutter/material.dart';
import '../services/admin_api.dart';

class AppSettingsScreen extends StatefulWidget {
  const AppSettingsScreen({super.key});

  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen> {
  bool _notificationsEnabled = true;
  bool _locationTracking = true;
  bool _darkMode = false;
  String _currency = 'INR';

  // AdminApi runtime settings
  final TextEditingController _baseUrlController = TextEditingController();
  bool _useNetwork = true;
  bool _apiLoading = false;

  @override
  void initState() {
    super.initState();
    _loadApiSettings();
  }

  Future<void> _loadApiSettings() async {
    setState(() => _apiLoading = true);
    try {
      await AdminApi.instance.init();
      _baseUrlController.text = AdminApi.instance.baseUrl;
      _useNetwork = AdminApi.instance.useNetwork;
    } catch (e) {
      // ignore
    }
    setState(() => _apiLoading = false);
  }

  void _saveApiSettings() {
    setState(() => _apiLoading = true);
    try {
      AdminApi.instance.setBaseUrl(_baseUrlController.text.trim());
      AdminApi.instance.setUseNetwork(_useNetwork);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('API settings saved')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Save failed: $e')));
    }
    setState(() => _apiLoading = false);
  }

  Future<void> _testConnection() async {
    setState(() => _apiLoading = true);
    try {
      final profile = await AdminApi.instance.getProfile();
      if (!mounted) return;
      if (profile != null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Connection OK')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No profile returned (check token/CORS)')));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Connection failed: $e')));
    }
    setState(() => _apiLoading = false);
  }

  void _clearToken() {
    AdminApi.instance.setAuthToken(null);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Auth token cleared')));
  }

  @override
  void dispose() {
    _baseUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Settings'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Application Settings',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'General Settings',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text('Enable Notifications'),
                      value: _notificationsEnabled,
                      onChanged: (bool value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Location Tracking'),
                      value: _locationTracking,
                      onChanged: (bool value) {
                        setState(() {
                          _locationTracking = value;
                        });
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Dark Mode'),
                      value: _darkMode,
                      onChanged: (bool value) {
                        setState(() {
                          _darkMode = value;
                        });
                      },
                    ),
                    const Divider(),
                    ListTile(
                      title: const Text('Currency'),
                      trailing: DropdownButton<String>(
                        value: _currency,
                        items: const [
                          DropdownMenuItem(value: 'USD', child: Text('USD (\$)')),
                          DropdownMenuItem(value: 'INR', child: Text('INR (₹)')),
                        ],
                        onChanged: (String? newValue) {
                          setState(() {
                            _currency = newValue!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Developer / API Settings',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _baseUrlController,
                      decoration: const InputDecoration(labelText: 'API Base URL', border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text('Use Network'),
                        const Spacer(),
                        Switch(
                          value: _useNetwork,
                          onChanged: (v) => setState(() => _useNetwork = v),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: _apiLoading ? null : _saveApiSettings,
                          child: const Text('Save'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _apiLoading ? null : _testConnection,
                          child: _apiLoading ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Test Connection'),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: _clearToken,
                          child: const Text('Clear Token'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
