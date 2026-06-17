import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

class AIAssistantScreen extends StatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  bool _isTyping = false;
  final List<_ChatMessage> _messages = [
    _ChatMessage(
      text: "Greetings! I am your AI Socratic Preparation Coach. I continuously analyze your active testing matrices to prescribe customized formula strategies and conceptual frameworks. How may I accelerate your mastery today?",
      isUser: false,
    ),
  ];

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _submitMessage(String query) {
    if (query.trim().isEmpty) return;

    final userText = query.trim();
    _inputController.clear();

    setState(() {
      _messages.add(_ChatMessage(text: userText, isUser: true));
      _isTyping = true;
    });

    _scrollToBottom();

    // Replicate realistic cognitive delay processing
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;

      String reply = "";
      bool appendDrill = false;
      final lower = userText.toLowerCase();

      if (lower.contains("efficiency") || lower.contains("work")) {
        reply = "Splendid question! The Efficiency Strategy parameterizes absolute runtime constraints where Total Work = (Individual Efficiency × Execution Time). By defining global output units as the Least Common Multiple (LCM) of standalone day intervals, complex combined division tasks resolve instantaneously. Shall we launch an active calculation loop on this principle?";
        appendDrill = true;
      } else if (lower.contains("syllogism") || lower.contains("deductive")) {
        reply = "In deductive syllogisms, absolute validity depends entirely on overlapping universal boundaries. A 'Some A are B' condition guarantees symmetric overlap, while 'All A are B' locks directional containment. Avoid assuming reverse directional containment unless explicitly qualified by negative exclusion matrices.";
        appendDrill = true;
      } else if (lower.contains("drill") || lower.contains("practice") || lower.contains("stream")) {
        reply = "Executing customized diagnostic parameter loop... I have synthesized an elite set of dynamic challenge items calibrated perfectly against your active historical weakness nodes.";
        appendDrill = true;
      } else {
        reply = "I have logged your conceptual clarification parameters. To securely cement this rule set into your memory baseline, I highly recommend running an interactive review cycle across the associated root testing tracks.";
        appendDrill = true;
      }

      setState(() {
        _isTyping = false;
        _messages.add(_ChatMessage(text: reply, isUser: false, hasDrillLaunch: appendDrill));
      });

      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;

    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: c.accentWeak, shape: BoxShape.circle),
              child: Icon(Icons.auto_awesome, color: c.accent, size: 16),
            ),
            const SizedBox(width: 10),
            Text(
              'Socratic Coach Companion',
              style: TextStyle(color: c.ink, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: c.ink),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Pre-configured Action Pills Tray
          Container(
            padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 8),
            decoration: BoxDecoration(
              color: c.surface2,
              border: Border(bottom: BorderSide(color: c.line)),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Text(
                    'Quick Prompts:',
                    style: TextStyle(color: c.ink2, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 10),
                  _buildPromptPill("Explain Efficiency Method"),
                  _buildPromptPill("Deductive Syllogism Rules"),
                  _buildPromptPill("Stream Practice Task"),
                ],
              ),
            ),
          ),

          // Streamed Interactive Message Loop
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(Gap.pad),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  return _buildTypingIndicator();
                }
                final msg = _messages[index];
                return _buildChatBubble(msg);
              },
            ),
          ),

          // Tactile Text Submission Area
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildPromptPill(String title) {
    final c = context.prep;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        backgroundColor: c.accentWeak,
        side: BorderSide(color: c.accent.withOpacity(0.3)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        label: Text(
          title,
          style: TextStyle(color: c.accent, fontSize: 11, fontWeight: FontWeight.bold),
        ),
        onPressed: () => _submitMessage(title),
      ),
    );
  }

  Widget _buildChatBubble(_ChatMessage msg) {
    final c = context.prep;
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
        margin: const EdgeInsets.only(bottom: Gap.gap),
        child: Column(
          crossAxisAlignment: msg.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: msg.isUser ? c.accent : c.surface,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(msg.isUser ? 16 : 4),
                  bottomRight: Radius.circular(msg.isUser ? 4 : 16),
                ),
                border: Border.all(color: msg.isUser ? Colors.transparent : c.line),
              ),
              child: Text(
                msg.text,
                style: TextStyle(
                  color: msg.isUser ? Colors.white : c.ink, 
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ),
            if (msg.hasDrillLaunch) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: GlassCard(
                  padding: const EdgeInsets.all(12),
                  borderColor: c.accent,
                  onTap: () {
                    // Hand off smoothly straight to custom practice runtime loops
                    context.push(
                      '/practice/active', 
                      extra: Topic(
                        id: 'ai_prescribed_sprint',
                        name: 'AI Custom Socratic Drill (Mixed)',
                        subject: 'AI Coach Assignment',
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.rocket_launch, color: c.accent, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        '🚀 LAUNCH TARGETED DRILL',
                        style: TextStyle(
                          color: c.accent,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    final c = context.prep;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: Gap.gap),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.line),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Text(
              'Synthesizing framework',
              style: TextStyle(color: c.accent, fontSize: 11, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 4),
            const _DotAnimation(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    final c = context.prep;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 12),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _inputController,
                style: TextStyle(color: c.ink, fontSize: 13),
                onSubmitted: _submitMessage,
                decoration: InputDecoration(
                  hintText: 'Pose a strategy parameter or numerical doubt...',
                  hintStyle: TextStyle(color: c.ink3, fontSize: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: c.bg,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () => _submitMessage(_inputController.text),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
                child: const Icon(Icons.arrow_upward, color: Colors.white, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;
  final bool hasDrillLaunch;

  _ChatMessage({required this.text, required this.isUser, this.hasDrillLaunch = false});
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
    final c = context.prep;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Text(
          '...',
          style: TextStyle(color: c.accent, fontSize: 12, fontWeight: FontWeight.bold),
        );
      },
    );
  }
}
