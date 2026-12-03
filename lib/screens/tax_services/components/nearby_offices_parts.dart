import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class NearbyOrangePin extends StatelessWidget {
  const NearbyOrangePin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: const Color(0xFFF56516),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: const Icon(Icons.location_on, size: 16, color: Colors.white),
    );
  }
}

class NearbyUserPulsePin extends StatelessWidget {
  const NearbyUserPulsePin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF3B82F6).withValues(alpha: 0.3),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Container(
        width: 14,
        height: 14,
        decoration: const BoxDecoration(
          color: Color(0xFF2563EB),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class NearbyOfficeResultCard extends StatelessWidget {
  final String name;
  final String address;
  final String distance;
  final String imageAsset;
  final bool selected;
  final VoidCallback onTap;

  const NearbyOfficeResultCard({
    super.key,
    required this.name,
    required this.address,
    required this.distance,
    required this.imageAsset,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? const Color(0xFF168DB3)
                : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageAsset,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w700,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: pjs(
                      size: 12,
                      weight: FontWeight.w400,
                      color: const Color(0xFF64748B),
                      height: 18 / 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        size: 14,
                        color: Color(0xFF06696D),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        distance,
                        style: pjs(
                          size: 12,
                          weight: FontWeight.w600,
                          color: const Color(0xFF06696D),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: Color(0xFFCBD5E1),
            ),
          ],
        ),
      ),
    );
  }
}
