import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/models/question.dart';

class AITutorBottomSheet extends StatefulWidget {
  final Question question;
  final int? selectedOption;
  final bool isCorrect;

  const AITutorBottomSheet({
    super.key,
    required this.question,
    required this.selectedOption,
    required this.isCorrect,
  });

  @override
  State<AITutorBottomSheet> createState() => _AITutorBottomSheetState();
}

class _TutorMessage {
  final String text;
  final bool isUser;
  final Question? similarQuestion; // If this message represents a generated similar question
  int? userChoice; // User's choice for similar question
  bool? isChoiceCorrect; // Selected option status

  _TutorMessage({
    required this.text,
    required this.isUser,
    this.similarQuestion,
  });
}

class _AITutorBottomSheetState extends State<AITutorBottomSheet> {
  final List<_TutorMessage> _messages = [];
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  bool _isContextExpanded = false;

  @override
  void initState() {
    super.initState();
    _addInitialGreeting();
  }

  void _addInitialGreeting() {
    final optionText = widget.selectedOption != null
        ? widget.question.options[widget.selectedOption!]
        : "no option";
    final correctText = widget.question.options[widget.question.correctOption];

    String greeting = "";
    if (widget.isCorrect) {
      greeting = "Excellent job selecting **$optionText**! That is correct. Would you like to explore alternative shortcuts or discuss the core pattern behind this question?";
    } else {
      greeting = "I see you selected **$optionText**. The correct answer is **$correctText**. Let's break this down step-by-step. What part of the calculation or concept felt tricky?";
    }

    setState(() {
      _messages.add(_TutorMessage(text: greeting, isUser: false));
    });
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    _chatController.clear();

    setState(() {
      _messages.add(_TutorMessage(text: text, isUser: true));
      _isLoading = true;
    });
    _scrollToBottom();

    try {
      final reply = await _callOpenAIChat(text);
      if (mounted) {
        setState(() {
          _messages.add(_TutorMessage(text: reply, isUser: false));
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _messages.add(_TutorMessage(
            text: "My connection timed out. Please try asking again! (Error: $e)",
            isUser: false,
          ));
          _isLoading = false;
        });
      }
    }
    _scrollToBottom();
  }

  Future<String> _callOpenAIChat(String userQuery) async {
    final apiKey = dotenv.env['OPENAI_API_KEY'];
    if (apiKey == null || apiKey.isEmpty || apiKey == 'none') {
      return "OpenAI API Key is missing in .env configuration. Please add it to start chatting!";
    }

    final client = HttpClient();
    try {
      final request = await client.postUrl(Uri.parse('https://api.openai.com/v1/chat/completions'));
      request.headers.set('Content-Type', 'application/json');
      request.headers.set('Authorization', 'Bearer $apiKey');

      // Construct messages list for conversational memory
      final chatHistory = <Map<String, String>>[];
      
      // Inject system context
      chatHistory.add({
        'role': 'system',
        'content': '''You are an elite Socratic Prep Tutor for exams like SSC CGL and Bank PO.
You are helping a student review a question they just answered.
The question is: "${widget.question.questionText}"
The options are: ${widget.question.options.toString()}
The correct option is: ${widget.question.options[widget.question.correctOption]}
The user selected: ${widget.selectedOption != null ? widget.question.options[widget.selectedOption!] : "No selection"}
The student answered ${widget.isCorrect ? "CORRECTLY" : "INCORRECTLY"}.
Original explanation: "${widget.question.explanation ?? ''}"

Guidelines:
1. Be encouraging, concise, and focused.
2. Guide them Socrates-style by asking prompting questions instead of just giving answers.
3. Keep answers under 120 words.
4. Format math steps clearly using line breaks.'''
      });

      // Add recent messages (limit history to keep context clean)
      final startIdx = _messages.length > 8 ? _messages.length - 8 : 0;
      for (int i = startIdx; i < _messages.length; i++) {
        final msg = _messages[i];
        if (msg.similarQuestion == null) {
          chatHistory.add({
            'role': msg.isUser ? 'user' : 'assistant',
            'content': msg.text,
          });
        }
      }

      // Add current query
      chatHistory.add({
        'role': 'user',
        'content': userQuery,
      });

      final body = {
        'model': 'gpt-4o-mini',
        'messages': chatHistory,
        'temperature': 0.7,
      };

      request.write(jsonEncode(body));
      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();
      final json = jsonDecode(responseBody) as Map<String, dynamic>;
      
      if (json.containsKey('choices') && json['choices'].isNotEmpty) {
        return json['choices'][0]['message']['content'].toString().trim();
      }
      return "Sorry, I received an invalid response.";
    } finally {
      client.close();
    }
  }

