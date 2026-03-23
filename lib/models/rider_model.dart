class RiderModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String status;
  final int totalOrders;
  final double rating;
  final String joinedDate;
  final String vehicleType;
  final String licenseNumber;
  final String vehicleNumber;
  final String profilePicture;
  final String bankAccount;
  final String ifscCode;
  final bool isVerified;
  final String lastSeen;
  // New fields for rider details
  final String panCardNumber;
  final String panCardImageUrl;
  final String drivingLicenseNumber;
  final String drivingLicenseImageUrl;
  final String rcNumber;
  final String rcImageUrl;
  final String numberPlate;
  final String vehicleImageUrl;
  final String storeName;
  final String storeAddress;

  RiderModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.status,
    required this.totalOrders,
    required this.rating,
    required this.joinedDate,
    this.vehicleType = '',
    this.licenseNumber = '',
    this.vehicleNumber = '',
    this.profilePicture = '',
    this.bankAccount = '',
    this.ifscCode = '',
    this.isVerified = false,
    this.lastSeen = '',
    // New fields initialization
    this.panCardNumber = '',
    this.panCardImageUrl = '',
    this.drivingLicenseNumber = '',
    this.drivingLicenseImageUrl = '',
    this.rcNumber = '',
    this.rcImageUrl = '',
    this.numberPlate = '',
    this.vehicleImageUrl = '',
    this.storeName = '',
    this.storeAddress = '',
  });

  factory RiderModel.fromJson(Map<String, dynamic> json) {
    return RiderModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      status: json['status'] ?? 'pending',
      totalOrders: json['totalOrders'] ?? 0,
      rating: (json['rating'] is int) ? (json['rating'] as int).toDouble() : (json['rating'] ?? 0.0),
      joinedDate: json['joinedDate'] ?? '',
      vehicleType: json['vehicleType'] ?? '',
      licenseNumber: json['licenseNumber'] ?? '',
      vehicleNumber: json['vehicleNumber'] ?? '',
      profilePicture: json['profilePicture'] ?? '',
      bankAccount: json['bankAccount'] ?? '',
      ifscCode: json['ifscCode'] ?? '',
      isVerified: json['isVerified'] ?? false,
      lastSeen: json['lastSeen'] ?? '',
      // New fields from JSON
      panCardNumber: json['panCardNumber'] ?? '',
      panCardImageUrl: json['panCardImageUrl'] ?? '',
      drivingLicenseNumber: json['drivingLicenseNumber'] ?? '',
      drivingLicenseImageUrl: json['drivingLicenseImageUrl'] ?? '',
      rcNumber: json['rcNumber'] ?? '',
      rcImageUrl: json['rcImageUrl'] ?? '',
      numberPlate: json['numberPlate'] ?? '',
      vehicleImageUrl: json['vehicleImageUrl'] ?? '',
      storeName: json['storeName'] ?? '',
      storeAddress: json['storeAddress'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'status': status,
      'totalOrders': totalOrders,
      'rating': rating,
      'joinedDate': joinedDate,
      'vehicleType': vehicleType,
      'licenseNumber': licenseNumber,
      'vehicleNumber': vehicleNumber,
      'profilePicture': profilePicture,
      'bankAccount': bankAccount,
      'ifscCode': ifscCode,
      'isVerified': isVerified,
      'lastSeen': lastSeen,
      // New fields to JSON
      'panCardNumber': panCardNumber,
      'panCardImageUrl': panCardImageUrl,
      'drivingLicenseNumber': drivingLicenseNumber,
      'drivingLicenseImageUrl': drivingLicenseImageUrl,
      'rcNumber': rcNumber,
      'rcImageUrl': rcImageUrl,
      'numberPlate': numberPlate,
      'vehicleImageUrl': vehicleImageUrl,
      'storeName': storeName,
      'storeAddress': storeAddress,
    };
  }

  RiderModel copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    String? status,
    int? totalOrders,
    double? rating,
    String? joinedDate,
    String? vehicleType,
    String? licenseNumber,
    String? vehicleNumber,
    String? profilePicture,
    String? bankAccount,
    String? ifscCode,
    bool? isVerified,
    String? lastSeen,
    // New fields for copyWith
    String? panCardNumber,
    String? panCardImageUrl,
    String? drivingLicenseNumber,
    String? drivingLicenseImageUrl,
    String? rcNumber,
    String? rcImageUrl,
    String? numberPlate,
    String? vehicleImageUrl,
    String? storeName,
    String? storeAddress,
  }) {
    return RiderModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      status: status ?? this.status,
      totalOrders: totalOrders ?? this.totalOrders,
      rating: rating ?? this.rating,
      joinedDate: joinedDate ?? this.joinedDate,
      vehicleType: vehicleType ?? this.vehicleType,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      profilePicture: profilePicture ?? this.profilePicture,
      bankAccount: bankAccount ?? this.bankAccount,
      ifscCode: ifscCode ?? this.ifscCode,
      isVerified: isVerified ?? this.isVerified,
      lastSeen: lastSeen ?? this.lastSeen,
      // New fields
      panCardNumber: panCardNumber ?? this.panCardNumber,
      panCardImageUrl: panCardImageUrl ?? this.panCardImageUrl,
      drivingLicenseNumber: drivingLicenseNumber ?? this.drivingLicenseNumber,
      drivingLicenseImageUrl: drivingLicenseImageUrl ?? this.drivingLicenseImageUrl,
      rcNumber: rcNumber ?? this.rcNumber,
      rcImageUrl: rcImageUrl ?? this.rcImageUrl,
      numberPlate: numberPlate ?? this.numberPlate,
      vehicleImageUrl: vehicleImageUrl ?? this.vehicleImageUrl,
      storeName: storeName ?? this.storeName,
      storeAddress: storeAddress ?? this.storeAddress,
    );
  }
}