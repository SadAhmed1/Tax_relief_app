import 'dart:async';

import 'package:flutter/material.dart';

import '../../widgets/app_logo.dart';
import '../../widgets/sky_gradient_background.dart';
import 'ai_chat_widgets.dart';

class ChatConversationScreen extends StatefulWidget {
  final String? initialMessage;

  const ChatConversationScreen({super.key, this.initialMessage});

  @override
  State<ChatConversationScreen> createState() => _ChatConversationScreenState();
}

enum _Sender { user, ai }

class _ChatMessage {
  final _Sender sender;
  final String text;
  final bool showStats;

  const _ChatMessage({
    required this.sender,
    required this.text,
    this.showStats = false,
  });
}

class _ChatConversationScreenState extends State<ChatConversationScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [];
  bool _thinking = false;
  Timer? _replyTimer;

  @override
  void initState() {
    super.initState();
    if (widget.initialMessage != null && widget.initialMessage!.isNotEmpty) {
      _messages.add(_ChatMessage(sender: _Sender.user, text: widget.initialMessage!));
      _thinking = true;
      _replyTimer = Timer(const Duration(milliseconds: 1100), _deliverReply);
    } else {
      _messages.addAll(const [
        _ChatMessage(
          sender: _Sender.user,
          text:
              'Can you explain how standard deductions and write-offs lower my taxable income?',
        ),
        _ChatMessage(
          sender: _Sender.ai,
          text:
              'Tax deductions directly reduce your **Adjusted Gross Income (AGI)**. If you make \$85,000 and claim the \$14,600 standard deduction, your taxable base drops to \$70,400, saving you thousands in higher tax brackets.',
          showStats: true,
        ),
        _ChatMessage(
          sender: _Sender.user,
          text: 'Give me a real-world example for mileage write-offs.',
        ),
      ]);
      _thinking = true;
      _replyTimer = Timer(const Duration(milliseconds: 1400), _deliverReply);
    }
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _deliverReply() {
    if (!mounted) return;
    setState(() {
      _thinking = false;
      _messages.add(const _ChatMessage(
        sender: _Sender.ai,
        text:
            'For 2024 the IRS standard mileage rate is 67¢ per mile. If you drove 5,000 miles for work, that is a **\$3,350 deduction** you can claim on Schedule C — as long as you keep a mileage log.',
      ));
    });
    _scrollToBottom();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    setState(() {
      _messages.add(_ChatMessage(sender: _Sender.user, text: text));
      _thinking = true;
    });
    _scrollToBottom();
    _replyTimer?.cancel();
    _replyTimer = Timer(const Duration(milliseconds: 1200), _deliverReply);
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              AiChatHeader(
                leading: AiCircleButton(
                  icon: Icons.arrow_back_rounded,
                  iconColor: const Color(0xFF111827),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                center: const AppLogo(width: 123, height: 41),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AiCircleButton(
                      icon: Icons.vertical_split_outlined,
                      size: 40,
                      iconColor: const Color(0xFF9CA3AF),
                      onTap: () {},
                    ),
                    const SizedBox(width: 8),
                    AiCircleButton(
                      icon: Icons.add_circle_outline_rounded,
                      size: 40,
                      iconColor: const Color(0xFF9CA3AF),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
                  itemCount: _messages.length + (_thinking ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= _messages.length) {
                      return const _ThinkingBubble();
                    }
                    return _MessageTile(message: _messages[index]);
                  },
                ),
              ),
              ChatComposer(
                controller: _controller,
                onSend: _send,
                onMic: () {},
                onAttach: () {},
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageTile extends StatelessWidget {
  final _ChatMessage message;

  const _MessageTile({required this.message});

  @override
  Widget build(BuildContext context) {
    if (message.sender == _Sender.user) {
      return _UserBubble(text: message.text);
    }
    return _AiBubble(message: message);
  }
}

class _UserBubble extends StatelessWidget {
  final String text;

  const _UserBubble({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18, left: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF2AB1D1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              text,
              style: pjs(
                size: 13.5,
                weight: FontWeight.w400,
                color: Colors.white,
                height: 21 / 13.5,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '9:41 AM',
                style: pjs(
                  size: 11,
                  weight: FontWeight.w400,
                  color: const Color(0xFF9CA3AF),
                  height: 16 / 11,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.done_all_rounded,
                  size: 14, color: Color(0xFF2AB1D1)),
            ],
          ),
        ],
      ),
    );
  }
}

