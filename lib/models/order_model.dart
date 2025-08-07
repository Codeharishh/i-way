enum OrderStatus {
  pending,
  accepted,
  pickedUp,
  inTransit,
  delivered,
  cancelled,
  failed
}

enum PaymentStatus { pending, completed, failed, refunded }

class Address {
  final String id;
  final String address;
  final String city;
  final String state;
  final String pincode;
  final double latitude;
  final double longitude;
  final String? landmark;

  Address({
    required this.id,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
    required this.latitude,
    required this.longitude,
    this.landmark,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      address: json['address'],
      city: json['city'],
      state: json['state'],
      pincode: json['pincode'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      landmark: json['landmark'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
      'latitude': latitude,
      'longitude': longitude,
      'landmark': landmark,
    };
  }
}

class Order {
  final String id;
  final String customerId;
  final String? deliveryPartnerId;
  final Address pickupAddress;
  final Address deliveryAddress;
  final String customerName;
  final String customerPhone;
  final String customerEmail;
  final double amount;
  final double? discountAmount;
  final int coinsUsed;
  final double finalAmount;
  final OrderStatus status;
  final PaymentStatus paymentStatus;
  final String? paymentMethod;
  final String? paymentTransactionId;
  final DateTime scheduledPickupTime;
  final DateTime? actualPickupTime;
  final DateTime? actualDeliveryTime;
  final DateTime createdAt;
  final String? pickupImage;
  final String? deliveryImage;
  final String? notes;
  final double? rating;
  final String? review;
  final bool isRecurring;
  final String? recurringSchedule;

  Order({
    required this.id,
    required this.customerId,
    this.deliveryPartnerId,
    required this.pickupAddress,
    required this.deliveryAddress,
    required this.customerName,
    required this.customerPhone,
    required this.customerEmail,
    required this.amount,
    this.discountAmount,
    this.coinsUsed = 0,
    required this.finalAmount,
    this.status = OrderStatus.pending,
    this.paymentStatus = PaymentStatus.pending,
    this.paymentMethod,
    this.paymentTransactionId,
    required this.scheduledPickupTime,
    this.actualPickupTime,
    this.actualDeliveryTime,
    required this.createdAt,
    this.pickupImage,
    this.deliveryImage,
    this.notes,
    this.rating,
    this.review,
    this.isRecurring = false,
    this.recurringSchedule,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      customerId: json['customerId'],
      deliveryPartnerId: json['deliveryPartnerId'],
      pickupAddress: Address.fromJson(json['pickupAddress']),
      deliveryAddress: Address.fromJson(json['deliveryAddress']),
      customerName: json['customerName'],
      customerPhone: json['customerPhone'],
      customerEmail: json['customerEmail'],
      amount: json['amount'].toDouble(),
      discountAmount: json['discountAmount']?.toDouble(),
      coinsUsed: json['coinsUsed'] ?? 0,
      finalAmount: json['finalAmount'].toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.toString() == 'OrderStatus.${json['status']}',
      ),
      paymentStatus: PaymentStatus.values.firstWhere(
        (e) => e.toString() == 'PaymentStatus.${json['paymentStatus']}',
      ),
      paymentMethod: json['paymentMethod'],
      paymentTransactionId: json['paymentTransactionId'],
      scheduledPickupTime: DateTime.parse(json['scheduledPickupTime']),
      actualPickupTime: json['actualPickupTime'] != null
          ? DateTime.parse(json['actualPickupTime'])
          : null,
      actualDeliveryTime: json['actualDeliveryTime'] != null
          ? DateTime.parse(json['actualDeliveryTime'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
      pickupImage: json['pickupImage'],
      deliveryImage: json['deliveryImage'],
      notes: json['notes'],
      rating: json['rating']?.toDouble(),
      review: json['review'],
      isRecurring: json['isRecurring'] ?? false,
      recurringSchedule: json['recurringSchedule'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'deliveryPartnerId': deliveryPartnerId,
      'pickupAddress': pickupAddress.toJson(),
      'deliveryAddress': deliveryAddress.toJson(),
      'customerName': customerName,
      'customerPhone': customerPhone,
      'customerEmail': customerEmail,
      'amount': amount,
      'discountAmount': discountAmount,
      'coinsUsed': coinsUsed,
      'finalAmount': finalAmount,
      'status': status.toString().split('.').last,
      'paymentStatus': paymentStatus.toString().split('.').last,
      'paymentMethod': paymentMethod,
      'paymentTransactionId': paymentTransactionId,
      'scheduledPickupTime': scheduledPickupTime.toIso8601String(),
      'actualPickupTime': actualPickupTime?.toIso8601String(),
      'actualDeliveryTime': actualDeliveryTime?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'pickupImage': pickupImage,
      'deliveryImage': deliveryImage,
      'notes': notes,
      'rating': rating,
      'review': review,
      'isRecurring': isRecurring,
      'recurringSchedule': recurringSchedule,
    };
  }

  Order copyWith({
    String? id,
    String? customerId,
    String? deliveryPartnerId,
    Address? pickupAddress,
    Address? deliveryAddress,
    String? customerName,
    String? customerPhone,
    String? customerEmail,
    double? amount,
    double? discountAmount,
    int? coinsUsed,
    double? finalAmount,
    OrderStatus? status,
    PaymentStatus? paymentStatus,
    String? paymentMethod,
    String? paymentTransactionId,
    DateTime? scheduledPickupTime,
    DateTime? actualPickupTime,
    DateTime? actualDeliveryTime,
    DateTime? createdAt,
    String? pickupImage,
    String? deliveryImage,
    String? notes,
    double? rating,
    String? review,
    bool? isRecurring,
    String? recurringSchedule,
  }) {
    return Order(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      deliveryPartnerId: deliveryPartnerId ?? this.deliveryPartnerId,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerEmail: customerEmail ?? this.customerEmail,
      amount: amount ?? this.amount,
      discountAmount: discountAmount ?? this.discountAmount,
      coinsUsed: coinsUsed ?? this.coinsUsed,
      finalAmount: finalAmount ?? this.finalAmount,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentTransactionId: paymentTransactionId ?? this.paymentTransactionId,
      scheduledPickupTime: scheduledPickupTime ?? this.scheduledPickupTime,
      actualPickupTime: actualPickupTime ?? this.actualPickupTime,
      actualDeliveryTime: actualDeliveryTime ?? this.actualDeliveryTime,
      createdAt: createdAt ?? this.createdAt,
      pickupImage: pickupImage ?? this.pickupImage,
      deliveryImage: deliveryImage ?? this.deliveryImage,
      notes: notes ?? this.notes,
      rating: rating ?? this.rating,
      review: review ?? this.review,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringSchedule: recurringSchedule ?? this.recurringSchedule,
    );
  }
}