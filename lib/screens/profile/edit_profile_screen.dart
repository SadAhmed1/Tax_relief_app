import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/edit_profile_parts.dart';
import 'edit_profile_screen_controller.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditProfileScreenController>(
      init: EditProfileScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 12, 28, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(child: AppLogo(width: 123, height: 41)),
                    const SizedBox(height: 36),
                    Center(
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: c.pickAvatar,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFFFFD541),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.4),
                                    width: 4,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.face_retouching_natural_rounded,
                                  size: 40,
                                  color: Color(0xFF1A1C1E),
                                ),
                              ),
                              Positioned(
                                right: -2,
                                bottom: 0,
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.1),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_outlined,
                                    size: 13,
                                    color: Color(0xFF168DB3),
                                  ),
                                ),
                              ),
                            ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Thabo Nkosi',
                            style: pjs(
                              size: 20,
                              weight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'thabo.nkosi@email.com',
                            style: pjs(
                              size: 14,
                              weight: FontWeight.w400,
                              color: const Color(0xFF737885),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    EditProfilePillField(
                      label: 'Full Name',
                      hint: 'Enter Your Full Name',
                      controller: c.name,
                    ),
                    const SizedBox(height: 16),
                    EditProfilePillField(
                      label: 'Email Address',
                      hint: 'Enter Your Email',
                      controller: c.email,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Phone number',
                      style: pjs(
                        size: 12,
                        weight: FontWeight.w500,
                        color: const Color(0xFF6C7278),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 93,
                          height: 46,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(33),
                            border: Border.all(color: const Color(0xFFEDF1F3)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: c.countryCode,
                              isExpanded: true,
                              icon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 18,
                                color: Color(0xFF5B3F44),
                              ),
                              style: pjs(
                                size: 15,
                                weight: FontWeight.w400,
                                color: const Color(0xFF1C1B1B),
                              ),
                              items: const ['+1', '+44', '+61']
                                  .map(
                                    (code) => DropdownMenuItem(
                                      value: code,
                                      child: Text(code),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) c.run(() => c.countryCode = v);
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: EditProfilePillField.raw(
                            hint: '202 555 0147',
                            controller: c.phone,
                            keyboardType: TextInputType.phone,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      text: 'Save Changes',
                      isLoading: c.isLoading,
                      onPressed: () => c.save(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
