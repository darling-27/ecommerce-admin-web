import 'package:flutter/foundation.dart';
import '../models/order_model.dart';

class OrderController extends ChangeNotifier {
  List<OrderModel> _orders = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Mock data initialization
  OrderController() {
    _initializeMockData();
  }

  void _initializeMockData() {
    _orders = [
      OrderModel(
        id: '#ORD-001',
        customerId: 'C001',
        customerName: 'John Doe',
        customerPhone: '+1 (555) 123-4567',
        customerAddress: '123 Main St, New York, NY',
        status: 'delivered',
        amount: 45.99,
        orderDate: '2023-06-15 10:30:00',
        deliveryDate: '2023-06-15 12:00:00',
        riderId: 'R001',
        riderName: 'John Smith',
        paymentMethod: 'card',
        paymentStatus: 'completed',
        items: [
          OrderItem(
            id: 'ITEM-001',
            name: 'Pizza Margherita',
            description: 'Fresh tomatoes, mozzarella, basil',
            price: 15.99,
            quantity: 2,
            total: 31.98,
          ),
          OrderItem(
            id: 'ITEM-002',
            name: 'Coca Cola',
            description: 'Cold drink',
            price: 7.00,
            quantity: 2,
            total: 14.00,
          ),
        ],
        discount: 0.0,
        tax: 3.84,
        deliveryFee: 2.50,
        notes: 'Please ring the bell twice',
        // New fields
        sellerId: 'S001',
        sellerName: 'Mario\'s Pizzeria',
        sellerEmail: 'info@mariospizzeria.com',
        sellerPhone: '+1 (555) 987-6543',
        sellerStoreName: 'Mario\'s Pizzeria',
        sellerStoreAddress: '456 Pizza Street, New York, NY',
        prepStatus: 'delivered',
        issueDetails: '',
        supportTicketId: '',
      ),
      OrderModel(
        id: '#ORD-002',
        customerId: 'C002',
        customerName: 'Jane Smith',
        customerPhone: '+1 (555) 234-5678',
        customerAddress: '456 Oak Ave, Los Angeles, CA',
        status: 'in_transit',
        amount: 32.50,
        orderDate: '2023-06-15 11:15:00',
        deliveryDate: '2023-06-15 12:45:00',
        riderId: 'R002',
        riderName: 'Emma Johnson',
        paymentMethod: 'cash',
        paymentStatus: 'pending',
        items: [
          OrderItem(
            id: 'ITEM-003',
            name: 'Burger Combo',
            description: 'Burger, fries, and drink',
            price: 16.99,
            quantity: 1,
            total: 16.99,
          ),
          OrderItem(
            id: 'ITEM-004',
            name: 'Onion Rings',
            description: 'Crispy onion rings',
            price: 5.50,
            quantity: 1,
            total: 5.50,
          ),
          OrderItem(
            id: 'ITEM-005',
            name: 'Milkshake',
            description: 'Vanilla milkshake',
            price: 6.00,
            quantity: 1,
            total: 6.00,
          ),
        ],
        discount: 1.00,
        tax: 2.62,
        deliveryFee: 2.50,
        // New fields
        sellerId: 'S002',
        sellerName: 'Burger Palace',
        sellerEmail: 'contact@burgerpalace.com',
        sellerPhone: '+1 (555) 876-5432',
        sellerStoreName: 'Burger Palace',
        sellerStoreAddress: '789 Food Blvd, Los Angeles, CA',
        prepStatus: 'picked_up',
        issueDetails: '',
        supportTicketId: '',
      ),
      OrderModel(
        id: '#ORD-003',
        customerId: 'C003',
        customerName: 'Bob Johnson',
        customerPhone: '+1 (555) 345-6789',
        customerAddress: '789 Pine Rd, Chicago, IL',
        status: 'processing',
        amount: 28.75,
        orderDate: '2023-06-15 12:00:00',
        deliveryDate: '2023-06-15 13:30:00',
        riderId: '',
        riderName: '',
        paymentMethod: 'card',
        paymentStatus: 'completed',
        items: [
          OrderItem(
            id: 'ITEM-006',
            name: 'Chicken Salad',
            description: 'Grilled chicken with mixed greens',
            price: 14.50,
            quantity: 1,
            total: 14.50,
          ),
          OrderItem(
            id: 'ITEM-007',
            name: 'Fresh Lemonade',
            description: 'Homemade lemonade',
            price: 4.25,
            quantity: 2,
            total: 8.50,
          ),
          OrderItem(
            id: 'ITEM-008',
            name: 'Garlic Bread',
            description: 'Toasted garlic bread',
            price: 5.75,
            quantity: 1,
            total: 5.75,
          ),
        ],
        discount: 0.0,
        tax: 2.40,
        deliveryFee: 2.50,
        // New fields
        sellerId: 'S003',
        sellerName: 'Healthy Eats',
        sellerEmail: 'orders@healthyeats.com',
        sellerPhone: '+1 (555) 765-4321',
        sellerStoreName: 'Healthy Eats',
        sellerStoreAddress: '321 Health Lane, Chicago, IL',
        prepStatus: 'preparing',
        issueDetails: '',
        supportTicketId: '',
      ),
    ];
  }

