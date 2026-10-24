import 'package:flutter/material.dart';

import 'package:exam_prep_os/feed/interests.dart';
import 'package:exam_prep_os/screens/feed/interests_picker.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

/// "Your interests", from Me: change the picks that weight For you.
class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final _repo = InterestsRepository();
  List<Interest>? _all;
  Set<String> _mine = {};

  @override
  void initState() {
    super.initState();
    () async {
      final all = await _repo.all();
      final mine = await _repo.mine();
      if (!mounted) return;
      setState(() {
        _all = all;
        _mine = mine;
      });
    }();
  }

  Future<void> _save(Set<String> picks) async {
    try {
      await _repo.save(picks);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Saved. New topics will lean towards these.')));
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Couldn't save. Check your connection.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final all = _all;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Your interests',
          style: TextStyle(fontWeight: FontWeight.w800, color: c.ink),
        ),
        iconTheme: IconThemeData(color: c.ink),
      ),
      body: MedhaBusy(
        busy: all == null,
        builder: (context) => ListView(
          padding: const EdgeInsets.fromLTRB(Gap.pad, 8, Gap.pad, 28),
          children: [
            Text(
              'New topics in For you lean towards what you pick here.',
              style: TextStyle(fontSize: 15, height: 1.4, color: c.ink2),
            ),
            const SizedBox(height: 18),
            InterestsPicker(all: all!, initial: _mine, onDone: _save, doneLabel: 'Save', allowEmpty: true),
          ],
        ),
      ),
    );
  }
}
