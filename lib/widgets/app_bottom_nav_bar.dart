import 'package:flutter/material.dart';

/// Floating bottom navigation with an elevated center AI Chat FAB.
///
/// Matches the Figma design: a 376×69 white pill (radius 28) with a 52×52
/// teal FAB that protrudes above the bar.
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const AppBottomNavBar({
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  static const double _barHeight = 69;
  static const double _fabSize = 52;
  static const double _overlap = 25;

  static const Color _active = Color(0xFF168DB3);
  static const Color _inactive = Color(0xFFA3A3A3);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(32, 0, 32, 8),
      child: SizedBox(
        height: _barHeight + (_fabSize - _overlap),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: _barHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFFFAF5FF)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _buildNavItem(Icons.home_outlined, Icons.home, 'Home', 0),
                  _buildNavItem(Icons.receipt_long_outlined,
                      Icons.receipt_long, 'Tax Services', 1),
                  const SizedBox(width: _fabSize + 4),
                  _buildNavItem(Icons.description_outlined, Icons.description,
                      'Documents', 3),
                  _buildNavItem(
                      Icons.person_outline, Icons.person, 'Account', 4),
                ],
              ),
            ),
            Positioned(
              top: 0,
              child: _buildCenterFab(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
      IconData icon, IconData activeIcon, String label, int index) {
    final isSelected = currentIndex == index;
    final color = isSelected ? _active : _inactive;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap?.call(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(isSelected ? activeIcon : icon, size: 20, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: color,
                height: 16 / 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterFab() {
    return GestureDetector(
      onTap: () => onTap?.call(2),
      child: Container(
        width: _fabSize,
        height: _fabSize,
        decoration: BoxDecoration(
          color: const Color(0xFF0D0E1A),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0D0E1A).withValues(alpha: 0.35),
              blurRadius: 22,
              offset: const Offset(0, 9),
            ),
          ],
        ),
        child: const Icon(
          Icons.chat_bubble_outline_rounded,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }
}
