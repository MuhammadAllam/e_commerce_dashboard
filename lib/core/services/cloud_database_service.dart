import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../firebase_options.dart';

class CloudDatabaseService {
  CloudDatabaseService._();

  static Future<void> init() async {
    await _initSupabase();
    await _initFirebase();
  }

  static Future<void> _initSupabase() async {
    const url = 'https://pvsawrtpvlzzqdvtdjjc.supabase.co';
    const key =
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InB2c2F3cnRwdmx6enFkdnRkampjIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc1NjA2NzI5MSwiZXhwIjoyMDcxNjQzMjkxfQ.LIV2x_k_hUx6omoxa8gsJpecS20ks_NHkAguEahRNaU';

    await Supabase.initialize(
      url: url,
      anonKey: key,
    );
  }

  static Future<void> _initFirebase() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
}
