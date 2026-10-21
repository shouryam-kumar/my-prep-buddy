import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:exam_prep_os/models/topic.dart';
import 'package:exam_prep_os/services/supabase_service.dart';

/// One node of the topic tree, as Explore shows it.
class ExploreNode {
  final String id;
  final String name;
  final String? parentId;
  final int sortOrder;
  final int cardCount;
  final int questionCount;
  final String? ownImage;
  final List<ExploreNode> children = [];

  ExploreNode({
    required this.id,
    required this.name,
    this.parentId,
    this.sortOrder = 0,
    this.cardCount = 0,
    this.questionCount = 0,
    this.ownImage,
  });

  bool get isLeaf => children.isEmpty;

  /// Its own first card image, else the first one found below it.
  String? get cover {
    if (ownImage != null) return ownImage;
    for (final child in children) {
      final image = child.cover;
      if (image != null) return image;
    }
    return null;
  }

  int get totalCards => cardCount + children.fold(0, (sum, c) => sum + c.totalCards);
  int get totalQuestions => questionCount + children.fold(0, (sum, c) => sum + c.totalQuestions);

  /// The Topic the practice and deck screens expect.
  Topic toTopic() => Topic(id: id, parentId: parentId, name: name, hasChildren: !isLeaf);
}

/// Loads the whole active topic tree in one request (about 250 rows, with a
/// cover image and card/question counts per topic) and keeps a copy on the
/// device so Explore opens instantly and offline.
class ExploreRepository {
  static const _key = 'explore_tree';
  final SupabaseClient _client;

  ExploreRepository([SupabaseClient? client]) : _client = client ?? Supabase.instance.client;

  /// The subjects (root topics), each with its subtree.
  Future<List<ExploreNode>> subjects({bool cachedOnly = false}) async {
    final prefs = await SharedPreferences.getInstance();
    if (cachedOnly) {
      final saved = prefs.getString(_key);
      if (saved == null) throw StateError('No saved topic tree');
      return buildTree(List<Map<String, dynamic>>.from(jsonDecode(saved) as List));
    }
    try {
      final rows = await _fetch().timeout(const Duration(seconds: 10));
      await prefs.setString(_key, jsonEncode(rows));
      return buildTree(rows);
    } catch (e) {
      final saved = prefs.getString(_key);
      if (saved == null) rethrow;
      debugPrint('Explore: using saved tree ($e)');
      return buildTree(List<Map<String, dynamic>>.from(jsonDecode(saved) as List));
    }
  }

  Future<List<Map<String, dynamic>>> _fetch() async {
    final res = await _client
        .from('topics')
        .select('id, name, parent_id, sort_order, '
            'cover:knowledge_capsules(image_url), cards:knowledge_capsules(count)')
        .eq('is_active', true)
        .not('cover.image_url', 'is', null)
        .order('sort_order', referencedTable: 'cover', ascending: true)
        .limit(1, referencedTable: 'cover');
    // Question counts come from a view: counting embedded question rows
    // needs columns the app can't read (the answer key is hidden).
    final counts = await SupabaseService.questionCounts(_client);
    return [
      for (final r in List<Map<String, dynamic>>.from(res))
        {
          'id': r['id'],
          'name': r['name'],
          'parent_id': r['parent_id'],
          'sort_order': r['sort_order'],
          'image': (r['cover'] as List?)?.firstOrNull?['image_url'],
          'cards': _count(r['cards']),
          'questions': counts[r['id']] ?? 0,
        },
    ];
  }

  static int _count(Object? embedded) =>
      embedded is List && embedded.isNotEmpty ? (embedded.first['count'] as num? ?? 0).toInt() : 0;

  /// Links flat rows into trees and sorts siblings by curriculum order.
  @visibleForTesting
  static List<ExploreNode> buildTree(List<Map<String, dynamic>> rows) {
    final nodes = {
      for (final r in rows)
        r['id'] as String: ExploreNode(
          id: r['id'] as String,
          name: r['name'] as String,
          parentId: r['parent_id'] as String?,
          sortOrder: (r['sort_order'] as num?)?.toInt() ?? 0,
          cardCount: (r['cards'] as num?)?.toInt() ?? 0,
          questionCount: (r['questions'] as num?)?.toInt() ?? 0,
          ownImage: (r['image'] as String?)?.trim().isEmpty ?? true ? null : r['image'] as String,
        ),
    };
    final roots = <ExploreNode>[];
    for (final node in nodes.values) {
      final parent = node.parentId == null ? null : nodes[node.parentId];
      if (node.parentId == null) {
        roots.add(node);
      } else if (parent != null) {
        parent.children.add(node);
      }
      // A node whose parent is inactive is hidden along with it.
    }
    void sort(List<ExploreNode> list) {
      list.sort((a, b) => a.sortOrder != b.sortOrder ? a.sortOrder.compareTo(b.sortOrder) : a.name.compareTo(b.name));
      for (final n in list) {
        sort(n.children);
      }
    }

    sort(roots);
    // Subjects with nothing to learn or practise are left out.
    return roots.where((r) => r.totalCards + r.totalQuestions > 0).toList();
  }
}
