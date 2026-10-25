// The new card fields written by the content work (docs/m6-content-format.md,
// section 3). `content` is jsonb on knowledge_capsules; a card whose content
// is missing, not live or doesn't parse is shown as `basic` from its old
// fields instead.

/// One quiz question on a card (used by in-feed quizzes, the level-up check
/// and the 90-sec dash).
class CardQuiz {
  final String question;
  final List<String> options;
  final int answer;
  final String why;
  const CardQuiz({required this.question, required this.options, required this.answer, this.why = ''});

  static CardQuiz? tryParse(Object? json) {
    if (json is! Map) return null;
    final q = _str(json['q']);
    final options = (json['options'] as List?)?.map((o) => o.toString()).toList();
    final answer = json['answer'];
    if (q.isEmpty || options == null || options.length < 2 || answer is! int || answer < 0 || answer >= options.length) {
      return null;
    }
    return CardQuiz(question: q, options: options, answer: answer, why: _str(json['why']));
  }
}

/// The kinds a card can take. Unknown kinds fall back to [basic].
enum CardKind { basic, poster, reveal, chat, living, cloze, deck, story, order, locate }

CardKind? cardKindFrom(String? name) {
  for (final k in CardKind.values) {
    if (k.name == name) return k;
  }
  return null;
}

/// The kind-specific part of a card (`content.data`).
sealed class KindData {
  const KindData();
}

class BasicData extends KindData {
  const BasicData();
}

class PosterData extends KindData {
  /// `number`, `date`, `word` or `myth`.
  final String heroType;
  final String hero;
  final String line;
  /// The wrong belief, shown struck out (myth posters only).
  final String claim;
  const PosterData({required this.heroType, required this.hero, required this.line, this.claim = ''});
  bool get isMyth => heroType == 'myth';
}

class RevealLayer {
  /// `text`, `but` or `image`.
  final String type;
  final String text;
  const RevealLayer(this.type, this.text);
}

class RevealData extends KindData {
  final List<RevealLayer> layers;
  const RevealData(this.layers);
}

class ChatMessage {
  final bool fromUser;
  final String text;
  final bool image;
  const ChatMessage({required this.fromUser, required this.text, this.image = false});
}

class ChatData extends KindData {
  final List<ChatMessage> messages;
  const ChatData(this.messages);
}

/// A Living diagram: the template name and its data, drawn by the app.
class LivingData extends KindData {
  final String template;
  final Map<String, dynamic> data;
  const LivingData(this.template, this.data);
}

/// One piece of a fill-the-gap sentence: plain text, or a gap with its answer.
class ClozePart {
  final String text;
  final bool isGap;
  const ClozePart(this.text, this.isGap);
}

class ClozeData extends KindData {
  final List<ClozePart> parts;
  final List<String> decoys;
  /// The gaps take their words in any order (a list, like "the {{Chambal}}
  /// and {{Son}}"). Off by default: "Rishabhanatha's {{bull}}, Mahavira's
  /// {{lion}}" must not accept them swapped.
  final bool anyOrder;
  const ClozeData(this.parts, this.decoys, {this.anyOrder = false});
  List<String> get answers => [for (final p in parts) if (p.isGap) p.text];
}

class DeckData extends KindData {
  final String front;
  final String back;
  const DeckData(this.front, this.back);
}

class StoryFrame {
  final String text;
  final bool image;
  const StoryFrame(this.text, {this.image = false});
}

class StoryData extends KindData {
  final List<StoryFrame> frames;
  const StoryData(this.frames);
}

/// One thing to put in order; [note] (a year, say) shows once it's placed.
class OrderItem {
  final String label;
  final String note;
  const OrderItem(this.label, {this.note = ''});
}

/// "Put in order": [items] are in the right order; the app shuffles them.
class OrderData extends KindData {
  /// What the order is, e.g. "Oldest first".
  final String prompt;
  final List<OrderItem> items;
  const OrderData(this.prompt, this.items);
}

/// "Tap the map": unnamed dots on India; the reader finds each place in turn.
class LocateData extends KindData {
  /// (label, latitude, longitude), asked in this order.
  final List<(String, double, double)> pins;
  const LocateData(this.pins);
}

/// A card's new text: hook, answer, remember, quiz and the kind's data.
class CardContent {
  final CardKind kind;
  final String hook;
  final String answer;
  final String remember;
  final List<CardQuiz> quiz;
  final KindData data;

  const CardContent({
    required this.kind,
    required this.hook,
    required this.answer,
    required this.remember,
    this.quiz = const [],
    this.data = const BasicData(),
  });

