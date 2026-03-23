class OrderModel {
  final String id;
  final String customerId;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String customerAddress;
  final String status;
  final double amount;
  final double discount;
  final double tax;
  final double deliveryFee;
  final String orderDate;
  final String deliveryDate;
  final String riderId;
  final String riderName;
  final String paymentMethod;
  final String paymentStatus;
  final List<OrderItem> items;
  final String notes;
  // New fields for enhanced order functionality
  final String sellerId;
  final String sellerName;
  final String sellerEmail;
  final String sellerPhone;
  final String sellerStoreName;
  final String sellerStoreAddress;
  final String prepStatus; // For tracking preparation status separately
  final String issueDetails;
  final String supportTicketId;

  OrderModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    this.customerEmail = '',
    required this.customerPhone,
    required this.customerAddress,
    required this.status,
    required this.amount,
    this.discount = 0.0,
    this.tax = 0.0,
    this.deliveryFee = 0.0,
    required this.orderDate,
    required this.deliveryDate,
    this.riderId = '',
    this.riderName = '',
    required this.paymentMethod,
    required this.paymentStatus,
    required this.items,
    this.notes = '',
    // New fields initialization
    this.sellerId = '',
    this.sellerName = '',
    this.sellerEmail = '',
    this.sellerPhone = '',
    this.sellerStoreName = '',
    this.sellerStoreAddress = '',
    this.prepStatus = '', // Default: empty, can be 'preparing', 'ready', etc.
    this.issueDetails = '',
    this.supportTicketId = '',
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? '',
      customerId: json['customerId'] ?? '',
      customerName: json['customerName'] ?? '',
      customerEmail: json['customerEmail'] ?? '',
      customerPhone: json['customerPhone'] ?? '',
      customerAddress: json['customerAddress'] ?? '',
      status: json['status'] ?? 'pending',
      amount: (json['amount'] is int) ? (json['amount'] as int).toDouble() : (json['amount'] ?? 0.0),
      discount: (json['discount'] is int) ? (json['discount'] as int).toDouble() : (json['discount'] ?? 0.0),
      tax: (json['tax'] is int) ? (json['tax'] as int).toDouble() : (json['tax'] ?? 0.0),
      deliveryFee: (json['deliveryFee'] is int) ? (json['deliveryFee'] as int).toDouble() : (json['deliveryFee'] ?? 0.0),
      orderDate: json['orderDate'] ?? '',
      deliveryDate: json['deliveryDate'] ?? '',
      riderId: json['riderId'] ?? '',
      riderName: json['riderName'] ?? '',
      paymentMethod: json['paymentMethod'] ?? 'cash',
      paymentStatus: json['paymentStatus'] ?? 'pending',
      items: (json['items'] as List<dynamic>?)
              ?.map((item) => OrderItem.fromJson(item))
              .toList() ??
          [],
      notes: json['notes'] ?? '',
      // New fields from JSON
      sellerId: json['sellerId'] ?? '',
      sellerName: json['sellerName'] ?? '',
      sellerEmail: json['sellerEmail'] ?? '',
      sellerPhone: json['sellerPhone'] ?? '',
      sellerStoreName: json['sellerStoreName'] ?? '',
      sellerStoreAddress: json['sellerStoreAddress'] ?? '',
      prepStatus: json['prepStatus'] ?? '',
      issueDetails: json['issueDetails'] ?? '',
      supportTicketId: json['supportTicketId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'customerName': customerName,
      'customerEmail': customerEmail,
      'customerPhone': customerPhone,
      'customerAddress': customerAddress,
      'status': status,
      'amount': amount,
      'discount': discount,
      'tax': tax,
      'deliveryFee': deliveryFee,
      'orderDate': orderDate,
      'deliveryDate': deliveryDate,
      'riderId': riderId,
      'riderName': riderName,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'items': items.map((item) => item.toJson()).toList(),
      'notes': notes,
      // New fields to JSON
      'sellerId': sellerId,
      'sellerName': sellerName,
      'sellerEmail': sellerEmail,
      'sellerPhone': sellerPhone,
      'sellerStoreName': sellerStoreName,
      'sellerStoreAddress': sellerStoreAddress,
      'prepStatus': prepStatus,
      'issueDetails': issueDetails,
      'supportTicketId': supportTicketId,
    };
  }

  double get finalAmount => amount + tax + deliveryFee - discount;

  OrderModel copyWith({
    String? id,
    String? customerId,
    String? customerName,
    String? customerEmail,
    String? customerPhone,
    String? customerAddress,
    String? status,
    double? amount,
    double? discount,
    double? tax,
    double? deliveryFee,
    String? orderDate,
    String? deliveryDate,
    String? riderId,
    String? riderName,
    String? paymentMethod,
    String? paymentStatus,
    List<OrderItem>? items,
    String? notes,
    // New fields for copyWith
    String? sellerId,
    String? sellerName,
    String? sellerEmail,
    String? sellerPhone,
    String? sellerStoreName,
    String? sellerStoreAddress,
    String? prepStatus,
    String? issueDetails,
    String? supportTicketId,
  }) {
    return OrderModel(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerEmail: customerEmail ?? this.customerEmail,
      customerPhone: customerPhone ?? this.customerPhone,
      customerAddress: customerAddress ?? this.customerAddress,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      discount: discount ?? this.discount,
      tax: tax ?? this.tax,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      orderDate: orderDate ?? this.orderDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      riderId: riderId ?? this.riderId,
      riderName: riderName ?? this.riderName,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      items: items ?? this.items,
      notes: notes ?? this.notes,
      // New fields
      sellerId: sellerId ?? this.sellerId,
      sellerName: sellerName ?? this.sellerName,
      sellerEmail: sellerEmail ?? this.sellerEmail,
      sellerPhone: sellerPhone ?? this.sellerPhone,
      sellerStoreName: sellerStoreName ?? this.sellerStoreName,
      sellerStoreAddress: sellerStoreAddress ?? this.sellerStoreAddress,
      prepStatus: prepStatus ?? this.prepStatus,
      issueDetails: issueDetails ?? this.issueDetails,
      supportTicketId: supportTicketId ?? this.supportTicketId,
    );
  }
}

class OrderItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final double total;

  OrderItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.total,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] is int) ? (json['price'] as int).toDouble() : (json['price'] ?? 0.0),
      quantity: json['quantity'] ?? 1,
      total: (json['total'] is int) ? (json['total'] as int).toDouble() : (json['total'] ?? 0.0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'quantity': quantity,
      'total': total,
    };
  }

  OrderItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    int? quantity,
    double? total,
  }) {
    return OrderItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      total: total ?? this.total,
    );
  }
}