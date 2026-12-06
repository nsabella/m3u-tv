import 'dart:io';
import 'dart:typed_data';

import 'package:m3u_tv/services/xtream_http_transport_common.dart';
import 'package:m3u_tv/services/xtream_redirect.dart';
import 'package:m3u_tv/services/xtream_service.dart';

XtreamTransport createDefaultXtreamTransport() {
  // Bounds only the socket connect (the OS default runs to a minute or more
  // against an unreachable host). Deliberately no response timeout: this
  // client also downloads whole catalogs, which a large playlist can take a
  // long time to generate.
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  return (XtreamRequest request) => _send(client, request);
}

/// Sends the request via the manual POST-redirect loop
/// (see xtream_redirect.dart — FORK, dart:io does not follow POST bodies
/// across redirects).
Future<Object?> _send(HttpClient client, XtreamRequest request) async {
  final result = await sendFollowingPostRedirects(
    initialUri: buildXtreamUri(request),
    method: request.method,
    headers: request.headers,
    postBody: xtreamPostBody(request.method, request.body),
    opener: defaultXtreamRequestOpener(client),
  );
  final response = result.response;
  final uri = result.uri;

  // Kept as bytes: decoding to a String here would run the UTF-8 pass for a
  // whole catalog on the UI isolate, then copy the String to the parse
  // isolate.
  final body = BytesBuilder(copy: false);
  await response.forEach(body.add);
  return handleXtreamResponse(
    request: request,
    uri: uri,
    statusCode: response.statusCode,
    reasonPhrase: response.reasonPhrase,
    bytes: body.takeBytes(),
  );
}
