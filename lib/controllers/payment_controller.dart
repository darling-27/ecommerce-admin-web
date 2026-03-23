import 'package:flutter/foundation.dart';
import '../models/payment_model.dart';

class PaymentController extends ChangeNotifier {
  List<PaymentModel> _payments = [];
  List<PayoutModel> _payouts = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<PaymentModel> get payments => _payments;
  List<PayoutModel> get payouts => _payouts;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Mock data initialization
  PaymentController() {
    _initializeMockData();
  }

  void _initializeMockData() {
    _payments = [
      PaymentModel(
        id: 'PAY-001',
        orderId: '#ORD-001',
        customerId: 'C001',
        riderId: 'R001',
        amount: 45.99,
        currency: 'USD',
        status: 'completed',
        method: 'card',
        transactionId: 'TXN-001234',
        gateway: 'stripe',
        createdAt: '2023-06-15 10:35:00',
        updatedAt: '2023-06-15 10:35:00',
        description: 'Payment for order #ORD-001',
        metadata: {
          'payment_method_brand': 'Visa',
          'payment_method_last4': '1234',
        },
      ),
      PaymentModel(
        id: 'PAY-002',
        orderId: '#ORD-002',
        customerId: 'C002',
        riderId: 'R002',
        amount: 32.50,
        currency: 'USD',
        status: 'completed',
        method: 'cash',
        transactionId: 'CASH-001',
        gateway: 'cash',
        createdAt: '2023-06-15 11:20:00',
        updatedAt: '2023-06-15 11:20:00',
        description: 'Cash payment for order #ORD-002',
        metadata: {},
      ),
      PaymentModel(
        id: 'PAY-003',
        orderId: '#ORD-003',
        customerId: 'C003',
        riderId: '',
        amount: 28.75,
        currency: 'USD',
        status: 'pending',
        method: 'card',
        transactionId: 'TXN-001235',
        gateway: 'stripe',
        createdAt: '2023-06-15 12:05:00',
        updatedAt: '2023-06-15 12:05:00',
        description: 'Payment for order #ORD-003',
        metadata: {
          'payment_method_brand': 'Mastercard',
          'payment_method_last4': '5678',
        },
      ),
    ];

    _payouts = [
      PayoutModel(
        id: 'PO-001',
        riderId: 'R001',
        riderName: 'John Smith',
        amount: 450.00,
        status: 'completed',
        method: 'bank_transfer',
        reference: 'BANK-REF-001',
        scheduledDate: '2023-06-15',
        processedDate: '2023-06-15 14:30:00',
        description: 'Weekly earnings for John Smith',
        metadata: {
          'period_start': '2023-06-08',
          'period_end': '2023-06-15',
          'commission': 67.50,
        },
      ),
      PayoutModel(
        id: 'PO-002',
        riderId: 'R002',
        riderName: 'Emma Johnson',
        amount: 320.50,
        status: 'pending',
        method: 'bank_transfer',
        reference: 'BANK-REF-002',
        scheduledDate: '2023-06-15',
        processedDate: '',
        description: 'Weekly earnings for Emma Johnson',
        metadata: {
          'period_start': '2023-06-08',
          'period_end': '2023-06-15',
          'commission': 48.08,
        },
      ),
      PayoutModel(
        id: 'PO-003',
        riderId: 'R003',
        riderName: 'Michael Brown',
        amount: 580.75,
        status: 'failed',
        method: 'bank_transfer',
        reference: 'BANK-REF-003',
        scheduledDate: '2023-06-14',
        processedDate: '2023-06-14 16:45:00',
        description: 'Weekly earnings for Michael Brown',
        metadata: {
          'period_start': '2023-06-07',
          'period_end': '2023-06-14',
          'commission': 87.11,
          'failure_reason': 'Insufficient funds',
        },
      ),
    ];
  }

  Future<void> fetchPayments() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, this would be an actual API call:
      // final response = await http.get(Uri.parse('your-api-endpoint/payments'));
      // if (response.statusCode == 200) {
      //   final List<dynamic> data = json.decode(response.body);
      //   _payments = data.map((json) => PaymentModel.fromJson(json)).toList();
      // }

      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to load payments: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPayouts() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, this would be an actual API call:
      // final response = await http.get(Uri.parse('your-api-endpoint/payouts'));
      // if (response.statusCode == 200) {
      //   final List<dynamic> data = json.decode(response.body);
      //   _payouts = data.map((json) => PayoutModel.fromJson(json)).toList();
      // }

      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to load payouts: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updatePaymentStatus(String paymentId, String newStatus) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final paymentIndex = _payments.indexWhere((payment) => payment.id == paymentId);
      if (paymentIndex != -1) {
        _payments[paymentIndex] = _payments[paymentIndex].copyWith(status: newStatus);
        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = 'Failed to update payment status: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> processPayout(PayoutModel payout) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2)); // Processing might take longer

      // In a real app, this would be an actual API call to process the payout
      // final response = await http.post(
      //   Uri.parse('your-api-endpoint/payouts/process'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: json.encode(payout.toJson()),
      // );

      // For demo purposes, update the payout status to completed
      final payoutIndex = _payouts.indexWhere((p) => p.id == payout.id);
      if (payoutIndex != -1) {
        _payouts[payoutIndex] = _payouts[payoutIndex].copyWith(
          status: 'completed',
          processedDate: DateTime.now().toString(),
        );
      } else {
        // If payout doesn't exist, add it with completed status
        _payouts.add(payout.copyWith(
          status: 'completed',
          processedDate: DateTime.now().toString(),
        ));
      }

      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to process payout: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> cancelPayout(String payoutId) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final payoutIndex = _payouts.indexWhere((payout) => payout.id == payoutId);
      if (payoutIndex != -1) {
        _payouts[payoutIndex] = _payouts[payoutIndex].copyWith(status: 'cancelled');
        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = 'Failed to cancel payout: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  PaymentModel? getPaymentById(String id) {
    try {
          return _payments.firstWhere((payment) => payment.id == id);
        } catch (e) {
          return null;
        }
  }

  PayoutModel? getPayoutById(String id) {
    try {
          return _payouts.firstWhere((payout) => payout.id == id);
        } catch (e) {
          return null;
        }
  }

  List<PaymentModel> getPaymentsByOrderId(String orderId) {
    return _payments.where((payment) => payment.orderId == orderId).toList();
  }

  List<PaymentModel> getPaymentsByCustomerId(String customerId) {
    return _payments.where((payment) => payment.customerId == customerId).toList();
  }

  List<PaymentModel> getPaymentsByStatus(String status) {
    return _payments.where((payment) => payment.status == status).toList();
  }

  List<PayoutModel> getPayoutsByRiderId(String riderId) {
    return _payouts.where((payout) => payout.riderId == riderId).toList();
  }

  List<PayoutModel> getPayoutsByStatus(String status) {
    return _payouts.where((payout) => payout.status == status).toList();
  }

  double getTotalPayoutAmount() {
    return _payouts.fold(0, (sum, payout) => sum + payout.amount);
  }

  double getCompletedPayoutAmount() {
    return _payouts
        .where((payout) => payout.status == 'completed')
        .fold(0, (sum, payout) => sum + payout.amount);
  }

  double getPendingPayoutAmount() {
    return _payouts
        .where((payout) => payout.status == 'pending')
        .fold(0, (sum, payout) => sum + payout.amount);
  }
}