class _AiBubble extends StatelessWidget {
  final _ChatMessage message;

  const _AiBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2, right: 10),
            child: AiAvatar(size: 26),
          ),
          Expanded(
            child: _AiCard(message: message),
          ),
        ],
      ),
    );
  }
}

class _AiCard extends StatelessWidget {
  final _ChatMessage message;

  const _AiCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _RichAnswer(text: message.text),
              if (message.showStats) ...[
                const SizedBox(height: 14),
                const _TaxBracketCard(),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: const [
            _AiActionIcon(Icons.copy_rounded),
            SizedBox(width: 26),
            _AiActionIcon(Icons.thumb_up_alt_outlined),
            SizedBox(width: 26),
            _AiActionIcon(Icons.thumb_down_alt_outlined),
            SizedBox(width: 26),
            _AiActionIcon(Icons.volume_up_outlined),
          ],
        ),
      ],
    );
  }
}

class _RichAnswer extends StatelessWidget {
  final String text;

  const _RichAnswer({required this.text});

  @override
  Widget build(BuildContext context) {
    final base = pjs(
      size: 13.5,
      weight: FontWeight.w400,
      color: const Color(0xFF1F2937),
      height: 22 / 13.5,
    );

    final spans = <TextSpan>[];
    final boldSplit = text.split('**');
    for (var i = 0; i < boldSplit.length; i++) {
      final isBold = i.isOdd;
      final chunk = boldSplit[i];
      final parts = chunk.split(r'$');
      for (var j = 0; j < parts.length; j++) {
        if (j == 0) {
          spans.add(TextSpan(
            text: parts[j],
            style: base.copyWith(
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            ),
          ));
        } else {
          spans.add(TextSpan(
            text: '\$${parts[j]}',
            style: base.copyWith(
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              color: const Color(0xFF1B9FC1),
            ),
          ));
        }
      }
    }

    return Text.rich(TextSpan(children: spans));
  }
}

class _AiActionIcon extends StatelessWidget {
  final IconData icon;

  const _AiActionIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: 18, color: const Color(0xFF9CA3AF));
  }
}

class _TaxBracketCard extends StatelessWidget {
  const _TaxBracketCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1C6E8C), Color(0xFF2E9FC0)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.only(top: 6),
                decoration: const BoxDecoration(
                  color: Color(0xFF34D399),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '2024 TAX BRACKET\nFLOW',
                style: pjs(
                  size: 11,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  height: 15 / 11,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Gross',
                        style: pjs(
                          size: 11,
                          weight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                      Text(
                        '\$85,000',
                        style: pjs(
                          size: 20,
                          weight: FontWeight.w700,
                          color: Colors.white,
                          height: 26 / 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Taxable Income',
                      style: pjs(
                        size: 11,
                        weight: FontWeight.w400,
                        color: const Color(0xFF8FE3C6),
                      ),
                    ),
                    Text(
                      '\$70,400',
                      style: pjs(
                        size: 20,
                        weight: FontWeight.w700,
                        color: Colors.white,
                        height: 26 / 20,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                'Standard Deduction applied',
                style: pjs(
                  size: 11,
                  weight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              const Spacer(),
              Text(
                '−\$14,600',
                style: pjs(
                  size: 12,
                  weight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThinkingBubble extends StatelessWidget {
  const _ThinkingBubble();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 10),
            child: AiAvatar(size: 26),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _Dot(color: Color(0xFF1BA3C4)),
                const SizedBox(width: 4),
                const _Dot(color: Color(0xFF8FD6E6)),
                const SizedBox(width: 4),
                const _Dot(color: Color(0xFFD6EEF4)),
                const SizedBox(width: 8),
                Text(
                  'Thinking...',
                  style: pjs(
                    size: 12,
                    weight: FontWeight.w600,
                    color: const Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;

  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
