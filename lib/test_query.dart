import 'dart:io';
import 'package:supabase/supabase.dart';

void main() async {
  // Mock dotenv or pass directly
  final supabaseUrl = 'https://tydzylmalrujrpxxzrwh.supabase.co';
  final supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InR5ZHp5bG1hbHJ1anJweHh6cndoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgzMjQ3OTIsImV4cCI6MjA5MzkwMDc5Mn0.s_0z0hy9swbZapkSW4BL9uuo27Cinaeu-oPBriCVxf0';

  final client = SupabaseClient(supabaseUrl, supabaseKey);

  try {
    print('Checking Posts...');
    final posts = await client.from('forum_posts').select('id, title');
    print('Found ${posts.length} posts.');

    print('Checking Comments...');
    final comments = await client.from('forum_comments').select('id, content');
    print('Found ${comments.length} comments.');

    if (posts.isNotEmpty) {
      print('First post: ${posts.first}');
    }
  } catch (e) {
    print('Error during debug query: $e');
  }
}