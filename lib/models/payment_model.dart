class PaymentModel {
  final String id;
  final String orderId;
  final String customerId;
  final String riderId;
  final double amount;
  final String currency;
  final String status;
  final String method;
  final String transactionId;
  final String gateway;
  final String createdAt;
  final String updatedAt;
  final String description;
  final Map<String, dynamic> metadata;

  PaymentModel({
    required this.id,
    required this.orderId,
    required this.customerId,
    required this.riderId,
    required this.amount,
    required this.currency,
    required this.status,
    required this.method,
    required this.transactionId,
    required this.gateway,
    required this.createdAt,
    required this.updatedAt,
    required this.description,
    required this.metadata,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] ?? '',
      orderId: json['orderId'] ?? '',
      customerId: json['customerId'] ?? '',
      riderId: json['riderId'] ?? '',
      amount: (json['amount'] is int) ? (json['amount'] as int).toDouble() : (json['amount'] ?? 0.0),
      currency: json['currency'] ?? 'USD',
      status: json['status'] ?? 'pending',
      method: json['method'] ?? 'unknown',
      transactionId: json['transactionId'] ?? '',
      gateway: json['gateway'] ?? 'unknown',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      description: json['description'] ?? '',
      metadata: json['metadata'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'customerId': customerId,
      'riderId': riderId,
      'amount': amount,
      'currency': currency,
      'status': status,
      'method': method,
      'transactionId': transactionId,
      'gateway': gateway,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'description': description,
      'metadata': metadata,
    };
  }

  PaymentModel copyWith({
    String? id,
    String? orderId,
    String? customerId,
    String? riderId,
    double? amount,
    String? currency,
    String? status,
    String? method,
    String? transactionId,
    String? gateway,
    String? createdAt,
    String? updatedAt,
    String? description,
    Map<String, dynamic>? metadata,
  }) {
    return PaymentModel(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      customerId: customerId ?? this.customerId,
      riderId: riderId ?? this.riderId,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      status: status ?? this.status,
      method: method ?? this.method,
      transactionId: transactionId ?? this.transactionId,
      gateway: gateway ?? this.gateway,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      description: description ?? this.description,
      metadata: metadata ?? this.metadata,
    );
  }
}

class PayoutModel {
  final String id;
  final String riderId;
  final String riderName;
  final double amount;
  final String status;
  final String method;
  final String reference;
  final String scheduledDate;
  final String processedDate;
  final String description;
  final Map<String, dynamic> metadata;

  PayoutModel({
    required this.id,
    required this.riderId,
    required this.riderName,
    required this.amount,
    required this.status,
    required this.method,
    required this.reference,
    required this.scheduledDate,
    required this.processedDate,
    required this.description,
    required this.metadata,
  });

  factory PayoutModel.fromJson(Map<String, dynamic> json) {
    return PayoutModel(
      id: json['id'] ?? '',
      riderId: json['riderId'] ?? '',
      riderName: json['riderName'] ?? '',
      amount: (json['amount'] is int) ? (json['amount'] as int).toDouble() : (json['amount'] ?? 0.0),
      status: json['status'] ?? 'pending',
      method: json['method'] ?? 'bank_transfer',
      reference: json['reference'] ?? '',
      scheduledDate: json['scheduledDate'] ?? '',
      processedDate: json['processedDate'] ?? '',
      description: json['description'] ?? '',
      metadata: json['metadata'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'riderId': riderId,
      'riderName': riderName,
      'amount': amount,
      'status': status,
      'method': method,
      'reference': reference,
      'scheduledDate': scheduledDate,
      'processedDate': processedDate,
      'description': description,
      'metadata': metadata,
    };
  }

  PayoutModel copyWith({
    String? id,
    String? riderId,
    String? riderName,
    double? amount,
    String? status,
    String? method,
    String? reference,
    String? scheduledDate,
    String? processedDate,
    String? description,
    Map<String, dynamic>? metadata,
  }) {
    return PayoutModel(
      id: id ?? this.id,
      riderId: riderId ?? this.riderId,
      riderName: riderName ?? this.riderName,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      method: method ?? this.method,
      reference: reference ?? this.reference,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      processedDate: processedDate ?? this.processedDate,
      description: description ?? this.description,
      metadata: metadata ?? this.metadata,
    );
  }
}