import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final _client = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchOpenRequests() async {
    final response = await _client
        .from('requests')
        .select()
        .eq('status', 'open')
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> createRequest({
    required String title,
    required String description,
    required String category,
    required double? budget,
    required String city,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('User not authenticated');
    }

    await _client.from('requests').insert({
      'client_id': user.id,
      'title': title,
      'description': description,
      'category': category,
      'budget': budget,
      'city': city,
    });
  }
}
