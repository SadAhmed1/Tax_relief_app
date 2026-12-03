import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class SupportTopicDropdown extends StatelessWidget {
  final String value;
  final List<String> topics;
  final ValueChanged<String?> onChanged;

  const SupportTopicDropdown({
    super.key,
    required this.value,
    required this.topics,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20,
            color: Color(0xFF94A3B8),
          ),
          style: pjs(size: 14, color: const Color(0xFF0F172A)),
          items: topics
              .map((t) => DropdownMenuItem(value: t, child: Text(t)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class SupportEmailField extends StatelessWidget {
  final TextEditingController controller;

  const SupportEmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.mail_outline_rounded,
            size: 18,
            color: Color(0xFF94A3B8),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.emailAddress,
              style: pjs(size: 14, color: const Color(0xFF0F172A)),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AttachScreenshotButton extends StatelessWidget {
  const AttachScreenshotButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF6FCFE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF39D1EC)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.cloud_upload_outlined,
            size: 18,
            color: Color(0xFF168DB3),
          ),
          const SizedBox(width: 10),
          Text(
            'Attach a screenshot (optional)',
            style: pjs(
              size: 13,
              weight: FontWeight.w500,
              color: const Color(0xFF0B5B75),
            ),
          ),
        ],
      ),
    );
  }
}

class SupportInfoCard extends StatelessWidget {
  const SupportInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.mail_outline_rounded,
                size: 16,
                color: Color(0xFF168DB3),
              ),
              const SizedBox(width: 10),
              Text(
                'support@taxreliefgpt.com',
                style: pjs(
                  size: 13,
                  weight: FontWeight.w500,
                  color: const Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.access_time_rounded,
                size: 16,
                color: Color(0xFF168DB3),
              ),
              const SizedBox(width: 10),
              Text(
                'Mon–Fri, 9 AM – 6 PM ET',
                style: pjs(
                  size: 13,
                  weight: FontWeight.w500,
                  color: const Color(0xFF0F172A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
