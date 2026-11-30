import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/ui_kit.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/nearby_offices_parts.dart';
import 'nearby_offices_screen_controller.dart';

class NearbyOfficesScreen extends StatelessWidget {
  const NearbyOfficesScreen({super.key});

  static const _offices = [
    (
      'IRS Taxpayer Assistance Center',
      '1111 Constitution Ave NW, Washington, DC 20224',
      '2.5 mi',
      'assets/images/figma/c3f79499-irs-taxpayer-assistance-center-building.jpg',
    ),
    (
      'IRS Local Office',
      '1200 Pennsylvania Ave NW, Washington, DC 20004',
      '3.8 mi',
      'assets/images/figma/45de783a-irs-local-office-building.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NearbyOfficesScreenController>(
      init: NearbyOfficesScreenController(),
      builder: (c) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/figma/9bc1055c-map.png',
                  fit: BoxFit.cover,
                ),
              ),
              const Positioned(left: 110, top: 190, child: NearbyOrangePin()),
              const Positioned(right: 88, top: 150, child: NearbyOrangePin()),
              const Positioned(right: 120, top: 320, child: NearbyOrangePin()),
              const Positioned(left: 170, top: 270, child: NearbyUserPulsePin()),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: Colors.white.withValues(alpha: 0.8),
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
                      child: Row(
                        children: [
                          CircularBackButton(
                            backgroundColor: Colors.white,
                            iconColor: const Color(0xFF1C1917),
                            onPressed: () => Get.back(),
                          ),
                          Expanded(
                            child: Text(
                              'Nearby IRS Offices',
                              textAlign: TextAlign.center,
                              style: pjs(
                                size: 17,
                                weight: FontWeight.w600,
                                color: const Color(0xFF0F172A),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => showInfoSnack(
                              context,
                              'Showing 3 IRS offices near you.',
                            ),
                            icon: const Icon(
                              Icons.ios_share_rounded,
                              size: 20,
                              color: Color(0xFF334155),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  color: Colors.white,
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '3 Results Near You',
                            style: pjs(
                              size: 17,
                              weight: FontWeight.w700,
                              color: const Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 12),
                          for (int i = 0; i < _offices.length; i++) ...[
                            NearbyOfficeResultCard(
                              name: _offices[i].$1,
                              address: _offices[i].$2,
                              distance: _offices[i].$3,
                              imageAsset: _offices[i].$4,
                              selected: c.selected == i,
                              onTap: () => c.run(() => c.selected = i),
                            ),
                            if (i < _offices.length - 1)
                              const SizedBox(height: 12),
                          ],
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () => showInfoSnack(
                              context,
                              'Opening ${_offices[c.selected].$1} on map…',
                            ),
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                color: const Color(0xFFDCF4F5),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xFFC1EAED),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.map_outlined,
                                    size: 18,
                                    color: Color(0xFF06696D),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'View on Map',
                                    style: pjs(
                                      size: 15,
                                      weight: FontWeight.w600,
                                      color: const Color(0xFF06696D),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
