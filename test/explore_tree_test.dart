import 'package:flutter_test/flutter_test.dart';
import 'package:exam_prep_os/learn/explore_repository.dart';

void main() {
  Map<String, dynamic> row(String id, String? parent, {int order = 0, String? image, int cards = 0, int questions = 0}) =>
      {'id': id, 'name': id, 'parent_id': parent, 'sort_order': order, 'image': image, 'cards': cards, 'questions': questions};

  test('links rows into sorted trees and finds covers below', () {
    final roots = ExploreRepository.buildTree([
      row('gags', null, order: 1),
      row('history', 'gags', order: 2),
      row('geo', 'gags', order: 1),
      row('stone-age', 'history', image: 'h/1.png', cards: 12, questions: 4),
      row('rivers', 'geo', image: '  ', cards: 3),
      row('quant', null, order: 0, questions: 5),
    ]);
    expect(roots.map((r) => r.id), ['quant', 'gags']);
    final gags = roots[1];
    expect(gags.children.map((c) => c.id), ['geo', 'history']);
    expect(gags.cover, 'h/1.png'); // geo's blank image is skipped
    expect(gags.totalCards, 15);
    expect(gags.totalQuestions, 4);
    expect(gags.children.last.children.single.isLeaf, isTrue);
  });

  test('drops empty subjects and orphans of inactive parents', () {
    final roots = ExploreRepository.buildTree([
      row('empty', null),
      row('english', null, questions: 3),
      row('orphan', 'inactive-parent', cards: 9),
    ]);
    expect(roots.map((r) => r.id), ['english']);
  });
}
