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

  factory DocumentModel.fromJson(Map<String, dynamic> j) {
    final rawSize = j['sizeLabel'] ?? j['fileSize'] ?? j['size'];
    String sizeStr = 'PDF';
    if (rawSize is num) {
      sizeStr = rawSize >= 1048576
          ? '${(rawSize / 1048576).toStringAsFixed(1)} MB'
          : rawSize >= 1024
              ? '${(rawSize / 1024).round()} KB'
              : '$rawSize B';
    } else if (rawSize != null && rawSize.toString().isNotEmpty) {
      sizeStr = rawSize.toString();
    }
    return DocumentModel(
      id: (j['id'] ?? j['_id'] ?? '').toString(),
      name: (j['name'] ?? j['title'] ?? 'Document').toString(),
      category: (j['category'] ?? 'other').toString(),
      sizeLabel: sizeStr,
      dateLabel: (j['dateLabel'] ?? j['createdAt'] ?? '').toString(),
      mimeType: (j['mimeType'] ?? j['mime']) as String?,
    );
  }
}

class IrsFormModel {
  final String id;
  final String code;
  final String title;
  final String category;
  final String description;
  final String? fileUrl;
  final bool isSaved;

  const IrsFormModel({
    required this.id,
    required this.code,
    required this.title,
    this.category = 'popular',
    this.description = '',
    this.fileUrl,
    this.isSaved = false,
  });

  factory IrsFormModel.fromJson(Map<String, dynamic> j) {
    final rawCode =
        (j['code'] ?? j['formNumber'] ?? j['name'] ?? 'Form 1040').toString();
    final shortCode =
        rawCode.replaceFirst(RegExp(r'^Form\s+', caseSensitive: false), '');
    final pages = j['pages'];
    final hasPages = pages != null;
    final meta = hasPages
        ? 'PDF · $pages pages'
        : (j['category'] ??
                (j['categories'] is List &&
                        (j['categories'] as List).isNotEmpty
                    ? (j['categories'] as List).first
                    : 'popular'))
            .toString();
    return IrsFormModel(
      id: (j['id'] ?? j['_id'] ?? '').toString(),
      code: shortCode,
      title: hasPages ? rawCode : (j['title'] ?? rawCode).toString(),
      category: meta,
      description: hasPages
          ? (j['title'] ?? j['description'] ?? '').toString()
          : (j['description'] ?? '').toString(),
      fileUrl: j['fileUrl'] as String?,
      isSaved: j['saved'] == true,
    );
  }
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
