import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
      text:
          "Hi! I'm your study coach. Ask me to explain a concept, suggest what to study next, or plan your revision.",
      isUser: false,
    ),
  ];

  // Practice context sent with each message so advice is personalised
  Map<String, dynamic> _coachContext = {};
  Map<String, dynamic>? _weakestTopic;

  @override
  void initState() {
    super.initState();
    _loadContext();
  }

  Future<void> _loadContext() async {
    final service = context.read<SupabaseService>();
    try {
      final results = await Future.wait([
        service.getDetailedAnalytics(),
        service.getDashboardStats(),
        service.getProfile(),
      ]);
      final analytics = results[0] as Map<String, dynamic>;
      final stats = results[1] as Map<String, dynamic>;
      final profile = results[2] as dynamic;
      final List<dynamic> weak = analytics['weakTopics'] ?? [];
      final int solved = (stats['solved'] as num?)?.toInt() ?? 0;
      if (!mounted) return;
      setState(() {
        _weakestTopic = weak.isNotEmpty
            ? Map<String, dynamic>.from(weak.first)
            : null;
        _coachContext = {
          'targetExam': profile?.targetExam,
          'accuracyPct': solved > 0
              ? double.tryParse(stats['accuracy'].toString())
              : null,
          'weakTopics': weak.take(5).map((t) => t['name'].toString()).toList(),
        };
      });
    } catch (e) {
      debugPrint('AI coach: could not load practice context: $e');
    }
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _submitMessage(String query) async {
    if (query.trim().isEmpty || _isTyping) return;

    final userText = query.trim();
    _inputController.clear();

    // Prior turns (excluding the opening greeting) for conversational memory
    final history = _messages
        .skip(1)
        .map(
          (m) => {'role': m.isUser ? 'user' : 'assistant', 'content': m.text},
        )
        .toList();

    setState(() {
      _messages.add(_ChatMessage(text: userText, isUser: true));
      _isTyping = true;
    });
    _scrollToBottom();

    String reply;
    bool showDrill = false;
    try {
      final response = await Supabase.instance.client.functions.invoke(
        'ai-tutor',
        body: {
          'mode': 'coach',
          'message': userText,
          'history': history.length > 8
              ? history.sublist(history.length - 8)
              : history,
          'context': _coachContext,
        },
      );
      reply =
          (response.data as Map<String, dynamic>)['reply']?.toString() ??
          "Sorry, I didn't get a proper response. Please try again.";
      showDrill = _weakestTopic != null;
    } catch (e) {
      debugPrint('AI coach error: $e');
      reply =
          "I couldn't reach the coach right now. Check your connection and try again.";
    }

    if (!mounted) return;
    setState(() {
      _isTyping = false;
      _messages.add(
        _ChatMessage(text: reply, isUser: false, hasDrillLaunch: showDrill),
      );
    });
    _scrollToBottom();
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
              decoration: BoxDecoration(
                color: c.accentWeak,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.auto_awesome, color: c.accent, size: 16),
            ),
            const SizedBox(width: 10),
            Text(
              'Study Coach',
              style: TextStyle(
                color: c.ink,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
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
            padding: const EdgeInsets.symmetric(
              horizontal: Gap.pad,
              vertical: 8,
            ),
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
                    style: TextStyle(
                      color: c.ink2,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 10),
                  _buildPromptPill("What should I study today?"),
                  _buildPromptPill(
                    "Explain the efficiency method for Time & Work",
                  ),
                  _buildPromptPill("Plan my next 7 days of revision"),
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
          style: TextStyle(
            color: c.accent,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
        onPressed: _isTyping ? null : () => _submitMessage(title),
      ),
    );
  }

  Widget _buildChatBubble(_ChatMessage msg) {
    final c = context.prep;
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: (MediaQuery.of(context).size.width * 0.82).clamp(
            0.0,
            550.0,
          ),
        ),
        margin: const EdgeInsets.only(bottom: Gap.gap),
        child: Column(
          crossAxisAlignment: msg.isUser
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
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
                border: Border.all(
                  color: msg.isUser ? Colors.transparent : c.line,
                ),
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
                    final t = _weakestTopic!;
                    context.push(
                      '/practice/concepts',
                      extra: Topic(
                        id: t['id'].toString(),
                        name: t['name'].toString(),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.rocket_launch, color: c.accent, size: 16),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'PRACTISE ${_weakestTopic?['name'] ?? ''}'
                              .toUpperCase(),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: c.accent,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1,
                          ),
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

  Widget _buildInputArea() {
    final c = context.prep;
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(Gap.pad, 8, 8, 8),
        decoration: BoxDecoration(
          color: c.surface,
          border: Border(top: BorderSide(color: c.line)),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _inputController,
                style: TextStyle(color: c.ink, fontSize: 14),
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                onSubmitted: _submitMessage,
                decoration: InputDecoration(
                  hintText: 'Ask about a concept, strategy or plan…',
                  hintStyle: TextStyle(color: c.ink3, fontSize: 13),
                  border: InputBorder.none,
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.send_rounded,
                color: _isTyping ? c.ink3 : c.accent,
              ),
              onPressed: _isTyping
                  ? null
                  : () => _submitMessage(_inputController.text),
            ),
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
              decoration: BoxDecoration(
                color: c.accent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Thinking',
              style: TextStyle(
                color: c.accent,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            const _DotAnimation(),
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

  _ChatMessage({
    required this.text,
    required this.isUser,
    this.hasDrillLaunch = false,
  });
}

class _DotAnimation extends StatefulWidget {
  const _DotAnimation();

  @override
  State<_DotAnimation> createState() => _DotAnimationState();
}

class _DotAnimationState extends State<_DotAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();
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
          style: TextStyle(
            color: c.accent,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        );
      },
    );
  }
}
