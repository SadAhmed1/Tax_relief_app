import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';

class StateItem {
  final String code;
  final String name;
  final String agency;
  final String subtitle;
  final String phone;
  final String website;
  final String address;
  final String hours;

  const StateItem({
    required this.code,
    required this.name,
    this.agency = 'Department of Revenue',
    this.subtitle = 'State income tax',
    this.phone = '(800) 852-5711',
    this.website = 'ftb.ca.gov',
    this.address = 'PO Box 942840, Sacramento, CA 94240',
    this.hours = 'Mon–Fri, 8 AM – 5 PM PT',
  });
}

class StateAgencySelectScreenController extends GetxController {
  String query = 'Ca';
  String selected = 'California';
  List<StateItem> states = _defaultStates;

  static StateItem lookup(String stateName) => _defaultStates.firstWhere(
        (s) => s.name == stateName,
        orElse: () => StateItem(code: 'CA', name: stateName),
      );

  static const _defaultStates = [
    StateItem(
      code: 'CA',
      name: 'California',
      agency: 'Franchise Tax Board',
      subtitle: 'State of California · Income tax',
      phone: '(800) 852-5711',
      website: 'ftb.ca.gov',
      address: 'PO Box 942840, Sacramento, CA 94240',
      hours: 'Mon–Fri, 8 AM – 5 PM PT',
    ),
    StateItem(code: 'NC', name: 'North Carolina', agency: 'NC Dept of Revenue', website: 'ncdor.gov'),
    StateItem(code: 'SC', name: 'South Carolina', agency: 'SC Dept of Revenue', website: 'dor.sc.gov'),
    StateItem(code: 'AL', name: 'Alabama', agency: 'AL Dept of Revenue', website: 'revenue.alabama.gov'),
    StateItem(code: 'AK', name: 'Alaska', agency: 'AK Dept of Revenue', website: 'tax.alaska.gov'),
    StateItem(code: 'AZ', name: 'Arizona', agency: 'AZ Dept of Revenue', website: 'azdor.gov'),
    StateItem(code: 'AR', name: 'Arkansas', agency: 'AR Dept of Finance', website: 'dfa.arkansas.gov'),
    StateItem(code: 'CO', name: 'Colorado', agency: 'CO Dept of Revenue', website: 'tax.colorado.gov'),
    StateItem(code: 'FL', name: 'Florida', agency: 'FL Dept of Revenue', website: 'floridarevenue.com'),
    StateItem(code: 'NY', name: 'New York', agency: 'NY Dept of Taxation', website: 'tax.ny.gov'),
    StateItem(code: 'TX', name: 'Texas', agency: 'TX Comptroller', website: 'comptroller.texas.gov'),
  ];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadStates();
    }
  }

  Future<void> loadStates() async {
    try {
      final list = await ContentService.listStates();
      if (list.isNotEmpty) {
        states = list
            .map((m) {
              final code = (m['code'] ?? 'CA').toString();
              final name = (m['name'] ?? '').toString();
              final def = lookup(name);
              return StateItem(
                code: code,
                name: name,
                agency: (m['agencyName'] ?? m['agency'] ?? def.agency).toString(),
                subtitle: (m['subtitle'] ?? def.subtitle).toString(),
                phone: (m['phone'] ?? def.phone).toString(),
                website: (m['website'] ?? def.website).toString(),
                address: (m['address'] ?? def.address).toString(),
                hours: (m['hours'] ?? def.hours).toString(),
              );
            })
            .where((s) => s.name.isNotEmpty)
            .toList();
        update();
      }
    } catch (_) {}
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