  Future<void> _generateSimilarQuestion() async {
    setState(() {
      _isLoading = true;
    });
    _scrollToBottom();

    final apiKey = dotenv.env['OPENAI_API_KEY'];
    if (apiKey == null || apiKey.isEmpty || apiKey == 'none') {
      setState(() {
        _messages.add(_TutorMessage(
          text: "OpenAI API Key is missing. Cannot generate similar question.",
          isUser: false,
        ));
        _isLoading = false;
      });
      return;
    }

    final client = HttpClient();
    try {
      final request = await client.postUrl(Uri.parse('https://api.openai.com/v1/chat/completions'));
      request.headers.set('Content-Type', 'application/json');
      request.headers.set('Authorization', 'Bearer $apiKey');

      final prompt = '''You are a question generator. Based on this question:
Question: "${widget.question.questionText}"
Options: ${widget.question.options.toString()}
Correct option index: ${widget.question.correctOption}

Generate a new, similar question testing the exact same concept/formula but with different numbers or story context.
Response MUST be a single, valid JSON object with EXACTLY these fields:
{
  "questionText": "...",
  "options": ["Option A", "Option B", "Option C", "Option D"],
  "correctOption": 0,
  "explanation": "..."
}
Do not wrap in markdown or anything else. Just the raw JSON.''';

      final body = {
        'model': 'gpt-4o-mini',
        'messages': [
          {'role': 'user', 'content': prompt}
        ],
        'temperature': 0.8,
      };

      request.write(jsonEncode(body));
      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();
      final responseJson = jsonDecode(responseBody) as Map<String, dynamic>;

      if (responseJson.containsKey('choices') && responseJson['choices'].isNotEmpty) {
        String content = responseJson['choices'][0]['message']['content'].toString().trim();
        
        // Clean markdown formatting if present
        if (content.startsWith('```')) {
          content = content.replaceAll(RegExp(r'^```(json)?\n'), '');
          content = content.replaceAll(RegExp(r'\n```$'), '');
        }

        final parsed = jsonDecode(content) as Map<String, dynamic>;
        final newQuestion = Question(
          id: 'temp_similar_${DateTime.now().millisecondsSinceEpoch}',
          topicId: widget.question.topicId,
          questionText: parsed['questionText'],
          options: List<String>.from(parsed['options']),
          correctOption: parsed['correctOption'],
          explanation: parsed['explanation'],
          difficulty: widget.question.difficulty,
        );

        if (mounted) {
          setState(() {
            _messages.add(_TutorMessage(
              text: "Here is a fresh challenge testing the same concept. Try solving this!",
              isUser: false,
              similarQuestion: newQuestion,
            ));
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _messages.add(_TutorMessage(
            text: "Failed to generate similar question: $e",
            isUser: false,
          ));
          _isLoading = false;
        });
      }
    }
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
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Container(
      height: MediaQuery.of(context).size.height * 0.82,
      margin: EdgeInsets.only(bottom: viewInsets.bottom),
      decoration: BoxDecoration(
        color: c.bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(R.card)),
        border: Border.all(color: c.line, width: 1),
      ),
      child: Column(
        children: [
          // Drag Handle bar
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(R.card)),
              border: Border(bottom: BorderSide(color: c.line)),
            ),
            child: Row(
              children: [
                Icon(Icons.auto_awesome, color: c.accent, size: 18),
                const SizedBox(width: 8),
                Text(
                  'Interactive AI Tutor',
                  style: TextStyle(
                    color: c.ink,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                const Spacer(),
                // Generate Similar Question button
                TextButton.icon(
                  onPressed: _isLoading ? null : _generateSimilarQuestion,
                  icon: const Icon(Icons.extension_outlined, size: 15),
                  label: const Text('Try Similar', style: TextStyle(fontSize: 12)),
                  style: TextButton.styleFrom(
                    foregroundColor: c.accent,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, color: c.ink3, size: 20),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),

          // Context Header (Question review summary)
          _buildContextHeader(),

          // Chat Window Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(Gap.pad),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  return _buildTypingIndicator();
                }
                final msg = _messages[index];
                if (msg.similarQuestion != null) {
                  return _buildSimilarQuestionBlock(msg);
                }
                return _buildChatBubble(msg);
              },
            ),
          ),

          // Chat Input Area
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildContextHeader() {
    final c = context.prep;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: c.surface2,
        border: Border(bottom: BorderSide(color: c.line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            dense: true,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Reviewing Question Context',
                  style: TextStyle(color: c.ink2, fontWeight: FontWeight.bold, fontSize: 11),
                ),
                Text(
                  'ID: ${widget.question.id.length > 8 ? widget.question.id.substring(0, 8) : widget.question.id}',
                  style: TextStyle(color: c.ink3.withValues(alpha: 0.5), fontSize: 10, fontFamily: 'Courier'),
                ),
              ],
            ),
            subtitle: Text(
              widget.question.questionText,
              maxLines: _isContextExpanded ? 10 : 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: c.ink, fontSize: 13, height: 1.3),
            ),
            trailing: Icon(
              _isContextExpanded ? Icons.expand_less : Icons.expand_more,
              color: c.ink3,
            ),
            onTap: () {
              setState(() {
                _isContextExpanded = !_isContextExpanded;
              });
            },
          ),
          if (_isContextExpanded) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    'Correct option: ${widget.question.options[widget.question.correctOption]}',
                    style: TextStyle(color: c.good, fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                  if (widget.selectedOption != null && !widget.isCorrect) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Your selection: ${widget.question.options[widget.selectedOption!]}',
                      style: TextStyle(color: c.warn, fontWeight: FontWeight.w700, fontSize: 12),
                    ),
                  ],
                  if (widget.question.explanation != null) ...[
                    const SizedBox(height: 8),
                    Divider(color: c.line, height: 1),
                    const SizedBox(height: 8),
                    Text(
                      'Default Explanation:',
                      style: TextStyle(color: c.ink2, fontWeight: FontWeight.bold, fontSize: 11),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.question.explanation!,
                      style: TextStyle(color: c.ink, fontSize: 13, height: 1.45),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildChatBubble(_TutorMessage msg) {
    final c = context.prep;
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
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
            width: 1,
          ),
        ),
        child: Text(
          msg.text,
          style: TextStyle(
            color: msg.isUser ? Colors.white : c.ink,
            fontSize: 13.5,
            height: 1.4,
            fontWeight: msg.isUser ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildSimilarQuestionBlock(_TutorMessage msg) {
    final c = context.prep;
    final q = msg.similarQuestion!;
    final isChecked = msg.userChoice != null;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(R.card),
        border: Border.all(color: c.accent.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.psychology_outlined, color: c.accent, size: 20),
              const SizedBox(width: 8),
              Text(
                'SIMILAR DRILL CHALLENGE',
                style: TextStyle(
                  color: c.accent,
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            q.questionText,
            style: TextStyle(color: c.ink, fontSize: 14.5, fontWeight: FontWeight.bold, height: 1.35),
          ),
          const SizedBox(height: 16),
          ...List.generate(q.options.length, (idx) {
            final optionText = q.options[idx];
            final isSelected = msg.userChoice == idx;
            final isCorrectOpt = idx == q.correctOption;

            Color tileBorder = c.line;
            Color tileBg = Colors.transparent;
            Color textCol = c.ink;

            if (isSelected) {
              if (isChecked) {
                if (msg.isChoiceCorrect == true) {
                  tileBorder = c.good;
                  tileBg = c.goodWeak;
                  textCol = c.good;
                } else {
                  tileBorder = c.warn;
                  tileBg = c.warnWeak;
                  textCol = c.warn;
                }
              } else {
                tileBorder = c.accent;
                tileBg = c.accentWeak;
              }
            } else if (isChecked && isCorrectOpt) {
              tileBorder = c.good;
              tileBg = c.goodWeak;
              textCol = c.good;
            }

            return GestureDetector(
              onTap: isChecked
                  ? null
                  : () {
                      setState(() {
                        msg.userChoice = idx;
                      });
                    },
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: tileBg,
                  borderRadius: BorderRadius.circular(R.sm),
                  border: Border.all(color: tileBorder, width: isSelected ? 2 : 1),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        optionText,
                        style: TextStyle(color: textCol, fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                    if (isChecked && isCorrectOpt)
                      Icon(Icons.check_circle, color: c.good, size: 16)
                    else if (isChecked && isSelected && msg.isChoiceCorrect == false)
                      Icon(Icons.cancel, color: c.warn, size: 16),
                  ],
                ),
              ),
            );
          }),
          if (msg.userChoice != null && !isChecked) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 38,
              child: FilledButton(
                onPressed: () {
                  setState(() {
                    msg.isChoiceCorrect = msg.userChoice == q.correctOption;
                  });
                },
                style: FilledButton.styleFrom(
                  backgroundColor: c.accent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                ),
                child: const Text('SUBMIT DRILL', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
          if (isChecked) ...[
            const SizedBox(height: 12),
            Divider(color: c.line),
            const SizedBox(height: 8),
            Text(
              msg.isChoiceCorrect == true ? '🎉 Correct! Well done.' : '❌ Not quite. Keep learning!',
              style: TextStyle(
                color: msg.isChoiceCorrect == true ? c.good : c.warn,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            if (q.explanation != null) ...[
              const SizedBox(height: 6),
              Text(
                q.explanation!,
                style: TextStyle(color: c.ink2, fontSize: 12.5, height: 1.4),
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    final c = context.prep;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.line),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(strokeWidth: 2, color: c.accent),
            ),
            const SizedBox(width: 8),
            Text(
              'Tutor thinking...',
              style: TextStyle(color: c.accent, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    final c = context.prep;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _chatController,
              style: TextStyle(color: c.ink, fontSize: 13.5),
              onSubmitted: _sendMessage,
              decoration: InputDecoration(
                hintText: 'Ask the tutor how to solve or clear a doubt...',
                hintStyle: TextStyle(color: c.ink3, fontSize: 13),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: c.bg,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => _sendMessage(_chatController.text),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
              child: const Icon(Icons.arrow_upward, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}
