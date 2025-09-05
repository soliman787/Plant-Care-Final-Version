import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  SupabaseService._privateConstructor();

  static final SupabaseService _instance = SupabaseService._privateConstructor();

  static SupabaseService get instance => _instance;

  final SupabaseClient _client = Supabase.instance.client;

  SupabaseClient get client => _client;
}
