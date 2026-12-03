class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String phoneCode;
  final String phone;
  final String? avatarUrl;
  final bool aiDisclaimerAccepted;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneCode = '+1',
    this.phone = '',
    this.avatarUrl,
    this.aiDisclaimerAccepted = false,
  });

  String get firstName {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return 'User';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  String get initial => firstName.isNotEmpty ? firstName[0].toUpperCase() : 'U';

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        fullName: (j['fullName'] ?? j['name'] ?? 'Keira').toString(),
        email: (j['email'] ?? 'keira@example.com').toString(),
        phoneCode: (j['phoneCode'] ?? '+1').toString(),
        phone: (j['phone'] ?? '').toString(),
        avatarUrl: (j['avatarUrl'] ?? j['avatar'] ?? j['photoUrl']) as String?,
        aiDisclaimerAccepted: j['aiDisclaimerAccepted'] == true,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'email': email,
        'phoneCode': phoneCode,
        'phone': phone,
        if (avatarUrl != null) 'avatarUrl': avatarUrl,
        'aiDisclaimerAccepted': aiDisclaimerAccepted,
      };
}

class SubscriptionInfo {
  final String status;
  final String planName;
  final String? planKey;
  final String? priceLabel;
  final String? renewsAt;
  final String? startedAt;
  final String? timeLeftLabel;
  final bool autoRenew;
  final String? billedThrough;

  const SubscriptionInfo({
    this.status = 'trial',
    this.planName = 'Free Trial Active',
    this.planKey,
    this.priceLabel,
    this.renewsAt,
    this.startedAt,
    this.timeLeftLabel,
    this.autoRenew = true,
    this.billedThrough,
  });

  bool get isExpired => status == 'expired' || status == 'canceled';
  bool get isActivePremium => status == 'active' || status == 'premium';

  factory SubscriptionInfo.fromJson(Map<String, dynamic> j) => SubscriptionInfo(
        status: (j['status'] ?? (j['tier'] == 'premium' ? 'active' : 'trial')).toString(),
        planName: (j['planName'] ?? j['title'] ?? j['name'] ?? 'Free Trial Active').toString(),
        planKey: j['planKey'] as String? ?? j['key'] as String? ?? j['tier'] as String?,
        priceLabel: j['priceLabel'] as String? ?? j['price']?.toString(),
        renewsAt: j['renewsAt'] as String? ?? j['nextBillingAt'] as String?,
        startedAt: j['startedAt'] as String?,
        timeLeftLabel: j['timeLeftLabel'] as String?,
        autoRenew: j['autoRenew'] != false,
        billedThrough: j['billedThrough'] as String?,
      );
}

class UsageInfo {
  final int remainingCredits;
  final int totalCredits;
  final bool unlimited;

  const UsageInfo({
    this.remainingCredits = 5,
    this.totalCredits = 5,
    this.unlimited = false,
  });

  factory UsageInfo.fromJson(Map<String, dynamic> j) {
    final isUnlim = j['unlimited'] == true;
    return UsageInfo(
      remainingCredits: _asInt(
        j['chatsLeft'] ?? j['remainingCredits'] ?? j['remaining'],
        isUnlim ? 999 : 5,
      ),
      totalCredits: _asInt(
        j['chatsLimit'] ?? j['totalCredits'] ?? j['limit'],
        isUnlim ? 999 : 5,
      ),
      unlimited: isUnlim,
    );
  }

  static int _asInt(dynamic v, int fallback) =>
      v is int ? v : int.tryParse(v?.toString() ?? '') ?? fallback;
}
