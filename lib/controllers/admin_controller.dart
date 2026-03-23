import 'package:flutter/foundation.dart';
import '../services/admin_api.dart';

class AdminController extends ChangeNotifier {
  final AdminApi _api = AdminApi.instance;

  // Banners
  List<BannerModel> _banners = [];
  bool _bannersLoading = false;
  List<BannerModel> get banners => _banners;
  bool get bannersLoading => _bannersLoading;

  // Payments
  List<PaymentAdminModel> _payments = [];
  bool _paymentsLoading = false;
  List<PaymentAdminModel> get payments => _payments;
  bool get paymentsLoading => _paymentsLoading;

  // Sellers
  List<SellerModel> _sellers = [];
  bool _sellersLoading = false;
  List<SellerModel> get sellers => _sellers;
  bool get sellersLoading => _sellersLoading;

  // Users
  List<UserModel> _users = [];
  bool _usersLoading = false;
  List<UserModel> get users => _users;
  bool get usersLoading => _usersLoading;

  // Commission settings
  List<CommissionSettingModel> _commissionSettings = [];
  bool _commissionSettingsLoading = false;
  List<CommissionSettingModel> get commissionSettings => _commissionSettings;
  bool get commissionSettingsLoading => _commissionSettingsLoading;

  AdminController() {
    // Optionally preload
  }

  // Banners
  Future<void> loadBanners() async {
    _bannersLoading = true;
    notifyListeners();
    _banners = await _api.getBanners();
    _bannersLoading = false;
    notifyListeners();
  }

  Future<void> createBanner(String title, String imageUrl) async {
    await _api.createBanner(title, imageUrl);
    await loadBanners();
  }

  Future<bool> updateBanner(String id, String title, String imageUrl) async {
    final ok = await _api.updateBanner(id, title, imageUrl);
    if (ok) await loadBanners();
    return ok;
  }

  Future<bool> deleteBanner(String id) async {
    final ok = await _api.deleteBanner(id);
    if (ok) await loadBanners();
    return ok;
  }

  Future<bool> reorderBanners(List<String> ids) async {
    final ok = await _api.reorderBanners(ids);
    if (ok) await loadBanners();
    return ok;
  }

  // Payments
  Future<void> loadPayments() async {
    _paymentsLoading = true;
    notifyListeners();
    _payments = await _api.getPayments();
    _paymentsLoading = false;
    notifyListeners();
  }

  Future<bool> refundPayment(String id) async {
    final ok = await _api.refundPayment(id);
    if (ok) await loadPayments();
    return ok;
  }

  Future<bool> partialRefund(String id, double amount) async {
    final ok = await _api.partialRefund(id, amount);
    if (ok) await loadPayments();
    return ok;
  }

  // Sellers
  Future<void> loadSellers() async {
    _sellersLoading = true;
    notifyListeners();
    _sellers = await _api.getSellers();
    _sellersLoading = false;
    notifyListeners();
  }

  Future<bool> approveSeller(String id) async {
    final ok = await _api.approveSeller(id);
    if (ok) await loadSellers();
    return ok;
  }

  Future<bool> rejectSeller(String id) async {
    final ok = await _api.rejectSeller(id);
    if (ok) await loadSellers();
    return ok;
  }

  Future<bool> deleteSeller(String id) async {
    final ok = await _api.deleteSeller(id);
    if (ok) await loadSellers();
    return ok;
  }

  // Users
  Future<void> loadUsers() async {
    _usersLoading = true;
    notifyListeners();
    _users = await _api.getUsers();
    _usersLoading = false;
    notifyListeners();
  }

  Future<bool> updateUser(String id, String name, String email) async {
    final ok = await _api.updateUser(id, name, email);
    if (ok) await loadUsers();
    return ok;
  }

  Future<bool> deleteUser(String id) async {
    final ok = await _api.deleteUser(id);
    if (ok) await loadUsers();
    return ok;
  }

  // Commission settings
  Future<void> loadCommissionSettings() async {
    _commissionSettingsLoading = true;
    notifyListeners();
    _commissionSettings = await _api.getCommissionSettings();
    _commissionSettingsLoading = false;
    notifyListeners();
  }

  Future<void> createCommissionSetting(String name, double percentage, String description) async {
    await _api.createCommissionSetting(name, percentage, description);
    await loadCommissionSettings();
  }

  Future<bool> updateCommissionSetting(String id, String name, double percentage, String description) async {
    final ok = await _api.updateCommissionSetting(id, name, percentage, description);
    if (ok) await loadCommissionSettings();
    return ok;
  }

  Future<bool> deleteCommissionSetting(String id) async {
    final ok = await _api.deleteCommissionSetting(id);
    if (ok) await loadCommissionSettings();
    return ok;
  }
}
