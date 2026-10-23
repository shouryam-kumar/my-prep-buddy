import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show PostgrestException;
import 'package:exam_prep_os/services/streak_service.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/pressable_button.dart';

/// Owned freezes, and buying one for 200 XP (E4 Profile).
class StreakFreezeCard extends StatefulWidget {
  const StreakFreezeCard({super.key});

  @override
  State<StreakFreezeCard> createState() => _StreakFreezeCardState();
}

class _StreakFreezeCardState extends State<StreakFreezeCard> {
  bool _buying = false;

  Future<void> _buy() async {
    final service = context.read<StreakService>();
    final messenger = ScaffoldMessenger.of(context);
    final c = context.prep;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: c.surface,
        title: Text('Buy a streak freeze?', style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
        content: Text(
          'It costs ${StreakService.freezePrice} XP and covers one day you miss, automatically.',
          style: TextStyle(color: c.ink2),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text('Not now', style: TextStyle(color: c.ink2, fontWeight: FontWeight.w700)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('Buy for ${StreakService.freezePrice} XP', style: TextStyle(color: c.accent, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _buying = true);
    try {
      await service.buyFreeze();
      messenger.showSnackBar(const SnackBar(content: Text('Streak freeze added. It covers one missed day.')));
    } catch (e) {
      final text = e is PostgrestException ? e.message : "Couldn't buy a freeze. Check your connection.";
      messenger.showSnackBar(SnackBar(content: Text(text), backgroundColor: c.bad));
    } finally {
      if (mounted) setState(() => _buying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final s = context.watch<StreakService>().state;
    final full = s.freezes >= StreakService.maxFreezes;
    final affordable = s.totalXp >= StreakService.freezePrice;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.iceWeak,
        borderRadius: BorderRadius.circular(R.card),
        border: Border.all(color: c.ice.withValues(alpha: 0.4), width: 1.5),
      ),
      child: Row(children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(color: c.ice, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.ac_unit_rounded, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Streak freeze · ${s.freezes} of ${StreakService.maxFreezes}',
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15)),
            Text(
              full ? 'Covers missed days automatically.' : 'Covers one missed day. ${StreakService.freezePrice} XP.',
              style: TextStyle(color: c.ink2, fontSize: 12.5),
            ),
          ]),
        ),
        const SizedBox(width: 8),
        PressableButton(
          label: _buying ? '…' : 'Buy',
          expand: false,
          onPressed: full || !affordable || _buying ? null : _buy,
        ),
      ]),
    );
  }
}
