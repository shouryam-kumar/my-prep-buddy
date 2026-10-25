// Feed card check (M6.5): runs every card with new content through the
// app's own parser, as the feed would once it is live, and reports what a
// reader would not see as written. Read-only: it uses the public key and
// only reads bundles, cards and image headers.
//
//   dart run tool/feed_card_check.dart [report.md]
import 'dart:convert';
import 'dart:io';

import 'package:exam_prep_os/feed/card_content.dart';
import 'package:http/http.dart' as http;

const _templates = {'flow', 'versus', 'cycle', 'map'};

Future<void> main(List<String> args) async {
  final env = _readEnv('.env.public');
  final url = env['SUPABASE_URL']!, key = env['SUPABASE_ANON_KEY']!;
  final headers = {'apikey': key, 'Authorization': 'Bearer $key'};

  Future<List<Map<String, dynamic>>> getAll(String table, String select) async {
    final rows = <Map<String, dynamic>>[];
    for (var offset = 0;; offset += 1000) {
      final res = await http.get(
        Uri.parse('$url/rest/v1/$table?select=$select&order=id&offset=$offset&limit=1000'),
        headers: headers,
      );
      if (res.statusCode != 200) throw 'GET $table failed: ${res.statusCode} ${res.body}';
      final page = List<Map<String, dynamic>>.from(jsonDecode(res.body) as List);
      rows.addAll(page);
      if (page.length < 1000) return rows;
    }
  }

  final topics = {for (final t in await getAll('topics', 'id,name')) t['id'] as String: t['name'] as String};
  final bundles = await getAll('card_bundles',
      'id,topic_id,title,presentation,status,knowledge_capsules(id,title,image_url,kind,content,content_status,position_in_bundle)');

  final problems = <String, List<String>>{}; // topic name -> lines
  void flag(String topicId, String line) => problems.putIfAbsent(topics[topicId] ?? topicId, () => []).add(line);
  final images = <String, String>{}; // image url -> card id
  var cards = 0, parsed = 0;
  final kinds = <String, int>{};

  for (final b in bundles) {
    final topicId = b['topic_id'] as String;
    final caps = List<Map<String, dynamic>>.from(b['knowledge_capsules'] as List);
    final written = [for (final c in caps) if (c['content'] != null) c];
    if (written.isEmpty) continue;
    final title = b['title'];
    if (written.length < caps.length) {
      flag(topicId, 'bundle "$title": ${caps.length - written.length} of ${caps.length} cards have no new content');
    }
    final presentation = b['presentation'] as String? ?? 'feed';
    for (final c in written) {
      cards++;
      final id = (c['id'] as String).substring(0, 8);
      final kind = c['kind'] as String?;
      kinds[kind ?? 'null'] = (kinds[kind ?? 'null'] ?? 0) + 1;
      final content = CardContent.tryParse(kind, c['content']);
      if (content == null) {
        flag(topicId, '$id ($kind): does not parse, readers would see the old layout');
        continue;
      }
      parsed++;
      final rawQuiz = ((c['content'] as Map)['quiz'] as List?) ?? const [];
      if (rawQuiz.length != content.quiz.length) {
        flag(topicId, '$id: ${rawQuiz.length - content.quiz.length} quiz question(s) dropped by the parser');
      }
      for (final q in content.quiz) {
        if (q.options.toSet().length != q.options.length) flag(topicId, '$id: quiz has repeated options');
      }
      final data = content.data;
      if (data is LivingData && !_templates.contains(data.template)) {
        flag(topicId, '$id: living template "${data.template}" is not built');
      }
      if (data is ClozeData) {
        final gaps = {for (final p in data.parts) if (p.isGap) p.text.toLowerCase()};
        final clash = data.decoys.where((d) => gaps.contains(d.toLowerCase()));
        if (clash.isNotEmpty) flag(topicId, '$id: cloze decoy equals a gap: ${clash.join(', ')}');
      }
      if ((kind == 'order' || kind == 'locate') && presentation != 'feed') {
        flag(topicId, '$id: $kind card in a $presentation bundle');
      }
      if (presentation == 'deck' && kind != 'deck' || presentation == 'story' && kind != 'story') {
        flag(topicId, '$id: $kind card in a $presentation bundle (the bundle would show as plain cards)');
      }
      final usesImage = data is RevealData && data.layers.any((l) => l.type == 'image') ||
          data is ChatData && data.messages.any((m) => m.image) ||
          data is StoryData && data.frames.any((f) => f.image) ||
          kind == 'basic' || kind == 'poster';
      final img = (c['image_url'] as String?)?.trim() ?? '';
      if (img.isEmpty) {
        if (usesImage && kind != 'poster') flag(topicId, '$id ($kind): shows a picture but has no image_url');
      } else {
        var p = img;
        if (p.contains('/capsule_graphics/')) p = p.split('/capsule_graphics/').last;
        images[p.startsWith('http') ? p : '$url/storage/v1/object/public/capsule_graphics/$p'] = id;
      }
    }
  }

  // Pictures: a HEAD request each, a few at a time.
  final urls = images.keys.toList();
  for (var i = 0; i < urls.length; i += 16) {
    await Future.wait([
      for (final u in urls.skip(i).take(16))
        http.head(Uri.parse(u)).then((r) {
          if (r.statusCode != 200) problems.putIfAbsent('(pictures)', () => []).add('${images[u]}: ${r.statusCode} $u');
        }).catchError((Object e) {
          problems.putIfAbsent('(pictures)', () => []).add('${images[u]}: $e');
        }),
    ]);
  }

  final out = StringBuffer()
    ..writeln('# Feed card check')
    ..writeln()
    ..writeln('$cards cards with new content; $parsed parse. ${urls.length} pictures checked.')
    ..writeln()
    ..writeln('Kinds: ${(kinds.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).map((e) => '${e.key} ${e.value}').join(', ')}')
    ..writeln();
  if (problems.isEmpty) out.writeln('No problems found.');
  for (final e in problems.entries) {
    out.writeln('## ${e.key}');
    for (final l in e.value) {
      out.writeln('- $l');
    }
    out.writeln();
  }
  if (args.isNotEmpty) {
    File(args.first).writeAsStringSync(out.toString());
  } else {
    stdout.write(out);
  }
}

Map<String, String> _readEnv(String path) => {
      for (final line in File(path).readAsLinesSync())
        if (line.contains('=') && !line.trimLeft().startsWith('#'))
          line.substring(0, line.indexOf('=')).trim(): line.substring(line.indexOf('=') + 1).trim(),
    };
