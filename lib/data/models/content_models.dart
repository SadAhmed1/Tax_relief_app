class DocumentModel {
  final String id;
  final String name;
  final String category;
  final String sizeLabel;
  final String dateLabel;
  final String? mimeType;

  const DocumentModel({
    required this.id,
    required this.name,
    this.category = 'other',
    this.sizeLabel = 'PDF',
    this.dateLabel = '',
    this.mimeType,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> j) => DocumentModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        name: (j['name'] ?? j['title'] ?? 'Document').toString(),
        category: (j['category'] ?? 'other').toString(),
        sizeLabel: (j['sizeLabel'] ?? j['fileSize'] ?? 'PDF').toString(),
        dateLabel: (j['dateLabel'] ?? j['createdAt'] ?? '').toString(),
        mimeType: j['mimeType'] as String?,
      );
}

class IrsFormModel {
  final String id;
  final String code;
  final String title;
  final String category;
  final String description;

  const IrsFormModel({
    required this.id,
    required this.code,
    required this.title,
    this.category = 'popular',
    this.description = '',
  });

  factory IrsFormModel.fromJson(Map<String, dynamic> j) => IrsFormModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        code: (j['code'] ?? j['formNumber'] ?? j['name'] ?? 'Form W-2').toString(),
        title: (j['title'] ?? j['name'] ?? '').toString(),
        category: (j['category'] ?? 'popular').toString(),
        description: (j['description'] ?? '').toString(),
      );
}

class FaxModel {
  final String id;
  final String recipientName;
  final String faxNumber;
  final String documentName;
  final String status;
  final String dateLabel;
  final String? note;

  const FaxModel({
    required this.id,
    required this.recipientName,
    required this.faxNumber,
    this.documentName = '',
    this.status = 'delivered',
    this.dateLabel = '',
    this.note,
  });

  factory FaxModel.fromJson(Map<String, dynamic> j) => FaxModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        recipientName: (j['recipientName'] ?? 'IRS Office').toString(),
        faxNumber: (j['faxNumber'] ?? '').toString(),
        documentName: (j['documentName'] ?? '').toString(),
        status: (j['status'] ?? 'delivered').toString(),
        dateLabel: (j['dateLabel'] ?? j['createdAt'] ?? '').toString(),
        note: j['note'] as String?,
      );
}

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

  factory ArticleModel.fromJson(Map<String, dynamic> j) => ArticleModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        title: (j['title'] ?? '').toString(),
        category: (j['categoryName'] ?? j['category'] ?? 'Tax Basics').toString(),
        readTime: (j['readTime'] ?? '7 min read').toString(),
        summary: (j['summary'] ?? j['excerpt'] ?? '').toString(),
        content: (j['content'] ?? j['body'] ?? '').toString(),
        imageUrl: j['imageUrl'] as String? ?? j['coverImage'] as String?,
        isSaved: j['isSaved'] == true,
      );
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

  factory FaqItemModel.fromJson(Map<String, dynamic> j) => FaqItemModel(
        id: (j['id'] ?? j['_id'] ?? '').toString(),
        question: (j['question'] ?? '').toString(),
        answer: (j['answer'] ?? '').toString(),
        category: (j['categoryName'] ?? j['category'] ?? 'General').toString(),
      );
}
