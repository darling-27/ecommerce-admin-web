import 'package:flutter/foundation.dart';
import '../models/rider_model.dart';

class RiderController extends ChangeNotifier {
  List<RiderModel> _riders = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<RiderModel> get riders => _riders;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Mock data initialization
  RiderController() {
    _initializeMockData();
  }

  void _initializeMockData() {
    _riders = [
      RiderModel(
        id: 'R001',
        name: 'John Smith',
        phone: '+1 (555) 123-4567',
        email: 'john@example.com',
        status: 'active',
        totalOrders: 128,
        rating: 4.8,
        joinedDate: '2023-01-15',
        vehicleType: 'Bike',
        licenseNumber: 'DL-123456',
        vehicleNumber: 'ABC-1234',
        isVerified: true,
        lastSeen: '2023-06-15 10:30:00',
        // New fields
        panCardNumber: 'ABCDE1234F',
        panCardImageUrl: 'https://example.com/pan/john_pan.jpg',
        drivingLicenseNumber: 'DL-UP-1234567890',
        drivingLicenseImageUrl: 'https://example.com/license/john_license.jpg',
        rcNumber: 'UP-14-AB-1234',
        rcImageUrl: 'https://example.com/rc/john_rc.jpg',
        numberPlate: 'UP-14 AB 1234',
        vehicleImageUrl: 'https://example.com/vehicle/john_vehicle.jpg',
        storeName: 'John\'s Delivery Store',
        storeAddress: '123 Main Street, City, State - 123456',
      ),
      RiderModel(
        id: 'R002',
        name: 'Emma Johnson',
        phone: '+1 (555) 234-5678',
        email: 'emma@example.com',
        status: 'inactive',
        totalOrders: 89,
        rating: 4.6,
        joinedDate: '2023-02-20',
        vehicleType: 'Car',
        licenseNumber: 'DL-234567',
        vehicleNumber: 'XYZ-5678',
        isVerified: false,
        lastSeen: '2023-06-14 15:45:00',
        // New fields
        panCardNumber: 'FGHIJ5678K',
        panCardImageUrl: 'https://example.com/pan/emma_pan.jpg',
        drivingLicenseNumber: 'DL-MH-0987654321',
        drivingLicenseImageUrl: 'https://example.com/license/emma_license.jpg',
        rcNumber: 'MH-02-CD-5678',
        rcImageUrl: 'https://example.com/rc/emma_rc.jpg',
        numberPlate: 'MH-02 CD 5678',
        vehicleImageUrl: 'https://example.com/vehicle/emma_vehicle.jpg',
        storeName: 'Emma\'s Express',
        storeAddress: '456 Oak Avenue, City, State - 789012',
      ),
      RiderModel(
        id: 'R003',
        name: 'Michael Brown',
        phone: '+1 (555) 345-6789',
        email: 'michael@example.com',
        status: 'active',
        totalOrders: 205,
        rating: 4.9,
        joinedDate: '2023-03-10',
        vehicleType: 'Bike',
        licenseNumber: 'DL-345678',
        vehicleNumber: 'DEF-9012',
        isVerified: true,
        lastSeen: '2023-06-15 09:15:00',
        // New fields
        panCardNumber: 'LMNOP9012Q',
        panCardImageUrl: 'https://example.com/pan/michael_pan.jpg',
        drivingLicenseNumber: 'DL-DL-1122334455',
        drivingLicenseImageUrl: 'https://example.com/license/michael_license.jpg',
        rcNumber: 'DL-01-EF-9012',
        rcImageUrl: 'https://example.com/rc/michael_rc.jpg',
        numberPlate: 'DL-01 EF 9012',
        vehicleImageUrl: 'https://example.com/vehicle/michael_vehicle.jpg',
        storeName: 'Mike\'s Fast Delivery',
        storeAddress: '789 Pine Road, City, State - 345678',
      ),
    ];
  }

  Future<void> fetchRiders() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, this would be an actual API call:
      // final response = await http.get(Uri.parse('your-api-endpoint/riders'));
      // if (response.statusCode == 200) {
      //   final List<dynamic> data = json.decode(response.body);
      //   _riders = data.map((json) => RiderModel.fromJson(json)).toList();
      // }

      // For now, we'll use the mock data
      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to load riders: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateRiderStatus(String riderId, String newStatus) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final riderIndex = _riders.indexWhere((rider) => rider.id == riderId);
      if (riderIndex != -1) {
        _riders[riderIndex] = _riders[riderIndex].copyWith(status: newStatus);
        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = 'Failed to update rider status: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteRider(String riderId) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      _riders.removeWhere((rider) => rider.id == riderId);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete rider: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addRider(RiderModel rider) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, this would be an actual API call:
      // final response = await http.post(
      //   Uri.parse('your-api-endpoint/riders'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: json.encode(rider.toJson()),
      // );

      // For demo purposes, just add to local list with a new ID
      final newRider = rider.copyWith(id: 'R${(_riders.length + 1).toString().padLeft(3, '0')}');
      _riders.add(newRider);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add rider: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  RiderModel? getRiderById(String id) {
    try {
          return _riders.firstWhere((rider) => rider.id == id);
        } catch (e) {
          return null;
        }
  }
}