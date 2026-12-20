import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'flag_source.g.dart';

/// Loads every row of the table `feature_flags`, and throws when the server
/// can't be reached.
typedef FlagSource = Future<List<Map<String, Object?>>> Function();

const _timeout = Duration(seconds: 15);

/// Where the switches come from. Tests replace it, because they have no
/// internet.
@Riverpod(keepAlive: true)
FlagSource flagSource(Ref ref) {
  return () => Supabase.instance.client
      .from('feature_flags')
      .select('key, enabled, plan_required, min_app_version')
      .timeout(_timeout);
}
