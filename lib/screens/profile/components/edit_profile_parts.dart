import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class EditProfilePillField extends StatelessWidget {
  final String? label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const EditProfilePillField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
  });

  const EditProfilePillField.raw({
    super.key,
    required this.hint,
    required this.controller,
    this.keyboardType,
  }) : label = null;

  @override
  Widget build(BuildContext context) {
    final field = Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(33),
        border: Border.all(color: const Color(0xFFEDF1F3)),
      ),
      alignment: Alignment.centerLeft,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: pjs(size: 14, color: const Color(0xFF1C1B1B)),
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.zero,
          hintText: hint,
          hintStyle: pjs(size: 14, color: const Color(0xFFA2A2A2)),
        ),
      ),
    );
    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label!,
          style: pjs(
            size: 12,
            weight: FontWeight.w500,
            color: const Color(0xFF6C7278),
          ),
        ),
        const SizedBox(height: 4),
        field,
      ],
    );
  }
}