  Future<void> fetchOrders() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, this would be an actual API call:
      // final response = await http.get(Uri.parse('your-api-endpoint/orders'));
      // if (response.statusCode == 200) {
      //   final List<dynamic> data = json.decode(response.body);
      //   _orders = data.map((json) => OrderModel.fromJson(json)).toList();
      // }

      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to load orders: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateOrderStatus(String orderId, String newStatus) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final orderIndex = _orders.indexWhere((order) => order.id == orderId);
      if (orderIndex != -1) {
        _orders[orderIndex] = _orders[orderIndex].copyWith(status: newStatus);
        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = 'Failed to update order status: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateOrderPrepStatus(String orderId, String newPrepStatus) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final orderIndex = _orders.indexWhere((order) => order.id == orderId);
      if (orderIndex != -1) {
        _orders[orderIndex] = _orders[orderIndex].copyWith(prepStatus: newPrepStatus);
        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = 'Failed to update order prep status: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addIssueToOrder(String orderId, String issueDetails) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final orderIndex = _orders.indexWhere((order) => order.id == orderId);
      if (orderIndex != -1) {
        _orders[orderIndex] = _orders[orderIndex].copyWith(issueDetails: issueDetails);
        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = 'Failed to add issue to order: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> assignRiderToOrder(String orderId, String riderId, String riderName) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final orderIndex = _orders.indexWhere((order) => order.id == orderId);
      if (orderIndex != -1) {
        _orders[orderIndex] = _orders[orderIndex].copyWith(
          riderId: riderId,
          riderName: riderName,
          status: 'assigned', // Update status to assigned when rider is assigned
        );
        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = 'Failed to assign rider to order: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addOrder(OrderModel order) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, this would be an actual API call:
      // final response = await http.post(
      //   Uri.parse('your-api-endpoint/orders'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: json.encode(order.toJson()),
      // );

      // For demo purposes, just add to local list
      _orders.add(order);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add order: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  OrderModel? getOrderById(String id) {
    try {
          return _orders.firstWhere((order) => order.id == id);
        } catch (e) {
          return null;
        }
  }

  List<OrderModel> getOrdersByStatus(String status) {
    return _orders.where((order) => order.status == status).toList();
  }

  List<OrderModel> getOrdersByPrepStatus(String prepStatus) {
    return _orders.where((order) => order.prepStatus == prepStatus).toList();
  }

  List<OrderModel> getOrdersByCustomerId(String customerId) {
    return _orders.where((order) => order.customerId == customerId).toList();
  }

  List<OrderModel> getOrdersByRiderId(String riderId) {
    return _orders.where((order) => order.riderId == riderId).toList();
  }

  List<OrderModel> getOrdersBySellerId(String sellerId) {
    return _orders.where((order) => order.sellerId == sellerId).toList();
  }
}