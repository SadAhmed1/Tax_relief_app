import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class PrivacySectionLabel extends StatelessWidget {
  final String text;
  const PrivacySectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: pjs(
        size: 11.5,
        weight: FontWeight.w600,
        color: const Color(0xFF6B7280),
        letterSpacing: 0.8,
      ),
    );
  }
}

class PrivacyToggleRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const PrivacyToggleRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: pjs(
                      size: 14.5,
                      weight: FontWeight.w600,
                      color: const Color(0xFF111827)),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: pjs(
                      size: 12,
                      color: const Color(0xFF6B7280),
                      height: 17 / 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          CupertinoSwitch(
            value: value,
            activeTrackColor: const Color(0xFF0E7490),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class PrivacyActionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const PrivacyActionRow({
    super.key,
    required this.icon,
    required this.label,
    this.color = const Color(0xFF111827),
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, size: 19, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: pjs(size: 14.5, weight: FontWeight.w500, color: color),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 19,
              color: Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }
}

class DeleteWarningBox extends StatelessWidget {
  const DeleteWarningBox({super.key});

  static const _bullets = [
    'Your profile and login',
    'All AI chat history',
    'Saved and uploaded documents',
    'Fax history and saved articles',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(
                    color: Color(0xFFFEE2E2), shape: BoxShape.circle),
                child: const Icon(Icons.warning_amber_rounded,
                    size: 20, color: Color(0xFFDC2626)),
              ),
              const SizedBox(width: 12),
              Text('This can’t be undone',
                  style: pjs(
                      size: 16,
                      weight: FontWeight.w700,
                      color: const Color(0xFFDC2626))),
            ],
          ),
          const SizedBox(height: 12),
          Text('Deleting your account permanently removes:',
              style: pjs(size: 13.5, color: const Color(0xFF4B5563))),
          const SizedBox(height: 10),
          for (final b in _bullets) ...[
            Row(
              children: [
                const Icon(Icons.cancel_outlined,
                    size: 17, color: Color(0xFFDC2626)),
                const SizedBox(width: 8),
                Expanded(
                    child: Text(b,
                        style: pjs(
                            size: 13.5, color: const Color(0xFF1F2937)))),
              ],
            ),
            const SizedBox(height: 6),
          ],
        ],
      ),
    );
  }
}
