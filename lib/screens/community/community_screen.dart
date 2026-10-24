import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// The Community tab (M6.9): the forum, filtered by tag. A post about a card
/// shows "On the card: … → open", which opens that card's topic in the feed.
/// With [cardId], it's that card's thread ("Discuss" on a card).
class CommunityScreen extends StatefulWidget {
  final String? cardId;
  final String? cardTitle;
  const CommunityScreen({super.key, this.cardId, this.cardTitle});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  static const _tags = ['All', 'General', 'Study tips', 'Doubt', 'News'];
  String _tag = 'All';
  List<Map<String, dynamic>>? _posts;
  bool _offline = false;

  bool get _thread => widget.cardId != null;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final posts = await context.read<SupabaseService>().getForumPosts(
          tag: _thread || _tag == 'All' ? null : _tag,
          cardId: widget.cardId,
        );
    if (!mounted) return;
    setState(() {
      _offline = posts == null;
      _posts = posts ?? const [];
    });
  }

  Future<void> _newPost() async {
    await context.push('/forum/create',
        extra: _thread ? <String, String>{'id': widget.cardId!, 'title': widget.cardTitle ?? 'this card'} : null);
    _load();
  }

  String _ago(String? iso) {
    final t = DateTime.tryParse(iso ?? '');
    if (t == null) return '';
    final d = DateTime.now().difference(t);
    if (d.inMinutes < 60) return '${d.inMinutes.clamp(1, 59)}m';
    if (d.inHours < 24) return '${d.inHours}h';
    return '${d.inDays}d';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final posts = _posts;
    return Scaffold(
      backgroundColor: c.bg,
      floatingActionButton: FloatingActionButton(
        onPressed: _newPost,
        backgroundColor: c.accent,
        foregroundColor: c.onAccent,
        tooltip: _thread ? 'Start a discussion' : 'New post',
        child: const Icon(Icons.add_rounded, size: 28),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _load,
          color: c.ink,
          child: ListView(
            padding: const EdgeInsets.only(bottom: 96),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 18, 4),
                child: Row(children: [
                  if (Navigator.of(context).canPop())
                    IconButton(
                      icon: Icon(Icons.arrow_back_rounded, color: c.ink),
                      tooltip: 'Back',
                      onPressed: () => Navigator.of(context).pop(),
                    )
                  else
                    const SizedBox(width: 10),
                  Expanded(
                    child: Text(_thread ? 'About this card' : 'Community',
                        style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -0.5, color: c.ink)),
                  ),
                ]),
              ),
              if (_thread)
                Padding(
                  padding: const EdgeInsets.fromLTRB(Gap.pad, 0, Gap.pad, 12),
                  child: Text(widget.cardTitle ?? '', style: TextStyle(fontSize: 16, height: 1.35, color: c.ink2)),
                )
              else
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 6),
                    children: [
                      for (final t in _tags)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(t),
                            selected: _tag == t,
                            showCheckmark: false,
                            onSelected: (_) {
                              setState(() {
                                _tag = t;
                                _posts = null;
                              });
                              _load();
                            },
                            labelStyle: TextStyle(fontWeight: FontWeight.w700, color: _tag == t ? c.onAccent : c.ink2),
                            selectedColor: c.accent,
                            backgroundColor: c.bg,
                            side: BorderSide(color: _tag == t ? c.accent : c.line),
                            shape: const StadiumBorder(),
                          ),
                        ),
                    ],
                  ),
                ),
              if (posts == null)
                Padding(padding: const EdgeInsets.all(40), child: const MedhaLoader())
              else if (_offline)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(children: [
                    Text("Can't reach Community right now. Posts load when you're back online.",
                        textAlign: TextAlign.center, style: TextStyle(fontSize: 15, color: c.ink2)),
                    const SizedBox(height: 14),
                    OutlinedButton(
                      onPressed: () {
                        setState(() => _posts = null);
                        _load();
                      },
                      child: const Text('Try again'),
                    ),
                  ]),
                )
              else if (posts.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    _thread ? 'No one has asked about this card yet. Start the discussion with +.' : 'No posts here yet.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: c.ink2),
                  ),
                )
              else
                for (final p in posts) _post(context, p),
            ],
          ),
        ),
      ),
    );
  }

  Widget _post(BuildContext context, Map<String, dynamic> p) {
    final c = context.prep;
    final name = ((p['profiles'] as Map?)?['full_name'] as String?)?.trim();
    final author = name == null || name.isEmpty ? 'Learner' : name;
    final card = p['card'] as Map?;
    final topic = card?['topics'] as Map?;
    return InkWell(
      onTap: () => context.push('/forum/post', extra: p).then((_) => _load()),
      child: Container(
        padding: const EdgeInsets.fromLTRB(Gap.pad, 14, Gap.pad, 14),
        decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: c.surface2,
                child: Text(author[0].toUpperCase(), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(author, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5, color: c.ink)),
                  Text(_ago(p['created_at'] as String?), style: TextStyle(fontSize: 12.5, color: c.ink2)),
                ]),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: c.surface2, borderRadius: BorderRadius.circular(99)),
                child: Text((p['tag'] as String?) ?? 'General',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: c.ink2)),
              ),
            ]),
            const SizedBox(height: 8),
            Text((p['title'] as String?) ?? '', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: c.ink)),
            const SizedBox(height: 4),
            Text((p['content'] as String?) ?? '',
                maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 15, height: 1.4, color: c.ink)),
            if (card != null && !_thread) ...[
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => context.push('/topic',
                    extra: TopicFeed(FeedTopic(id: card['topic_id'] as String, name: (topic?['name'] as String?) ?? '', subject: ''))),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 40),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  side: BorderSide(color: c.line),
                  backgroundColor: c.surface,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                ),
                child: Text.rich(
                  TextSpan(children: [
                    TextSpan(text: 'On the card: ${card['title']} '),
                    TextSpan(text: '→ open', style: TextStyle(color: c.ink2, fontWeight: FontWeight.w500)),
                  ]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: c.ink),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Row(children: [
              Icon(Icons.arrow_upward_rounded, size: 16, color: c.ink2),
              const SizedBox(width: 4),
              Text('${p['upvote_count'] ?? 0}', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink2)),
              const SizedBox(width: 18),
              Icon(Icons.chat_bubble_outline_rounded, size: 15, color: c.ink2),
              const SizedBox(width: 4),
              Text('${p['comment_count'] ?? 0}', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink2)),
            ]),
          ],
        ),
      ),
    );
  }
}
