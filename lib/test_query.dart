import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );
  
  final client = Supabase.instance.client;
  try {
    var query = client.from('questions').select('id, topics!inner(subject, name)').eq('topics.subject', 'General Awareness').limit(5);
    var res = await query;
    print('SUCCESS: \$res');
  } catch (e) {
    print('ERROR: \$e');
  }
}
