import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class AIAssistantScreen extends StatelessWidget {
  const AIAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('AI Coach'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(DesignSystem.padding),
              children: [
                _buildChatBubble(
                  context,
                  'Hello! I am your AI Prep Coach. How can I help you today?',
                  false,
                ),
                _buildChatBubble(
                  context,
                  'I am struggling with Time and Work problems in Quant. Can you explain the efficiency method?',
                  true,
                ),
                _buildChatBubble(
                  context,
                  'Sure! The efficiency method treats work as (Efficiency × Time). If A does work in 10 days and B in 15, assume total work is 30 units (LCM). Efficiency of A = 3, B = 2. Together they do 5 units/day, so they take 30/5 = 6 days. Want some practice questions on this?',
                  false,
                ),
                _buildTypingIndicator(context),
              ],
            ),
          ),
          _buildInputArea(context),
        ],
      ),
    );
  }

  Widget _buildChatBubble(BuildContext context, String text, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        maxConstraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        margin: const EdgeInsets.only(bottom: DesignSystem.gap),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? DesignSystem.primary : Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(color: Colors.white, height: 1.4),
        ),
      ),
    );
  }

  Widget _buildTypingIndicator(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: DesignSystem.gap),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Coach is thinking', style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
            SizedBox(width: 4),
            _DotAnimation(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.padding),
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Ask a doubt or request strategy...',
                hintStyle: const TextStyle(color: DesignSystem.onSurfaceVariant),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.05),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: DesignSystem.gap),
          CircleAvatar(
            backgroundColor: DesignSystem.primary,
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _DotAnimation extends StatefulWidget {
  const _DotAnimation();

  @override
  State<_DotAnimation> createState() => _DotAnimationState();
}

class _DotAnimationState extends State<_DotAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return const Text('...', style: TextStyle(color: DesignSystem.onSurfaceVariant));
      },
    );
  }
}
