import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart';

/// Downloads files and keeps them for [_keptFor] without asking the server
/// whether they have changed, whatever the server says.
///
/// Only for files whose address changes together with their content.
class LongKeptFiles extends FileService {
  new(this._client);

  static const _keptFor = Duration(days: 30);

  final Client _client;

  @override
  Future<FileServiceResponse> get(
    String url, {
    Map<String, String>? headers,
  }) async {
    final request = Request('GET', Uri.parse(url));
    request.headers.addAll(headers ?? const {});

    return _LongKept(await _client.send(request));
  }
}

class _LongKept extends HttpGetResponse {
  new(super._response);

  final DateTime _receivedAt = DateTime.now();

  @override
  DateTime get validTill => _receivedAt.add(LongKeptFiles._keptFor);
}
