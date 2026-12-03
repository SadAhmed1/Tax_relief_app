export 'doc_fax_models.dart';

class ArticleModel {
  final String id;
  final String title;
  final String category;
  final String readTime;
  final String summary;
  final String content;
  final String? imageUrl;
  final bool isSaved;

  const ArticleModel({
    required this.id,
    required this.title,
    this.category = 'Tax Basics',
    this.readTime = '7 min read',
    this.summary = '',
    this.content = '',
    this.imageUrl,
    this.isSaved = false,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> j) {
    final rawCat = j['categoryName'] ?? j['category'];
    final cat = rawCat is Map
        ? (rawCat['name'] ?? 'Tax Basics').toString()
        : (rawCat ?? 'Tax Basics').toString();
    final rt = j['readTime'];
    final readLabel =
        rt is num ? '$rt min read' : (rt ?? '7 min read').toString();
    return ArticleModel(
      id: (j['id'] ?? j['_id'] ?? '').toString(),
      title: (j['title'] ?? '').toString(),
      category: cat,
      readTime: readLabel,
      summary:
          (j['description'] ?? j['summary'] ?? j['excerpt'] ?? '').toString(),
      content: (j['content'] ?? j['body'] ?? '').toString(),
      imageUrl: (j['coverUrl'] ?? j['imageUrl'] ?? j['coverImage']) as String?,
      isSaved: j['isSaved'] == true,
    );
  }
}

class NotificationItemModel {
  final String id;
  final String type;
  final String title;
  final String body;
  final String timeLabel;
  final bool isRead;

  const NotificationItemModel({
    required this.id,
    this.type = 'system',
    required this.title,
    this.body = '',
    this.timeLabel = '',
    this.isRead = false,
  });

  factory NotificationItemModel.fromJson(Map<String, dynamic> j) =>
      NotificationItemModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        type: (j['type'] ?? 'system').toString(),
        title: (j['title'] ?? '').toString(),
        body: (j['body'] ?? j['message'] ?? '').toString(),
        timeLabel: (j['timeLabel'] ?? j['createdAt'] ?? '').toString(),
        isRead: j['isRead'] == true || j['read'] == true,
      );
}

class TaxOfficeModel {
  final String id;
  final String name;
  final String address;
  final String distance;
  final String phone;
  final String hours;

  const TaxOfficeModel({
    required this.id,
    required this.name,
    required this.address,
    this.distance = '',
    this.phone = '',
    this.hours = '',
  });

  factory TaxOfficeModel.fromJson(Map<String, dynamic> j) => TaxOfficeModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        name: (j['name'] ?? 'IRS Taxpayer Assistance Center').toString(),
        address: (j['address'] ?? '').toString(),
        distance: j['distanceMi'] != null ? '${j['distanceMi']} mi' : '',
        phone: (j['phone'] ?? '').toString(),
        hours: (j['hours'] ?? '').toString(),
      );
}

class FaqItemModel {
  final String id;
  final String question;
  final String answer;
  final String category;

  const FaqItemModel({
    required this.id,
    required this.question,
    required this.answer,
    this.category = 'General',
  });

  factory FaqItemModel.fromJson(Map<String, dynamic> j) {
    final rawCat = j['categoryName'] ?? j['category'];
    final cat = rawCat is Map
        ? (rawCat['name'] ?? 'General').toString()
        : (rawCat ?? 'General').toString();
    return FaqItemModel(
      id: (j['id'] ?? j['_id'] ?? '').toString(),
      question: (j['question'] ?? '').toString(),
      answer: (j['answer'] ?? '').toString(),
      category: cat,
    );
  }
}
