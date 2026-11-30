import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_buttons.dart';
import 'sky_gradient_background.dart';
import 'ui_text.dart';

/// A sky-gradient page with a standard section header and optional trailing
/// action. Used by the services, documents, fax, subscription and profile
/// sections so every screen shares the same rhythm.
class SectionScaffold extends StatelessWidget {
  final String title;
  final Widget? action;
  final Widget child;
  final bool scrollable;
  final EdgeInsets contentPadding;
  final Widget? bottomNavigationBar;

  const SectionScaffold({
    super.key,
    required this.title,
    required this.child,
    this.action,
    this.scrollable = true,
    this.contentPadding = const EdgeInsets.fromLTRB(18, 0, 18, 24),
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          bottom: bottomNavigationBar == null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    CircularBackButton(
                      backgroundColor: Colors.white.withValues(alpha: 0.78),
                      iconColor: const Color(0xFF111827),
                      onPressed: () => Get.back(),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: uiText(
                          size: 22,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827),
                          height: 28 / 22,
                        ),
                      ),
                    ),
                    action ?? const SizedBox.shrink(),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: scrollable
                    ? ListView(
                        padding: contentPadding,
                        children: [child],
                      )
                    : Padding(
                        padding: contentPadding,
                        child: child,
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
