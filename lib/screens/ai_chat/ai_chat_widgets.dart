import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


/// Plus Jakarta Sans is the design's primary typeface.
TextStyle pjs({
  double? size,
  FontWeight? weight,
  Color? color,
  double? height,
  double? letterSpacing,
}) {
  return GoogleFonts.plusJakartaSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

TextStyle inter({
  double? size,
  FontWeight? weight,
  Color? color,
  double? height,
  double? letterSpacing,
}) {
  return GoogleFonts.inter(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

TextStyle manrope({
  double? size,
  FontWeight? weight,
  Color? color,
  double? height,
  double? letterSpacing,
}) {
  return GoogleFonts.manrope(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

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

/// Rounded suggestion chip shown above the composer.
class PromptChip extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onTap;

  const PromptChip({
    super.key,
    required this.text,
    this.icon,
    this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
            BoxShadow(
              color: const Color(0xFF00478F).withValues(alpha: 0.08),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: iconColor ?? const Color(0xFF334155)),
              const SizedBox(width: 6),
            ],
            Text(
              text,
              style: pjs(
                size: 12,
                weight: FontWeight.w600,
                color: const Color(0xFF334155),
                height: 18 / 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The dark floating composer used across the AI chat screens.
class ChatComposer extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback? onSend;
  final VoidCallback? onMic;
  final VoidCallback? onAttach;
  final ValueChanged<String>? onChanged;
  final bool showAttach;
  final String hintText;

  const ChatComposer({
    super.key,
    required this.controller,
    this.onSend,
    this.onMic,
    this.onAttach,
    this.onChanged,
    this.showAttach = false,
    this.hintText = 'Type your question...',
  });

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
    widget.onChanged?.call(widget.controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final hasText = widget.controller.text.trim().isNotEmpty;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 21),
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      decoration: BoxDecoration(
        color: const Color(0xFF181A1F),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, right: 4, top: 2),
            child: Row(
              children: [
                Text(
                  'Ask anything',
                  style: pjs(
                    size: 11,
                    weight: FontWeight.w400,
                    color: const Color(0xFF9CA3AF),
                    height: 16 / 11,
                  ),
                ),
                const Spacer(),
                Container(
                  height: 19,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF252830),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFBBF24).withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '1 Credit/Message',
                        style: pjs(
                          size: 10,
                          weight: FontWeight.w500,
                          color: const Color(0xFFFCD34D),
                          height: 15 / 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              if (widget.showAttach)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: _RoundIconButton(
                    icon: Icons.attach_file_rounded,
                    background: const Color(0xFF262930),
                    iconColor: const Color(0xFFD1D5DB),
                    onTap: widget.onAttach,
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  onSubmitted: (_) => widget.onSend?.call(),
                  style: pjs(
                    size: 14,
                    weight: FontWeight.w400,
                    color: Colors.white,
                    height: 20 / 14,
                  ),
                  cursorColor: Colors.white,
                  decoration: InputDecoration.collapsed(
                    hintText: widget.hintText,
                    hintStyle: pjs(
                      size: 14,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                      height: 20 / 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _RoundIconButton(
                icon: Icons.mic_none_rounded,
                background: const Color(0xFF262930),
                iconColor: const Color(0xFFD1D5DB),
                onTap: widget.onMic,
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: widget.onSend,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: hasText ? Colors.white : const Color(0xFF3A3D45),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: hasText ? const Color(0xFF0F172A) : Colors.white70,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final Color background;
  final Color iconColor;
  final VoidCallback? onTap;

  const _RoundIconButton({
    required this.icon,
    required this.background,
    required this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: Icon(icon, size: 17, color: iconColor),
      ),
    );
  }
}

/// Circular translucent header button (back, close, history...).
class AiCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color background;
  final Color iconColor;

  const AiCircleButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 36,
    this.background = Colors.white,
    this.iconColor = const Color(0xFF9CA3AF),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: background,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Icon(icon, size: size * 0.45, color: iconColor),
      ),
    );
  }
}

/// Standard header: leading circle button, centered logo/title, trailing action.
class AiChatHeader extends StatelessWidget {
  final Widget? leading;
  final Widget? center;
  final Widget? trailing;
  final double horizontalPadding;

  const AiChatHeader({
    super.key,
    this.leading,
    this.center,
    this.trailing,
    this.horizontalPadding = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: SizedBox(
        height: 41,
        child: Row(
          children: [
            SizedBox(width: 40, child: leading),
            Expanded(child: Center(child: center)),
            SizedBox(width: 40, child: trailing),
          ],
        ),
      ),
    );
  }
}
