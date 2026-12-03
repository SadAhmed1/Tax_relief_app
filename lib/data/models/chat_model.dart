class ChatSummary {
  final String id;
  final String title;
  final String preview;
  final String timeLabel;
  final String? tool;

  const ChatSummary({
    required this.id,
    required this.title,
    this.preview = '',
    this.timeLabel = '',
    this.tool,
  });

  factory ChatSummary.fromJson(Map<String, dynamic> j) => ChatSummary(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        title: (j['title'] ?? 'Tax Chat').toString(),
        preview: (j['preview'] ?? j['lastMessage'] ?? '').toString(),
        timeLabel: (j['timeLabel'] ?? j['updatedAt'] ?? '').toString(),
        tool: j['tool'] as String?,
      );
}

class ChatMessageModel {
  final String id;
  final String role;
  final String content;
  final String status;
  final String? feedback;
  final String? attachmentName;
  final String? createdAt;

  const ChatMessageModel({
    required this.id,
    required this.role,
    required this.content,
    this.status = 'completed',
    this.feedback,
    this.attachmentName,
    this.createdAt,
  });

  bool get isUser => role == 'user';
  bool get isFailed => status == 'failed';

  factory ChatMessageModel.fromJson(Map<String, dynamic> j) => ChatMessageModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        role: (j['role'] ?? 'assistant').toString(),
        content: (j['content'] ?? j['text'] ?? '').toString(),
        status: (j['status'] ?? 'completed').toString(),
        feedback: j['feedback'] as String?,
        attachmentName: j['attachmentName'] as String?,
        createdAt: j['createdAt'] as String?,
      );
}

class PlanModel {
  final String key;
  final String name;
  final String subtitle;
  final String price;
  final String period;
  final List<String> features;
  final bool recommended;

  const PlanModel({
    required this.key,
    required this.name,
    this.subtitle = '',
    required this.price,
    this.period = '',
    this.features = const [],
    this.recommended = false,
  });

  factory PlanModel.fromJson(Map<String, dynamic> j) {
    final rawFeatures = j['features'];
    return PlanModel(
      key: (j['key'] ?? j['planKey'] ?? j['id'] ?? 'monthly').toString(),
      name: (j['name'] ?? j['title'] ?? 'Premium').toString(),
      subtitle: (j['subtitle'] ?? j['description'] ?? '').toString(),
      price: (j['priceFormatted'] ?? j['price'] ?? '\$14.99').toString(),
      period: (j['period'] ?? j['interval'] ?? '').toString(),
      features: rawFeatures is List
          ? rawFeatures.map((e) => e.toString()).toList()
          : const [],
      recommended: j['recommended'] == true,
    );
  }
}
