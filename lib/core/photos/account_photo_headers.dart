import 'package:mise/core/env/env.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

/// Says who asks for a photo in one of our private buckets. The server gives
/// it only to people who may see it.
Map<String, String> accountPhotoHeaders() {
  final session = Supabase.instance.client.auth.currentSession;

  return {
    'apikey': Env.supabasePublishableKey,
    if (session != null) 'Authorization': 'Bearer ${session.accessToken}',
  };
}
