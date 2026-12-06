import 'dart:convert';
import 'dart:io';

import 'package:m3u_tv/services/xtream_service.dart';

/// FORK: dart:io never re-sends a request body across redirects (GET/HEAD
/// only per the SDK docs, and 307/308 are not followed for other methods at
/// all, dart-lang/sdk#54001). Upstream still relies on the automatic
/// behavior; on merges, re-check that `xtream_http_transport_io.dart` still
/// routes its send through this file.
///
/// A POST that hits an http->https 308 redirect therefore came back as an
/// empty-bodied 308 and callers saw "unexpected response" instead of the
/// endpoint's result — e.g. schedule_dvr through a reverse proxy that
/// redirects to TLS. The manual loop below replays the identical POST
/// (headers + JSON body) at each Location, stopping at a non-3xx response,
/// a missing Location, a redirect to another host (the credentials live in
/// the query string), or the hop cap. GETs keep the default automatic
/// following, which is correct for them.
const int xtreamMaxRedirectHops = 8;

/// Opens a request to [uri] for the given HTTP method ('POST' or 'GET').
/// Injected so tests can drive the loop with a fake client.
typedef XtreamRequestOpener = Future<HttpClientRequest> Function(
  Uri uri,
  String method,
);

/// The final HTTP response plus the URI it was received from.
class XtreamRedirectResult {
  const XtreamRedirectResult({required this.response, required this.uri});

  final HttpClientResponse response;
  final Uri uri;
}

/// Sends [method] to [initialUri] with [headers] and (for POSTs) the JSON
/// body [postBody], following redirects manually as described above.
///
/// Throws [XtreamHttpException] when the loop ends on a 3xx response: no
/// Location header, a cross-host redirect, or the hop cap. The statusCode
/// of the last response is preserved on the exception.
Future<XtreamRedirectResult> sendFollowingPostRedirects({
  required Uri initialUri,
  required String method,
  required Map<String, String> headers,
  required List<int>? postBody,
  required XtreamRequestOpener opener,
}) async {
  var current = initialUri;
  HttpClientResponse? response;
  for (var hop = 0; hop < xtreamMaxRedirectHops; hop++) {
    final httpRequest = await opener(current, method);
    if (method == 'POST') httpRequest.followRedirects = false;

    for (final header in headers.entries) {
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
      method: method,
      uri: current,
      serverMessage: 'Too many redirects',
    );
  }

  return XtreamRedirectResult(response: response, uri: current);
}

/// Builds the opener for a real [HttpClient]: POSTs use postUrl, everything
/// else getUrl. This is the only dart:io-specific piece; the loop itself
/// above is client-agnostic.
XtreamRequestOpener defaultXtreamRequestOpener(HttpClient client) {
  return (Uri uri, String method) =>
      method == 'POST' ? client.postUrl(uri) : client.getUrl(uri);
}

/// Encodes a request body as the POST payload bytes the transport used to
/// build inline (UTF-8 JSON), or null for GETs / empty bodies.
List<int>? xtreamPostBody(String method, Map<String, Object?> body) {
  if (method != 'POST' || body.isEmpty) return null;
  return utf8.encode(jsonEncode(body));
}
