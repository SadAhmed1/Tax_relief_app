import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'add_fax_details_screen_controller.dart';

class AddFaxDetailsScreen extends StatelessWidget {
  const AddFaxDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddFaxDetailsScreenController>(
      init: AddFaxDetailsScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
                children: [
                  Row(
                    children: [
                      CircularBackButton(onPressed: () => Get.back()),
                      const SizedBox(width: 16),
                      Text(
                        'Add Fax Details',
                        style: pjs(
                          size: 18,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  _ReqLabel(text: 'Recipient Name'),
                  const SizedBox(height: 8),
                  _PillField(
                    controller: c.name,
                    hint: 'e.g. IRS Tax Center',
                  ),
                  const SizedBox(height: 16),
                  _ReqLabel(text: 'Fax Number'),
                  const SizedBox(height: 8),
                  _PillField(
                    controller: c.number,
                    hint: 'e.g. 1-855-215-1627',
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDFF1F8),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Color(0xFF168DB3),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            'i',
                            style: pjs(
                              size: 12,
                              weight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Make sure the fax number is correct. You can add a note (optional) if needed.',
                            style: pjs(
                              size: 12.5,
                              weight: FontWeight.w400,
                              color: const Color(0xFF334155),
                              height: 18 / 12.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Additional Note (Optional)',
                    style: pjs(
                      size: 13.5,
                      weight: FontWeight.w600,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 112,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: TextField(
                      controller: c.subject,
                      maxLines: null,
                      style: pjs(size: 14, color: const Color(0xFF111827)),
                      decoration: InputDecoration.collapsed(
                        hintText: 'e.g. For tax return processing...',
                        hintStyle: pjs(
                          size: 14,
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    text: 'Send FAX',
                    isLoading: c.isLoading,
                    onPressed: () => c.submitFax(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ReqLabel extends StatelessWidget {
  final String text;
  const _ReqLabel({required this.text});

  @override
  Widget build(BuildContext context) => RichText(
        text: TextSpan(
          style: pjs(size: 13.5, weight: FontWeight.w600, color: const Color(0xFF111827)),
          children: [
            TextSpan(text: '$text '),
            const TextSpan(text: '*', style: TextStyle(color: Color(0xFFEF4444))),
          ],
        ),
      );
}

class _PillField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;

  const _PillField({required this.controller, required this.hint, this.keyboardType});

  @override
  Widget build(BuildContext context) => Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            style: pjs(size: 14.5, color: const Color(0xFF111827)),
            decoration: InputDecoration.collapsed(
              hintText: hint,
              hintStyle: pjs(size: 14.5, color: const Color(0xFF9CA3AF)),
            ),
          ),
        ),
      );
}
