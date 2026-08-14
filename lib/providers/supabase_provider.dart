import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Provider ini akan jadi "jembatan" ke database lu.
// Kapan pun butuh narik data produk atau login, panggil provider ini!
final supabaseProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});