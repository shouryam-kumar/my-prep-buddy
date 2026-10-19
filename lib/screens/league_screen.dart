import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

class _LeagueRow {
  final int rank;
  final String name;
  final int weeklyXp;
  final bool isMe;
  const _LeagueRow(this.rank, this.name, this.weeklyXp, this.isMe);
}

/// This week's league group (get_my_league): rank by XP earned this week,
/// with the promotion and demotion zones.
class LeagueScreen extends StatefulWidget {
  const LeagueScreen({super.key});

  @override
  State<LeagueScreen> createState() => _LeagueScreenState();
}

class _LeagueScreenState extends State<LeagueScreen> {
  static const _promote = 7;
  static const _demote = 5;
  static const _demoteMinGroup = 10;
  static const _tierNames = ['Bronze', 'Silver', 'Gold', 'Sapphire', 'Ruby'];

  bool _loading = true;
  String? _error;
  List<_LeagueRow> _rows = [];
  int _tier = 1;
  DateTime? _endsAt;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = _rows.isEmpty;
      _error = null;
    });
    try {
      final data = await Supabase.instance.client.rpc('get_my_league').timeout(const Duration(seconds: 10));
      final list = List<Map<String, dynamic>>.from(data as List);
      if (!mounted) return;
      setState(() {
        _rows = [
          for (final r in list)
            _LeagueRow(r['rank'] as int, r['name'] as String, r['weekly_xp'] as int, r['is_me'] as bool),
        ];
        if (list.isNotEmpty) {
          _tier = list.first['tier'] as int;
          _endsAt = DateTime.parse(list.first['week_ends'] as String).toLocal();
        }
        _loading = false;
      });
    } catch (e) {
      debugPrint('League failed to load: $e');
      if (mounted) {
        setState(() {
          _loading = false;
          _error = "Couldn't load your league. Check your connection and pull down to retry.";
        });
      }
    }
  }

  Color _tierColor(PrepColors c, int tier) => switch (tier) {
        1 => const Color(0xFFB87333),
        2 => const Color(0xFF8E9AAB),
        3 => c.xp,
        4 => c.geo,
        _ => c.bad,
      };

  String _endsIn() {
    final left = _endsAt?.difference(DateTime.now());
    if (left == null || left.isNegative) return 'Ends soon';
    if (left.inDays >= 1) return 'Ends in ${left.inDays}d ${left.inHours % 24}h';
    return 'Ends in ${left.inHours}h ${left.inMinutes % 60}m';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: c.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.ink, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text('League', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 19)),
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(color: c.accent))
          : RefreshIndicator(
              onRefresh: _load,
              color: c.accent,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(Gap.pad, 4, Gap.pad, 32),
                children: _error != null
                    ? [const SizedBox(height: 80), _message(c, Icons.wifi_off_rounded, _error!)]
                    : _rows.isEmpty
                        ? [
                            const SizedBox(height: 80),
                            _message(c, Icons.emoji_events_outlined, 'Leagues are for student accounts.'),
                          ]
                        : _buildLeague(c),
              ),
            ),
    );
  }

  Widget _message(PrepColors c, IconData icon, String text) => Column(children: [
        Icon(icon, size: 44, color: c.ink3),
        const SizedBox(height: 12),
        Text(text, textAlign: TextAlign.center, style: TextStyle(color: c.ink2, fontSize: 14.5)),
      ]);

  List<Widget> _buildLeague(PrepColors c) {
    final color = _tierColor(c, _tier);
    final size = _rows.length;
    final next = _tier < 5 ? _tierNames[_tier] : null;
    final canDemote = size >= _demoteMinGroup && _tier > 1;
    return [
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(R.card),
          gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.25)!]),
        ),
        child: Row(children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.shield_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${_tierNames[_tier - 1]} League',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 21)),
              const SizedBox(height: 2),
              Text(_endsIn(), style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontWeight: FontWeight.w700)),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 12),
      Text(
        [
          if (next != null) 'Top $_promote move up to $next.',
          if (canDemote) 'Bottom $_demote move down.',
          'XP earned this week counts.',
        ].join(' '),
        style: TextStyle(color: c.ink2, fontSize: 13.5),
      ),
      if (size == 1) ...[
        const SizedBox(height: 10),
        Pill(label: "You're first in this group. Others join as they study.", tone: PillTone.accent),
      ],
      const SizedBox(height: 14),
      for (final row in _rows) ...[
        if (next != null && row.rank == _promote + 1 && size > _promote) _zoneLine(c, 'Promotion zone above', c.good),
        if (canDemote && row.rank == size - _demote + 1) _zoneLine(c, 'Demotion zone below', c.bad),
        _rowTile(c, row),
      ],
    ];
  }

  Widget _zoneLine(PrepColors c, String text, Color color) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          Expanded(child: Divider(color: color.withValues(alpha: 0.6))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 12)),
          ),
          Expanded(child: Divider(color: color.withValues(alpha: 0.6))),
        ]),
      );

  Widget _rowTile(PrepColors c, _LeagueRow row) {
    final medal = row.rank <= 3 ? [c.xp, const Color(0xFF8E9AAB), const Color(0xFFB87333)][row.rank - 1] : null;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: row.isMe ? c.accentWeak : c.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: row.isMe ? c.accent : c.line),
      ),
      child: Row(children: [
        SizedBox(
          width: 28,
          child: Text('${row.rank}',
              style: TextStyle(color: medal ?? c.ink2, fontWeight: FontWeight.w800, fontSize: 16)),
        ),
        CircleAvatar(
          radius: 17,
          backgroundColor: row.isMe ? c.accent : c.bg2,
          child: Text(row.name.isEmpty ? '?' : row.name[0].toUpperCase(),
              style: TextStyle(color: row.isMe ? c.onAccent : c.ink2, fontWeight: FontWeight.w800)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(row.isMe ? '${row.name} (you)' : row.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 15)),
        ),
        Text('${row.weeklyXp} XP', style: TextStyle(color: c.xpInk, fontWeight: FontWeight.w800)),
      ]),
    );
  }
}
