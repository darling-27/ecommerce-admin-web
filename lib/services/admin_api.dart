import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

// --- Models ---

class BannerModel {
  final String id;
  String title;
  String imageUrl;
  int order;

  BannerModel({required this.id, required this.title, required this.imageUrl, required this.order});

  factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
        id: json['id']?.toString() ?? '',
        title: json['title'] ?? '',
        imageUrl: json['imageUrl'] ?? json['image_url'] ?? '',
        order: json['order'] is int ? json['order'] : int.tryParse(json['order']?.toString() ?? '0') ?? 0,
      );

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'imageUrl': imageUrl, 'order': order};
}


class PaymentAdminModel {
  final String id;
  final String orderId;
  double amount;
  String currency;
  String status;
  String method;

  PaymentAdminModel({required this.id, required this.orderId, required this.amount, required this.currency, required this.status, required this.method});

  factory PaymentAdminModel.fromJson(Map<String, dynamic> json) => PaymentAdminModel(
        id: json['id']?.toString() ?? '',
        orderId: json['orderId']?.toString() ?? json['order_id'] ?? '',
        amount: (json['amount'] is num) ? (json['amount'] as num).toDouble() : double.tryParse(json['amount']?.toString() ?? '0') ?? 0.0,
        currency: json['currency'] ?? 'INR',
        status: json['status'] ?? '',
        method: json['method'] ?? json['payment_method'] ?? '',
      );
}

class SellerModel {
  final String id;
  String name;
  String email;
  String status;

  SellerModel({required this.id, required this.name, required this.email, required this.status});

  factory SellerModel.fromJson(Map<String, dynamic> json) => SellerModel(
        id: json['id']?.toString() ?? '',
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        status: json['status'] ?? '',
      );
}

class UserModel {
  final String id;
  String name;
  String email;

  UserModel({required this.id, required this.name, required this.email});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id']?.toString() ?? '',
        name: json['name'] ?? '',
        email: json['email'] ?? '',
      );
}

class CommissionSettingModel {
  final String id;
  String name;
  double percentage;
  String description;

  CommissionSettingModel({required this.id, required this.name, required this.percentage, required this.description});

  factory CommissionSettingModel.fromJson(Map<String, dynamic> json) => CommissionSettingModel(
        id: json['id']?.toString() ?? '',
        name: json['name'] ?? '',
        percentage: (json['percentage'] is num) ? (json['percentage'] as num).toDouble() : double.tryParse(json['percentage']?.toString() ?? '0') ?? 0.0,
        description: json['description'] ?? '',
      );
}

class CommissionRecord {
  final String id;
  final String relatedId;
  final double amount;
  final double percentage;
  final String type;
  final DateTime createdAt;

  CommissionRecord({required this.id, required this.relatedId, required this.amount, required this.percentage, required this.type, required this.createdAt});

  factory CommissionRecord.fromJson(Map<String, dynamic> json) => CommissionRecord(
        id: json['id']?.toString() ?? '',
        relatedId: json['relatedId']?.toString() ?? '',
        amount: (json['amount'] is num) ? (json['amount'] as num).toDouble() : 0.0,
        percentage: (json['percentage'] is num) ? (json['percentage'] as num).toDouble() : 0.0,
        type: json['type'] ?? '',
        createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      );
}

// --- API Service ---

class AdminApi {
  AdminApi._private();
  static final AdminApi instance = AdminApi._private();

  String _baseUrl = 'http://10.82.159.214:3000/api';
  bool _useNetwork = true;
  String? _authToken;

