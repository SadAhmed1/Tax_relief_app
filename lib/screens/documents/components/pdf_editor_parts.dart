import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class PdfSelectedTextBox extends StatelessWidget {
  final String text;

  const PdfSelectedTextBox({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFE6F8FC).withValues(alpha: 0.6),
            border: Border.all(color: const Color(0xFF168DB3), width: 1.5),
          ),
          child: Text(
            text,
            style: pjs(
              size: 13,
              weight: FontWeight.w600,
              color: const Color(0xFF0B5B75),
            ),
          ),
        ),
        for (final pos in const [
          Offset(-4, -4),
        ])
          Positioned(left: pos.dx, top: pos.dy, child: const _HandleDot()),
        const Positioned(right: -4, top: -4, child: _HandleDot()),
        const Positioned(left: -4, bottom: -4, child: _HandleDot()),
        const Positioned(right: -4, bottom: -4, child: _HandleDot()),
      ],
    );
  }
}

class _HandleDot extends StatelessWidget {
  const _HandleDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: const Color(0xFF168DB3), width: 1.5),
      ),
    );
  }
}

class PdfSignaturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0B5B75)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(4, size.height * 0.72)
      ..quadraticBezierTo(16, 4, 24, size.height * 0.72)
      ..quadraticBezierTo(34, size.height * 0.92, 46, size.height * 0.32)
      ..quadraticBezierTo(56, 4, 68, size.height * 0.72)
      ..quadraticBezierTo(82, size.height * 0.92, 96, size.height * 0.42)
      ..quadraticBezierTo(106, size.height * 0.25, 114, size.height * 0.56);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PdfEditorToolbar extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onSelect;

  const PdfEditorToolbar({
    super.key,
    required this.activeIndex,
    required this.onSelect,
  });

  static const _tools = [
    (Icons.text_fields_rounded, 'Text'),
    (Icons.highlight_rounded, 'Highlight'),
    (Icons.draw_outlined, 'Sign'),
    (Icons.undo_rounded, 'Undo'),
    (Icons.share_outlined, 'Share'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (int i = 0; i < _tools.length; i++)
            GestureDetector(
              onTap: () => onSelect(i),
              child: SizedBox(
                width: 56,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: activeIndex == i
                            ? const Color(0xFF168DB3)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        _tools[i].$1,
                        size: 20,
                        color: activeIndex == i
                            ? Colors.white
                            : const Color(0xFF334155),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _tools[i].$2,
                      style: pjs(
                        size: 11,
                        weight: activeIndex == i
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: activeIndex == i
                            ? const Color(0xFF168DB3)
                            : const Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