  /// Parses `content` for [kindName]; null when anything required is missing,
  /// so the caller falls back to the old fields.
  static CardContent? tryParse(String? kindName, Object? json) {
    final kind = cardKindFrom(kindName);
    if (kind == null || json is! Map) return null;
    final hook = _str(json['hook']);
    final answer = _str(json['answer']);
    final remember = _str(json['remember']);
    if (hook.isEmpty || answer.isEmpty || remember.isEmpty) return null;
    final quiz = [
      for (final q in (json['quiz'] as List?) ?? const []) ?CardQuiz.tryParse(q),
    ];
    final data = _parseData(kind, json['data']);
    if (data == null) return null;
    return CardContent(kind: kind, hook: hook, answer: answer, remember: remember, quiz: quiz, data: data);
  }

  static KindData? _parseData(CardKind kind, Object? raw) {
    final d = raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
    switch (kind) {
      case CardKind.basic:
        return const BasicData();
      case CardKind.poster:
        final type = _str(d['hero_type']);
        final hero = _str(d['hero']);
        if (hero.isEmpty || !const {'number', 'date', 'word', 'myth'}.contains(type)) return null;
        if (type == 'myth' && _str(d['claim']).isEmpty) return null;
        return PosterData(heroType: type, hero: hero, line: _str(d['line']), claim: _str(d['claim']));
      case CardKind.reveal:
        final layers = [
          for (final l in (d['layers'] as List?) ?? const [])
            if (l is Map && const {'text', 'but', 'image'}.contains(l['type']))
              RevealLayer(l['type'] as String, _str(l['text'])),
        ];
        if (layers.length < 2 || layers.length > 3) return null;
        return RevealData(layers);
      case CardKind.chat:
        final messages = [
          for (final m in (d['messages'] as List?) ?? const [])
            if (m is Map && (m['from'] == 'user' || m['from'] == 'medha'))
              ChatMessage(fromUser: m['from'] == 'user', text: _str(m['text']), image: m['image'] == true),
        ];
        if (messages.length < 2) return null;
        return ChatData(messages);
      case CardKind.living:
        final template = _str(d['template']);
        if (template.isEmpty) return null;
        return LivingData(template, d);
      case CardKind.cloze:
        final parts = parseCloze(_str(d['text']));
        final decoys = [for (final x in (d['decoys'] as List?) ?? const []) x.toString()];
        if (!parts.any((p) => p.isGap) || decoys.isEmpty) return null;
        return ClozeData(parts, decoys, anyOrder: d['any_order'] == true);
      case CardKind.deck:
        final front = _str(d['front']);
        final back = _str(d['back']);
        if (front.isEmpty || back.isEmpty) return null;
        return DeckData(front, back);
      case CardKind.story:
        final frames = [
          for (final f in (d['frames'] as List?) ?? const [])
            if (f is Map && _str(f['text']).isNotEmpty) StoryFrame(_str(f['text']), image: f['image'] == true),
        ];
        if (frames.isEmpty) return null;
        return StoryData(frames);
      case CardKind.order:
        final items = [
          for (final m in (d['items'] as List?) ?? const [])
            if (m is Map && _str(m['label']).isNotEmpty) OrderItem(_str(m['label']), note: _str(m['note'])),
        ];
        final unique = items.map((i) => i.label.toLowerCase()).toSet().length == items.length;
        if (items.length < 3 || items.length > 6 || !unique) return null;
        return OrderData(_str(d['prompt']), items);
      case CardKind.locate:
        double? n(Object? v) => v is num ? v.toDouble() : null;
        final pins = [
          for (final m in (d['pins'] as List?) ?? const [])
            if (m is Map && _str(m['label']).isNotEmpty && n(m['lat']) != null && n(m['lon']) != null)
              (_str(m['label']), n(m['lat'])!, n(m['lon'])!),
        ];
        if (pins.length < 2 || pins.length > 5) return null;
        // India's area only, and dots far enough apart to tap (2 degrees).
        if (!pins.every((p) => p.$2 >= 6 && p.$2 <= 37.5 && p.$3 >= 68 && p.$3 <= 97.5)) return null;
        for (var i = 0; i < pins.length; i++) {
          for (var j = i + 1; j < pins.length; j++) {
            final dLat = pins[i].$2 - pins[j].$2, dLon = pins[i].$3 - pins[j].$3;
            if (dLat * dLat + dLon * dLon < 4 || pins[i].$1.toLowerCase() == pins[j].$1.toLowerCase()) return null;
          }
        }
        return LocateData(pins);
    }
  }
}

/// Splits "needs {{coking coal}} and {{limestone}}" into text and gaps.
List<ClozePart> parseCloze(String text) {
  final parts = <ClozePart>[];
  var at = 0;
  for (final m in RegExp(r'\{\{([^}]+)\}\}').allMatches(text)) {
    if (m.start > at) parts.add(ClozePart(text.substring(at, m.start), false));
    parts.add(ClozePart(m.group(1)!.trim(), true));
    at = m.end;
  }
  if (at < text.length) parts.add(ClozePart(text.substring(at), false));
  return parts;
}

String _str(Object? v) => v is String ? v.trim() : '';