  String get baseUrl => _baseUrl;
  bool get useNetwork => _useNetwork;
  bool get isLoggedIn => _authToken != null && _authToken!.isNotEmpty;

  Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _authToken = prefs.getString('adminToken');
      _useNetwork = prefs.getBool('admin_use_network') ?? true;
      final savedUrl = prefs.getString('admin_base_url');
      if (savedUrl != null) _baseUrl = savedUrl;
    } catch (e) {
      debugPrint('AdminApi init error: $e');
    }
  }

  void setBaseUrl(String url) {
    _baseUrl = url;
    SharedPreferences.getInstance().then((prefs) => prefs.setString('admin_base_url', url));
  }

  void setAuthToken(String? token) {
    _authToken = token;
    SharedPreferences.getInstance().then((prefs) {
      if (token != null) {
        prefs.setString('adminToken', token);
      } else {
        prefs.remove('adminToken');
      }
    });
  }

  void setUseNetwork(bool flag) {
    _useNetwork = flag;
    SharedPreferences.getInstance().then((prefs) => prefs.setBool('admin_use_network', flag));
  }

  // --- HTTP Helpers ---

  Future<Map<String, String>> _headers() async {
    final headers = {'Content-Type': 'application/json'};
    if (_authToken != null) headers['Authorization'] = 'Bearer $_authToken';
    return headers;
  }

  Future<http.Response?> _request(String method, String path, {dynamic body}) async {
    if (!_useNetwork) return null;
    final uri = Uri.parse(_baseUrl + path);
    final headers = await _headers();
    final encodedBody = body != null ? jsonEncode(body) : null;

    try {
      http.Response response;
      const timeout = Duration(seconds: 15);
      switch (method.toUpperCase()) {
        case 'POST': response = await http.post(uri, headers: headers, body: encodedBody).timeout(timeout); break;
        case 'PUT': response = await http.put(uri, headers: headers, body: encodedBody).timeout(timeout); break;
        case 'DELETE': response = await http.delete(uri, headers: headers).timeout(timeout); break;
        default: response = await http.get(uri, headers: headers).timeout(timeout);
      }
      return response;
    } catch (e) {
      debugPrint('API $method $path Error: $e');
      return null;
    }
  }

  // --- Endpoints with Mock Fallbacks ---

  // Auth
  Future<Map<String, dynamic>?> adminLogin(String email, String password) async {
    if (_useNetwork) {
      final res = await _request('POST', '/admin/login', body: {'email': email, 'password': password});
      if (res != null && res.statusCode == 200) return jsonDecode(res.body);
    }
    // Fallback Login
    if (email == 'admin@example.com' && password == 'password') {
      return {'token': 'mock_token', 'data': {'token': 'mock_token', 'user': {'name': 'Admin'}}};
    }
    return null;
  }

  // Banners
  Future<List<BannerModel>> getBanners() async {
    if (_useNetwork) {
      final res = await _request('GET', '/admin/banners');
      if (res != null && res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map((e) => BannerModel.fromJson(e)).toList();
      }
    }
    // Mock Banners
    return [
      BannerModel(id: '1', title: 'Welcome Promo', imageUrl: 'https://via.placeholder.com/400x200', order: 1),
      BannerModel(id: '2', title: 'Flash Sale', imageUrl: 'https://via.placeholder.com/400x200', order: 2),
    ];
  }

  // Payments
  Future<List<PaymentAdminModel>> getPayments() async {
    if (_useNetwork) {
      final res = await _request('GET', '/admin/payments');
      if (res != null && res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map((e) => PaymentAdminModel.fromJson(e)).toList();
      }
    }
    // Mock Payments
    return [
      PaymentAdminModel(id: 'P1', orderId: 'ORD-101', amount: 500.0, currency: 'INR', status: 'completed', method: 'UPI'),
      PaymentAdminModel(id: 'P2', orderId: 'ORD-102', amount: 1200.0, currency: 'INR', status: 'pending', method: 'Card'),
    ];
  }

  // Sellers
  Future<List<SellerModel>> getSellers() async {
    if (_useNetwork) {
      final res = await _request('GET', '/admin/sellers');
      if (res != null && res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map((e) => SellerModel.fromJson(e)).toList();
      }
    }
    // Mock Sellers
    return [
      SellerModel(id: 'S1', name: 'Burger King', email: 'bk@example.com', status: 'approved'),
      SellerModel(id: 'S2', name: 'Pizza Hut', email: 'ph@example.com', status: 'pending'),
    ];
  }

  // Users
  Future<List<UserModel>> getUsers() async {
    if (_useNetwork) {
      final res = await _request('GET', '/admin/users');
      if (res != null && res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map((e) => UserModel.fromJson(e)).toList();
      }
    }
    // Mock Users
    return [
      UserModel(id: 'U1', name: 'John Doe', email: 'john@example.com'),
      UserModel(id: 'U2', name: 'Jane Smith', email: 'jane@example.com'),
    ];
  }

  Future<bool> createBanner(String title, String imageUrl) async {
    final res = await _request('POST', '/admin/banners', body: {'title': title, 'imageUrl': imageUrl});
    return res != null && (res.statusCode == 201 || res.statusCode == 200);
  }

  Future<bool> updateOrderStatus(String id, String status) async {
    final res = await _request('PUT', '/admin/orders/$id/status', body: {'status': status});
    return res != null && res.statusCode == 200;
  }

  Future<Map<String, dynamic>?> getDashboardAnalytics() async {
    final res = await _request('GET', '/admin/analytics/dashboard');
    if (res != null && res.statusCode == 200) return jsonDecode(res.body);
    return {'totalOrders': 150, 'totalRevenue': 25000, 'activeRiders': 12};
  }

  Future<Map<String, dynamic>?> getProfile() async {
    final res = await _request('GET', '/admin/profile');
    if (res != null && res.statusCode == 200) return jsonDecode(res.body);
    return {'name': 'Super Admin', 'email': 'admin@example.com'};
  }

  // Corrected methods with positional parameters or proper naming
  Future<bool> updateBanner(String id, String title, String imageUrl) async {
    final res = await _request('PUT', '/admin/banners/$id', body: {'title': title, 'imageUrl': imageUrl});
    return res != null && res.statusCode == 200;
  }

  Future<bool> deleteBanner(String id) async {
    final res = await _request('DELETE', '/admin/banners/$id');
    return res != null && (res.statusCode == 200 || res.statusCode == 204);
  }

  Future<bool> reorderBanners(List<String> ids) async {
    final res = await _request('POST', '/admin/banners/reorder', body: {'ids': ids});
    return res != null && res.statusCode == 200;
  }

  Future<bool> approveSeller(String id) async {
    final res = await _request('PUT', '/admin/sellers/$id/approve');
    return res != null && res.statusCode == 200;
  }

  Future<bool> rejectSeller(String id) async {
    final res = await _request('PUT', '/admin/sellers/$id/reject');
    return res != null && res.statusCode == 200;
  }

  Future<bool> deleteSeller(String id) async {
    final res = await _request('DELETE', '/admin/sellers/$id');
    return res != null && (res.statusCode == 200 || res.statusCode == 204);
  }

  Future<bool> updateUser(String id, String name, String email) async {
    final res = await _request('PUT', '/admin/users/$id', body: {'name': name, 'email': email});
    return res != null && res.statusCode == 200;
  }

  Future<bool> deleteUser(String id) async {
    final res = await _request('DELETE', '/admin/users/$id');
    return res != null && (res.statusCode == 200 || res.statusCode == 204);
  }

  Future<List<CommissionSettingModel>> getCommissionSettings() async {
    if (_useNetwork) {
      final res = await _request('GET', '/admin/commissions/settings');
      if (res != null && res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map((e) => CommissionSettingModel.fromJson(e)).toList();
      }
    }
    return [];
  }

  Future<bool> createCommissionSetting(String name, double percentage, String description) async {
    final res = await _request('POST', '/admin/commissions/settings', body: {'name': name, 'percentage': percentage, 'description': description});
    return res != null && (res.statusCode == 201 || res.statusCode == 200);
  }

  Future<bool> updateCommissionSetting(String id, String name, double percentage, String description) async {
    final res = await _request('PUT', '/admin/commissions/settings/$id', body: {'name': name, 'percentage': percentage, 'description': description});
    return res != null && res.statusCode == 200;
  }

  Future<bool> deleteCommissionSetting(String id) async {
    final res = await _request('DELETE', '/admin/commissions/settings/$id');
    return res != null && (res.statusCode == 200 || res.statusCode == 204);
  }

  Future<List<CommissionRecord>> getCommissionHistory() async {
    if (_useNetwork) {
      final res = await _request('GET', '/admin/commissions/history');
      if (res != null && res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map((e) => CommissionRecord.fromJson(e)).toList();
      }
    }
    return [];
  }

  Future<bool> refundPayment(String id) async {
    final res = await _request('POST', '/admin/payments/$id/refund');
    return res != null && res.statusCode == 200;
  }

  Future<bool> partialRefund(String id, double amount) async {
    final res = await _request('POST', '/admin/payments/$id/partial-refund', body: {'amount': amount});
    return res != null && res.statusCode == 200;
  }

  Future<List<Map<String, dynamic>>> getRiders() async {
    final res = await _request('GET', '/admin/riders');
    if (res != null && res.statusCode == 200) return List<Map<String, dynamic>>.from(jsonDecode(res.body));
    return [];
  }

  Future<bool> approveRider(String id) async {
    final res = await _request('PUT', '/admin/riders/$id/approve');
    return res != null && res.statusCode == 200;
  }

  Future<List<Map<String, dynamic>>> getOrders() async {
    final res = await _request('GET', '/admin/orders');
    if (res != null && res.statusCode == 200) return List<Map<String, dynamic>>.from(jsonDecode(res.body));
    return [];
  }
}
