import 'package:flutter/material.dart';

import 'ai_text_styles.dart';

/// White pill showing the remaining AI credits, e.g. `🪙 234`.
class CreditPill extends StatelessWidget {
  final int credits;
  final bool compact;

  const CreditPill({super.key, this.credits = 234, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: compact ? 28 : 32,
      padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(9999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: compact ? 14 : 16,
            height: compact ? 14 : 16,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFFBBF24), Color(0xFFFDE047)],
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.attach_money_rounded,
              size: compact ? 9 : 11,
              color: const Color(0xFF78350F),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '$credits',
            style: pjs(
              size: compact ? 11 : 13,
              weight: FontWeight.w700,
              color: const Color(0xFF1E293B),
              height: 20 / 13,
              letterSpacing: -0.32,
            ),
          ),
        ],
      ),
    );
  }
}

/// The gradient orb used as the AI assistant avatar.
class AiAvatar extends StatelessWidget {
  final double size;

  const AiAvatar({super.key, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.35, -0.4),
          radius: 0.95,
          colors: [Color(0xFFB7A6FF), Color(0xFF7C5CFF), Color(0xFF5B3FD6)],
          stops: [0.0, 0.55, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C5CFF).withValues(alpha: 0.35),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Align(
        alignment: const Alignment(-0.35, -0.4),
        child: Container(
          width: size * 0.28,
          height: size * 0.28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.75),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.6),
                blurRadius: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
