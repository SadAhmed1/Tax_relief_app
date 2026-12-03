import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/contact_support_parts.dart';
import 'help_screens_controller.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

  static const _topics = [
    'Fax not delivered',
    'Billing & subscription',
    'Documents & PDF editor',
    'General question',
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ContactSupportScreenController>(
      init: ContactSupportScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(28, 12, 28, 28),
                children: [
                  Row(
                    children: [
                      CircularBackButton(
                        backgroundColor: Colors.white,
                        iconColor: const Color(0xFF111827),
                        onPressed: () => Get.back(),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Text(
                          'Contact Support',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: inter(
                            size: 18,
                            weight: FontWeight.w600,
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'How can we help?',
                    style: pjs(
                      size: 22,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Send us a message and we’ll reply by email within 24 hours.',
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w400,
                      color: const Color(0xFF475569),
                      height: 20 / 14,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Topic',
                    style: pjs(
                      size: 13,
                      weight: FontWeight.w500,
                      color: const Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SupportTopicDropdown(
                    value: c.topic,
                    topics: _topics,
                    onChanged: (v) {
                      if (v != null) c.run(() => c.topic = v);
                    },
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Email',
                    style: pjs(
                      size: 13,
                      weight: FontWeight.w500,
                      color: const Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SupportEmailField(controller: c.email),
                  const SizedBox(height: 18),
                  Text(
                    'Message',
                    style: pjs(
                      size: 13,
                      weight: FontWeight.w500,
                      color: const Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 120,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFF168DB3),
                        width: 1.5,
                      ),
                    ),
                    child: TextField(
                      controller: c.message,
                      maxLines: null,
                      maxLength: 1000,
                      onChanged: (_) => c.update(),
                      style: pjs(
                        size: 14,
                        color: const Color(0xFF0F172A),
                        height: 21 / 14,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        counterText: '',
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '${c.message.text.length} / 1000',
                      style: pjs(
                        size: 11,
                        weight: FontWeight.w400,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  GestureDetector(
                    onTap: c.pickScreenshot,
                    child: const AttachScreenshotButton(),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: c.isLoading ? null : () => c.submit(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF18191E),
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ),
                      icon: const Icon(Icons.send_outlined, size: 16),
                      label: Text(
                        'Send Message',
                        style: pjs(
                          size: 14,
                          weight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const SupportInfoCard(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
