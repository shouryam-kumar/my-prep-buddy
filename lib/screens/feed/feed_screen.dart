import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:exam_prep_os/feed/feed_controller.dart';
import 'package:exam_prep_os/feed/feed_models.dart';
import 'package:exam_prep_os/feed/feed_samples.dart';
import 'package:exam_prep_os/feed/interests.dart';
import 'package:exam_prep_os/feed/read_tracker.dart';
import 'package:exam_prep_os/learn/revision_store.dart';
import 'package:exam_prep_os/screens/feed/feed_cards.dart';
import 'package:exam_prep_os/screens/feed/feed_picker.dart';
import 'package:exam_prep_os/screens/feed/feed_widgets.dart';
import 'package:exam_prep_os/screens/feed/interests_picker.dart';
import 'package:exam_prep_os/screens/feed/quiz_views.dart';
import 'package:exam_prep_os/services/app_startup.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// The new feed (M6.6): full-screen pages, one post each, never ending.
/// Related cards come together as bundles ("2 of 4").
class FeedScreen extends StatefulWidget {
  /// Show the fixed card samples instead of the real feed.
  final bool samples;
  /// What to show first (For you when null).
  final FeedSelection? initial;
  /// The owner's draft preview (hidden design page): draft bundles and card
  /// text, every level, nothing recorded.
  final bool preview;
  const FeedScreen({super.key, this.samples = false, this.initial, this.preview = false});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final _feed = widget.samples
      ? FeedController(samples: sampleBundles())
      : widget.preview
          ? FeedController(preview: true)
          // For you may have been started ahead, during onboarding.
          : (widget.initial == null ? FeedController.takePrepared() : null) ??
              (FeedController(interestsRepo: InterestsRepository())..selection = widget.initial ?? const ForYou());
  var _pager = PageController();
  final Set<String> _saved = {};
  int _current = 0;
  late final AnimationController _pop =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 700));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _feed.addListener(_changed);
    // Reads saved while offline go first.
    ReadTracker.instance.flush();
    (_feed.started ?? _feed.start()).then((_) {
      if (_feed.pages.isEmpty) return;
      _shown(0);
      final clock = AppStartup.toFirstCard;
      if (clock != null) {
        AppStartup.toFirstCard = null;
        debugPrint('First experience: first card ${(clock.elapsedMilliseconds / 1000).toStringAsFixed(1)} s after sign-in');
      }
    });
    RevisionStore.instance.all().then((all) {
      if (!mounted) return;
      setState(() => _saved.addAll([for (final e in all.entries) if (e.value.saved) e.key]));
    });
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  /// A page came on screen: start its 2-second read timer and maybe add runs.
  void _shown(int index) {
    if (index >= _feed.pages.length) return;
    // The preview records no reads (no XP, streak or progress from reviewing).
    if (!widget.preview) {
      ReadTracker.instance.pageShown(_feed.cardIdsOn(index), onRead: (id) => _feed.cardRead(index, id));
    }
    _feed.onPageShown(index);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) ReadTracker.instance.pause();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    ReadTracker.instance.pause();
    _feed.removeListener(_changed);
    _feed.dispose();
    _pager.dispose();
    _pop.dispose();
    super.dispose();
  }

  /// The card a page is about: what Save and Share act on (none for quiz,
  /// check and bridge pages).
  BundleCard? _cardOf(FeedPage p) => switch (p) {
        CardPage c => c.card,
        BundlePage b => b.bundle.cards.first,
        _ => null,
      };

  Future<void> _toggleSave(FeedPage p, {bool onlySave = false}) async {
    final id = _cardOf(p)?.id;
    if (id == null) return;
    final was = _saved.contains(id);
    if (was && onlySave) {
      _pop.forward(from: 0);
      return;
    }
    setState(() => was ? _saved.remove(id) : _saved.add(id));
    if (!was) _pop.forward(from: 0);
    await RevisionStore.instance.toggleSaved(id);
    _toast(was ? 'Removed from Saved' : 'Saved');
  }

  /// Opens the phone's share sheet with the card's question and answer.
  Future<void> _share(FeedPage p) async {
    final card = _cardOf(p);
    if (card == null) return;
    final box = context.findRenderObject() as RenderBox?;
    await SharePlus.instance.share(ShareParams(
      text: '${card.hook}\n\n${card.answer}\n\nFrom Medha',
      subject: card.hook,
      // iPad needs a point to anchor the share sheet to.
      sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
    ));
  }

  /// "Discuss": this card's thread in Community.
  void _discuss(BundleCard card) {
    if (widget.samples) {
      _toast('Sample cards have no thread');
      return;
    }
    context.push('/thread', extra: <String, String>{'id': card.id, 'title': card.hook});
  }

  /// "For you ▾": pick a subject, topic or Saved; the feed starts again from
  /// its first page.
  Future<void> _pick() async {
    final next = await showFeedPicker(context, subjects: _feed.subjects, current: _feed.selection);
    if (next == null || !mounted) return;
    final old = _pager;
    setState(() {
      _pager = PageController();
      _current = 0;
    });
    old.dispose();
    await _feed.select(next);
    if (_feed.pages.isNotEmpty) _shown(0);
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg), duration: const Duration(milliseconds: 1400)));
  }

  void _more(int index) {
    final c = context.prep;
    Widget row(String title, String sub, VoidCallback onTap) => ListTile(
          title: Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
          subtitle: Text(sub, style: TextStyle(color: c.ink2)),
          onTap: () {
            Navigator.of(context).pop();
            onTap();
          },
        );
    showModalBottomSheet(
      context: context,
      backgroundColor: c.surface,
      showDragHandle: true,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            row('Too easy', 'Three quick questions to move up a level', () {
              if (_feed.checkNow(index)) {
                _pager.animateToPage(index + 1, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
              } else {
                _toast('No quick quiz for this topic yet');
              }
            }),
            row('Skip this topic', 'Jump to the next topic in the feed', () {
              final to = _feed.skipTarget(index);
              if (to < _feed.pages.length) {
                _pager.animateToPage(to, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
              }
            }),
            row('Not interested', 'Stop showing this topic in For you', () async {
              final to = await _feed.hideTopic(index);
              _toast("Got it. This topic won't come up in For you.");
              if (to < _feed.pages.length) {
                _pager.animateToPage(to, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
              }
            }),
            row('Report a mistake', 'Something on this card is wrong', () => _toast("Thanks, we'll check this card.")),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final top = MediaQuery.paddingOf(context).top;
    return Scaffold(
      backgroundColor: c.bg,
      body: Stack(
        children: [
          MedhaBusy(
            busy: _feed.loading,
            builder: (context) {
              if (_feed.pages.isEmpty && _feed.selection is SavedCards) return const _NoSaved();
              if (_feed.pages.isEmpty) {
                return _Empty(onRetry: () => _feed.selection is ForYou ? _feed.start() : _feed.select(_feed.selection));
              }
              return PageView.builder(
                controller: _pager,
                scrollDirection: Axis.vertical,
                itemCount: _feed.pages.length,
                onPageChanged: (i) {
                  setState(() => _current = i);
                  _shown(i);
                },
                itemBuilder: (context, i) {
                  final page = _feed.pages[i];
                  final card = _cardOf(page);
                  // Quiz, check and bridge pages have no card actions.
                  if (card == null) {
                    return Padding(
                      padding: EdgeInsets.fromLTRB(Gap.pad, top + 60, Gap.pad, 16),
                      child: switch (page) {
                        QuizPage p => QuizView(page: p, answer: _feed.topics.answer),
                        CheckPage p => CheckView(page: p, answer: _feed.topics.answer, finish: (right) => _feed.finishCheck(i, p, right)),
                        BridgePage p => BridgeView(page: p),
                        InterestsPage _ => InterestsCard(all: _feed.interests, answer: _feed.setInterests),
                        DashPage p => DashOffer(page: p, used: _feed.dashUsed),
                        AdPage _ => const AdSlotView(),
                        _ => const SizedBox.shrink(),
                      },
                    );
                  }
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onDoubleTap: () => _toggleSave(page, onlySave: true),
                    onLongPress: () => _more(i),
                    child: Stack(
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(Gap.pad, top + 60, kRailWidth, 16),
                          child: switch (page) {
                            CardPage p => cardPageView(p, active: i == _current),
                            BundlePage p => bundlePageView(p, active: i == _current),
                            _ => const SizedBox.shrink(),
                          },
                        ),
                        Positioned(
                          right: 6,
                          bottom: 20,
                          child: FeedRail(
                            saved: _saved.contains(card.id),
                            onDiscuss: () => _discuss(card),
                            onShare: () => _share(page),
                            onSave: () => _toggleSave(page),
                            onMore: () => _more(i),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
          // Top bar: "For you ▾" (the picker comes in M6.7) and light/dark.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(8, top + 4, 12, 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.7, 1],
                  colors: [c.bg, c.bg.withValues(alpha: 0)],
                ),
              ),
              child: Row(
                children: [
                  if (Navigator.of(context).canPop())
                    IconButton(
                      icon: Icon(Icons.arrow_back_rounded, color: c.ink),
                      tooltip: 'Back',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: widget.samples ? null : _pick,
                        style: TextButton.styleFrom(foregroundColor: c.ink),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                _feed.selection.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink),
                              ),
                            ),
                            Icon(Icons.keyboard_arrow_down_rounded, color: c.ink),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (widget.preview)
                    Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: c.warnWeak, borderRadius: BorderRadius.circular(99)),
                      child: Text('DRAFTS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.8, color: c.warn)),
                    ),
                  const SizedBox(width: 8),
                  _ModeButton(),
                ],
              ),
            ),
          ),
          // Bookmark pop for double-tap save.
          IgnorePointer(
            child: Center(
              child: AnimatedBuilder(
                animation: _pop,
                builder: (_, _) {
                  final t = _pop.value;
                  if (t == 0 || t == 1) return const SizedBox.shrink();
                  final scale = t < 0.3 ? t / 0.3 * 1.15 : 1.15 - (t - 0.3) * 0.2;
                  return Opacity(
                    opacity: t < 0.7 ? 1 : (1 - t) / 0.3,
                    child: Transform.scale(scale: scale, child: Icon(Icons.bookmark_rounded, size: 96, color: c.ink)),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final theme = Provider.of<ThemeController>(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return IconButton.filledTonal(
      style: IconButton.styleFrom(backgroundColor: c.surface2, foregroundColor: c.ink),
      tooltip: dark ? 'Light mode' : 'Dark mode',
      icon: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, size: 18),
      onPressed: () => theme.setThemeMode(dark ? ThemeMode.light : ThemeMode.dark),
    );
  }
}

class _NoSaved extends StatelessWidget {
  const _NoSaved();

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bookmark_border_rounded, size: 40, color: c.ink3),
            const SizedBox(height: 12),
            Text('No saved cards yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 6),
            Text('Double-tap a card, or tap Save, to keep it here.', textAlign: TextAlign.center, style: TextStyle(color: c.ink2)),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  final VoidCallback onRetry;
  const _Empty({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, size: 40, color: c.ink3),
            const SizedBox(height: 12),
            Text("Couldn't load cards", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 6),
            Text('Check your connection and try again.', style: TextStyle(color: c.ink2)),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}
