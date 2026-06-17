import 'package:supabase/supabase.dart';

void main() async {
  final supabaseUrl = 'https://tydzylmalrujrpxxzrwh.supabase.co';
  final supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InR5ZHp5bG1hbHJ1anJweHh6cndoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgzMjQ3OTIsImV4cCI6MjA5MzkwMDc5Mn0.s_0z0hy9swbZapkSW4BL9uuo27Cinaeu-oPBriCVxf0';

  final client = SupabaseClient(supabaseUrl, supabaseKey);

  try {
    print('Querying topics...');
    final response = await client.from('topics').select('id, name, parent_id, subject');
    final topics = List<Map<String, dynamic>>.from(response);
    print('Total topics fetched: ${topics.length}');

    // Let's build a map from parent_id to list of child topics
    final Map<String?, List<Map<String, dynamic>>> byParent = {};
    for (var t in topics) {
      final pid = t['parent_id'] as String?;
      byParent.putIfAbsent(pid, () => []).add(t);
    }

    void printTree(String parentId, int depth) {
      final children = byParent[parentId] ?? [];
      final indent = '  ' * depth;
      for (var c in children) {
        print('$indent- ${c['name']} (ID: ${c['id']}, Subject: ${c['subject']})');
        printTree(c['id'] as String, depth + 1);
      }
    }

    print('Root Level GA & GS (c969517b-9203-4790-a06b-ce74b6885cf9) Tree:');
    printTree('c969517b-9203-4790-a06b-ce74b6885cf9', 1);

  } catch (e) {
    print('Error: $e');
  }
}