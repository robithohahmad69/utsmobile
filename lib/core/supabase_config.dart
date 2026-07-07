import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase Configuration
class SupabaseConfig {
  // Ganti dengan kredensial dari dashboard Supabase Anda
  // Settings → API → Project URL / anon public key
  static const String url = 'https://hgabbhhaerpihwejxjdc.supabase.co';
  static const String anonKey = 'sb_publishable_dQKpT8DuFkNZXSMGTsXJoA_Hm1Sb4rU'; // GANTI INI!

  /// Initialize Supabase
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
      debug: true, // Set false untuk production
    );

    if (kDebugMode) {
      print('✅ Supabase initialized successfully!');
      print('URL: $url');
    }
  }

  /// Get Supabase client instance
  static SupabaseClient get client => Supabase.instance.client;

  /// Get Auth instance
  static GoTrueClient get auth => Supabase.instance.client.auth;
}
