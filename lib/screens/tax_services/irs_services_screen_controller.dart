import 'package:get/get.dart';

import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';

class IrsServicesController extends GetxController {
  String website = 'https://www.irs.gov';
  List<(String, String, String)> lines = const [
    ('Individuals', '800-829-1040', 'Mon–Fri, 7 AM – 7 PM local time'),
    ('Businesses', '800-829-4933', 'Mon–Fri, 7 AM – 7 PM local time'),
    ('Refund hotline', '800-829-1954', '24/7 automated'),
  ];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) _load();
  }

  Future<void> _load() async {
    try {
      final data = await ContentService.getIrsInfo();
      if (data['website'] is String && (data['website'] as String).isNotEmpty) {
        website = data['website'] as String;
      }
      if (data['phones'] is List && (data['phones'] as List).isNotEmpty) {
        lines = (data['phones'] as List)
            .whereType<Map<String, dynamic>>()
            .map((p) => (
                  (p['label'] ?? 'Support').toString(),
                  (p['number'] ?? '800-829-1040').toString(),
                  (p['hours'] ?? '').toString(),
                ))
            .toList();
      }
      update();
    } catch (_) {}
  }
}
