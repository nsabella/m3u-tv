import 'package:http/http.dart' as http;

/// FORK: dart:io only follows redirects for GET/HEAD — a POST that hits an
/// http -> https 308 comes back as the bare redirect with an empty body
/// (dart-lang/sdk#54001). `package:http`'s IOClient passes `followRedirects`
/// straight through to dart:io, so every non-GET made through `ApiClient`
/// (device pairing's `/api/device/code`, push notifications, comskip, ...)
/// fails the same way when the editor is reached through a TLS-terminating
/// reverse proxy such as tv.sabella.qzz.io.
///
/// The loop below replays the identical request (method, headers, body) at
/// each same-host `Location`, stopping at a non-3xx response, a missing
/// `Location`, a redirect to another host (credentials and tokens live in
/// URLs and headers, so they are never replayed against a host the caller
/// did not name), or the hop cap. GETs are left to dart:io's own automatic
/// following, which is correct for them and must keep working for cross-host
/// redirects (subtitle downloads and similar).
///
/// `xtream_redirect.dart` is the dart:io twin of this loop for the Xtream
/// transport; keep the two in shape agreement.
const int httpMaxBodyRedirectHops = 8;

/// Builds a fresh request for [uri]. A package:http request can only be
/// sent once, so every hop needs a new one with the body re-applied.
typedef HttpRequestBodyFactory = http.Request Function(Uri uri);

typedef HttpRequestSender =
    Future<http.StreamedResponse> Function(http.Request request);

/// The final response plus the URI it actually came from.
class HttpRedirectResult {
  const HttpRedirectResult({required this.response, required this.uri});

  final http.StreamedResponse response;
  final Uri uri;

  /// True when the loop stopped on a redirect it refused to follow; callers
  /// see the 3xx itself, with whatever body the server sent.
  bool get isUnfollowedRedirect => response.statusCode ~/ 100 == 3;
}

/// Sends [buildRequest]'s request to [initialUri], following same-host
/// redirects manually so the body survives each hop.
Future<HttpRedirectResult> sendFollowingBodyRedirects({
  required Uri initialUri,
  required HttpRequestBodyFactory buildRequest,
  required HttpRequestSender send,
}) async {
  var current = initialUri;
  late http.StreamedResponse response;
  for (var hop = 0; hop < httpMaxBodyRedirectHops; hop++) {
    // followRedirects is off so dart:io hands back the 3xx instead of
    // dropping the body and continuing as a GET.
    response = await send(buildRequest(current)..followRedirects = false);
    if (response.statusCode ~/ 100 != 3) break;

    final location = response.headers['location'];
    if (location == null) break;
    final target = current.resolve(location);
    if (target.host.toLowerCase() != current.host.toLowerCase()) break;
    if (hop + 1 >= httpMaxBodyRedirectHops) break;

    // Release the connection before replaying; the redirect body is unused.
    await response.stream.drain<void>();
    current = target;
  }
  return HttpRedirectResult(response: response, uri: current);
}
