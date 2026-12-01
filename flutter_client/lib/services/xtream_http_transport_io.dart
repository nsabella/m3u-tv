import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:m3u_tv/services/xtream_http_transport_common.dart';
import 'package:m3u_tv/services/xtream_service.dart';

XtreamTransport createDefaultXtreamTransport() {
  // Bounds only the socket connect (the OS default runs to a minute or more
  // against an unreachable host). Deliberately no response timeout: this
  // client also downloads whole catalogs, which a large playlist can take a
  // long time to generate.
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  return (XtreamRequest request) => _send(client, request);
}

const int _maxRedirectHops = 8;

/// Sends the request, following redirects manually for POSTs.
///
/// dart:io's automatic redirect handling (GET/HEAD only, per the SDK docs)
/// never re-sends a request body, and does not follow 307/308 at all for
/// other methods (dart-lang/sdk#54001). A POST that hits an http->https
/// 308 redirect therefore came back as an empty-bodied 308 and callers saw
/// "unexpected response" instead of the endpoint's result — e.g.
/// schedule_dvr through a reverse proxy that redirects to TLS. The manual
/// loop replays the identical POST (headers + JSON body) at each Location,
/// stopping at a non-3xx response, a missing Location, a redirect to
/// another host (the credentials live in the query string), or the hop cap.
/// GETs keep the default automatic following, which is correct for them.
Future<Object?> _send(HttpClient client, XtreamRequest request) async {
  final postBody = request.method == 'POST' && request.body.isNotEmpty
      ? utf8.encode(jsonEncode(request.body))
      : null;

  var current = buildXtreamUri(request);
  HttpClientResponse? response;
  for (var hop = 0; hop < _maxRedirectHops; hop++) {
    final httpRequest = request.method == 'POST'
        ? await client.postUrl(current)
        : await client.getUrl(current);
    if (request.method == 'POST') httpRequest.followRedirects = false;

    for (final header in request.headers.entries) {
      httpRequest.headers.set(header.key, header.value);
    }

    if (postBody != null) {
      httpRequest.headers.contentType = ContentType.json;
      httpRequest
        ..contentLength = postBody.length
        ..add(postBody);
    }

    response = await httpRequest.close();
    if (response.statusCode ~/ 100 != 3) break;

    final location = response.headers.value(HttpHeaders.locationHeader);
    if (location == null) break;
    final target = current.resolve(location);
    if (target.host.toLowerCase() != current.host.toLowerCase()) break;
    current = target;
  }

  if (response == null || response.statusCode ~/ 100 == 3) {
    throw XtreamHttpException(
      statusCode: response?.statusCode ?? HttpStatus.badRequest,
      reasonPhrase: response?.reasonPhrase,
      method: request.method,
      uri: current,
      serverMessage: 'Too many redirects',
    );
  }

  // Kept as bytes: decoding to a String here would run the UTF-8 pass for a
  // whole catalog on the UI isolate, then copy the String to the parse
  // isolate.
  final body = BytesBuilder(copy: false);
  await response.forEach(body.add);
  return handleXtreamResponse(
    request: request,
    uri: current,
    statusCode: response.statusCode,
    reasonPhrase: response.reasonPhrase,
    bytes: body.takeBytes(),
  );
}
