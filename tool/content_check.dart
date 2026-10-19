// Content check for the Learn path (M2.3).
//
// Builds every GA & GS lesson with the real LessonEngine and reports cards
// whose exercises could confuse a learner. Read-only: it uses the public key
// and only reads topics and cards.
//
//   dart run tool/content_check.dart [report.md]
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:exam_prep_os/learn/lesson_engine.dart';
import 'package:http/http.dart' as http;

Future<void> main(List<String> args) async {
  final env = _readEnv('.env.public');
  final url = env['SUPABASE_URL']!, key = env['SUPABASE_ANON_KEY']!;
  final headers = {'apikey': key, 'Authorization': 'Bearer $key'};

  Future<List<Map<String, dynamic>>> getAll(String table, String select, {String order = 'id'}) async {
    final rows = <Map<String, dynamic>>[];
    for (var offset = 0;; offset += 1000) {
      final res = await http.get(
        Uri.parse('$url/rest/v1/$table?select=$select&order=$order&offset=$offset&limit=1000'),
        headers: headers,
      );
      if (res.statusCode != 200) throw 'GET $table failed: ${res.statusCode} ${res.body}';
      final page = List<Map<String, dynamic>>.from(jsonDecode(res.body) as List);
      rows.addAll(page);
      if (page.length < 1000) return rows;
    }
  }

  final topics = await getAll('topics', 'id,name,parent_id');
  final capsules = await getAll('knowledge_capsules',
      'id,topic_id,title,subtitle,glossary_term,glossary_definition,tip_text,image_url,sort_order',
      // id breaks ties: paging by sort_order alone can return a card twice.
      order: 'sort_order,id');

  final byId = {for (final t in topics) t['id'] as String: t};
  final children = <String, List<String>>{};
  for (final t in topics) {
    final parent = t['parent_id'] as String?;
    if (parent != null) children.putIfAbsent(parent, () => []).add(t['id'] as String);
  }
  final root = topics.firstWhere((t) => t['name'] == 'GA & GS' && t['parent_id'] == null)['id'] as String;

  String path(String id) {
    final names = <String>[];
    String? cur = id;
    while (cur != null && cur != root) {
      names.insert(0, byId[cur]!['name'] as String);
      cur = byId[cur]!['parent_id'] as String?;
    }
    return names.join(' › ');
  }

  // GA & GS leaf topics that have cards.
  final leaves = <String>[];
  void walk(String id) {
    final kids = children[id] ?? const [];
    if (kids.isEmpty) {
      leaves.add(id);
    } else {
      kids.forEach(walk);
    }
  }
  walk(root);
  final cardsByTopic = <String, List<LessonCard>>{};
  for (final row in capsules) {
    cardsByTopic.putIfAbsent(row['topic_id'] as String, () => []).add(LessonCard.fromCapsule(row));
  }

  var lessonCount = 0, cardCount = 0;
  final missingPair = <String>[];
  final duplicateTerms = <String>[];
  final nearTwins = <String>[];
  final uncheckable = <String>[];
  var noFillBlank = 0, termInDefinition = 0;

  for (final topicId in leaves) {
    final cards = cardsByTopic[topicId] ?? const <LessonCard>[];
    if (cards.isEmpty) continue;
    final where = path(topicId);
    cardCount += cards.length;

    for (final c in cards) {
      if (!c.hasPair) missingPair.add('$where — "${c.title}"');
      if (c.term.isNotEmpty && !c.subtitle.toLowerCase().contains(c.term.toLowerCase())) noFillBlank++;
      if (c.term.isNotEmpty && c.definition.toLowerCase().contains(c.term.toLowerCase())) termInDefinition++;
    }
    final seenTerms = <String, String>{};
    for (final c in cards.where((c) => c.term.isNotEmpty)) {
      final prev = seenTerms[c.term.toLowerCase()];
      if (prev != null) duplicateTerms.add('$where — "${c.term}" (cards "$prev" and "${c.title}")');
      seenTerms[c.term.toLowerCase()] = c.title;
    }
    for (var i = 0; i < cards.length; i++) {
      for (var j = i + 1; j < cards.length; j++) {
        final a = cards[i], b = cards[j];
        if (!a.hasPair || !b.hasPair || a.term.toLowerCase() == b.term.toLowerCase()) continue;
        final sim = LessonEngine.similarity(a.definition, b.definition);
        if (sim >= 0.5) {
          nearTwins.add('$where — "${a.term}" vs "${b.term}" (${(sim * 100).round()}% overlap)\n'
              '    · ${a.definition}\n    · ${b.definition}');
        }
      }
    }

    final lessons = LessonEngine.splitIntoLessons(cards);
    lessonCount += lessons.length;
    for (var li = 0; li < lessons.length; li++) {
      // A card is uncheckable if, across several shuffles, it never gets a
      // graded exercise (the engine then shows the card again instead).
      final checked = <String>{};
      for (var seed = 0; seed < 8; seed++) {
        for (final e in LessonEngine.buildLesson(lessons[li], cards, Random(seed))) {
          if (e.graded && e is! MatchExercise) checked.add(e.card.id);
        }
      }
      for (final c in lessons[li].where((c) => !checked.contains(c.id))) {
        uncheckable.add('$where — lesson ${li + 1}: "${c.title}"');
      }
    }
  }

  final out = StringBuffer()
    ..writeln('# Learn path content check')
    ..writeln()
    ..writeln('Generated by `dart run tool/content_check.dart` on ${DateTime.now().toIso8601String().split('T').first}.')
    ..writeln()
    ..writeln('| | Count |')
    ..writeln('|---|---|')
    ..writeln('| GA & GS topics with cards | ${leaves.where((t) => (cardsByTopic[t] ?? []).isNotEmpty).length} |')
    ..writeln('| Cards | $cardCount |')
    ..writeln('| Lessons | $lessonCount |')
    ..writeln('| Cards missing a term or definition | ${missingPair.length} |')
    ..writeln('| Cards that never get a graded check | ${uncheckable.length} |')
    ..writeln('| Duplicate terms within a topic | ${duplicateTerms.length} |')
    ..writeln('| Near-identical definitions within a topic (kept apart by the engine) | ${nearTwins.length} |')
    ..writeln('| Cards without fill-the-blank (term not in its sentence) | $noFillBlank |')
    ..writeln('| Cards whose definition contains the term (no term question) | $termInDefinition |')
    ..writeln();
  void section(String title, String why, List<String> items) {
    out..writeln('## $title')..writeln()..writeln(why)..writeln();
    if (items.isEmpty) {
      out.writeln('None.');
    } else {
      for (final i in items) {
        out.writeln('- $i');
      }
    }
    out.writeln();
  }

  section('Cards that never get a graded check', 'These are only read, never asked. Usually a small topic or a missing term.', uncheckable);
  section('Cards missing a term or definition', 'Fix the card so it can be asked.', missingPair);
  section('Duplicate terms within a topic', 'Two cards share a term, so a question could have two right answers. The engine skips such pairs; merge or rename.', duplicateTerms);
  section('Near-identical definitions', 'The engine never offers one as a wrong answer for the other, but they may be duplicate cards worth merging.', nearTwins);

  final report = out.toString();
  if (args.isNotEmpty) {
    File(args.first).writeAsStringSync(report);
    stdout.writeln('Wrote ${args.first}');
  }
  stdout.writeln(report.split('\n## ').first);
}

Map<String, String> _readEnv(String path) => {
      for (final line in File(path).readAsLinesSync())
        if (line.contains('=') && !line.trimLeft().startsWith('#'))
          line.substring(0, line.indexOf('=')).trim(): line.substring(line.indexOf('=') + 1).trim(),
    };
