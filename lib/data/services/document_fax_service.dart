import '../api_client.dart';
import '../models/content_models.dart';

class DocumentFaxService {
  DocumentFaxService._();
  static final _api = ApiClient.instance;

  static Future<List<String>> documentCategories() async {
    final res = await _api.get('/documents/categories');
    final list = res.data is List ? res.data as List : const [];
    return list.map((e) {
      if (e is Map<String, dynamic>) {
        return (e['label'] ?? e['name'] ?? e['key'] ?? '').toString();
      }
      return e.toString();
    }).where((e) => e.isNotEmpty).toList();
  }

  static Future<List<DocumentModel>> listDocuments({
    String? category,
    String? search,
    bool recent = false,
  }) async {
    final res = await _api.get('/documents', query: {
      'page': 1,
      'limit': 20,
      if (category != null && category.isNotEmpty) 'category': category,
      if (search != null && search.isNotEmpty) 'search': search,
      if (recent) 'recent': '1',
    });
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(DocumentModel.fromJson)
        .toList();
  }

  static Future<DocumentModel> uploadDocument({
    required String filePath,
    required String name,
    String category = 'other',
  }) async {
    final res = await _api.multipart(
      'POST',
      '/documents',
      fields: {'category': category, 'name': name},
      fileField: 'file',
      filePath: filePath,
    );
    return DocumentModel.fromJson(
      res.data is Map<String, dynamic>
          ? res.data as Map<String, dynamic>
          : <String, dynamic>{},
    );
  }

  static Future<void> renameDocument(
    String id, {
    required String name,
    String? category,
  }) =>
      _api.patch('/documents/$id', body: {
        'name': name,
        'category': ?category,
      });

  static Future<void> replaceEditedPdf(
    String id, {
    required List<int> bytes,
    required String filename,
    bool asCopy = false,
  }) =>
      _api.multipart(
        'PUT',
        '/documents/$id/file',
        fields: {'asCopy': asCopy.toString()},
        fileField: 'file',
        fileBytes: bytes,
        fileName: filename,
      );

  static Future<void> deleteDocument(String id) => _api.delete('/documents/$id');

  static Future<List<IrsFormModel>> listForms({
    String? category,
    String? search,
  }) async {
    final res = await _api.get('/forms', query: {
      if (category != null && category.isNotEmpty) 'category': category,
      if (search != null && search.isNotEmpty) 'search': search,
    });
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(IrsFormModel.fromJson)
        .toList();
  }

  static Future<void> saveFormToDocuments(String formId, {String category = 'other'}) =>
      _api.post('/forms/$formId/save', body: {'category': category});

  static Future<FaxModel> sendFax({
    required String documentId,
    required String recipientName,
    required String faxNumber,
    String? note,
  }) async {
    final res = await _api.post('/faxes', body: {
      'documentId': documentId,
      'recipientName': recipientName,
      'faxNumber': faxNumber,
      if (note != null && note.isNotEmpty) 'note': note,
    });
    return FaxModel.fromJson(
      res.data is Map<String, dynamic>
          ? res.data as Map<String, dynamic>
          : <String, dynamic>{},
    );
  }

  static Future<List<FaxModel>> listFaxes({String status = 'all'}) async {
    final res = await _api.get('/faxes', query: {
      'status': status,
      'page': 1,
      'limit': 20,
    });
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(FaxModel.fromJson)
        .toList();
  }

  static Future<void> retryFax(String faxId, {String? faxNumber}) =>
      _api.post('/faxes/$faxId/retry', body: {
        if (faxNumber != null && faxNumber.isNotEmpty) 'faxNumber': faxNumber,
      });
}
