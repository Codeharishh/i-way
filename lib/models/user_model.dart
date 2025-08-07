enum UserType { b2c, b2b, deliveryPartner }

class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserType userType;
  final String? profileImage;
  final bool isPrimeMember;
  final int coins;
  final double walletBalance;
  final DateTime createdAt;
  final bool isActive;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.userType,
    this.profileImage,
    this.isPrimeMember = false,
    this.coins = 0,
    this.walletBalance = 0.0,
    required this.createdAt,
    this.isActive = true,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      userType: UserType.values.firstWhere(
        (e) => e.toString() == 'UserType.${json['userType']}',
      ),
      profileImage: json['profileImage'],
      isPrimeMember: json['isPrimeMember'] ?? false,
      coins: json['coins'] ?? 0,
      walletBalance: (json['walletBalance'] ?? 0.0).toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'userType': userType.toString().split('.').last,
      'profileImage': profileImage,
      'isPrimeMember': isPrimeMember,
      'coins': coins,
      'walletBalance': walletBalance,
      'createdAt': createdAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    UserType? userType,
    String? profileImage,
    bool? isPrimeMember,
    int? coins,
    double? walletBalance,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      userType: userType ?? this.userType,
      profileImage: profileImage ?? this.profileImage,
      isPrimeMember: isPrimeMember ?? this.isPrimeMember,
      coins: coins ?? this.coins,
      walletBalance: walletBalance ?? this.walletBalance,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }
}