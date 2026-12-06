import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/services/xtream_redirect.dart';
import 'package:m3u_tv/services/xtream_service.dart';

void main() {
  // Fakes for dart:io's abstract HttpClientRequest/HttpClientResponse/
  // HttpHeaders. Only the surface the redirect loop touches behaves; the
  // rest throws UnsupportedError (via noSuchMethod) to catch unexpected
  // reliance on it.
  group('sendFollowingPostRedirects', () {
    test('POST with empty body is sent without a payload (no replay crash)',
        () async {
      final client = FakeHttpClient(responses: [FakeResponse(200, body: 'ok')]);
      final result = await sendFollowingPostRedirects(
        initialUri: Uri.parse('https://host/player_api.php'),
        method: 'POST',
        headers: const {},
        postBody: null,
        opener: client.opener,
      );
      expect(result.response.statusCode, 200);
      expect(result.uri, Uri.parse('https://host/player_api.php'));
    });

    test('308 redirect replays the POST with identical body and headers',
        () async {
      final body = Uint8List.fromList(utf8.encode('{"action":"schedule_dvr"}'));
      final client = FakeHttpClient(responses: [
        FakeResponse(308, location: 'https://host/player_api.php?moved=1'),
        FakeResponse(200, body: '{"ok":true}'),
      ]);
      final result = await sendFollowingPostRedirects(
        initialUri: Uri.parse('http://host/player_api.php'),
        method: 'POST',
        headers: const {'X-Token': 'abc'},
        postBody: body,
        opener: client.opener,
      );

      expect(result.response.statusCode, 200);
      expect(result.uri, Uri.parse('https://host/player_api.php?moved=1'));

      final replay = client.requests[1];
      expect(replay.followRedirects, isFalse);
      expect(replay.headers.value('X-Token'), 'abc');
      expect(replay.headers.value(HttpHeaders.contentTypeHeader),
          'application/json; charset=utf-8');
      expect(replay.body, body);
    });

    test('200 on the first shot is returned without a replay', () async {
      final client = FakeHttpClient(responses: [FakeResponse(200, body: 'ok')]);
      final result = await sendFollowingPostRedirects(
        initialUri: Uri.parse('https://host/player_api.php'),
        method: 'POST',
        headers: const {},
        postBody: const [1],
        opener: client.opener,
      );
      expect(result.response.statusCode, 200);
      expect(client.requests, hasLength(1));
    });

    test('3xx with no Location header throws and keeps the status code',
        () async {
      final client = FakeHttpClient(responses: [FakeResponse(302)]);
      await expectLater(
        sendFollowingPostRedirects(
          initialUri: Uri.parse('https://host/player_api.php'),
          method: 'POST',
          headers: const {},
          postBody: const [1],
          opener: client.opener,
        ),
        throwsA(
          isA<XtreamHttpException>()
              .having((e) => e.statusCode, 'statusCode', 302)
              .having((e) => e.method, 'method', 'POST'),
        ),
      );
      expect(
        client.requests,
        hasLength(1),
        reason: 'no replay without a Location header',
      );
    });

    test('cross-host redirect is not followed (credentials in query string)',
        () async {
      final client = FakeHttpClient(responses: [
        FakeResponse(308, location: 'https://other.example/player_api.php'),
      ]);
      await expectLater(
        sendFollowingPostRedirects(
          initialUri: Uri.parse('https://host/player_api.php'),
          method: 'POST',
          headers: const {},
          postBody: const [1],
          opener: client.opener,
        ),
        throwsA(isA<XtreamHttpException>()),
      );
      expect(client.requests, hasLength(1));
    });

    test('hop cap ends the loop with the last 3xx status code', () async {
      final client = FakeHttpClient(responses: [
        for (var i = 0; i < xtreamMaxRedirectHops + 3; i++)
          FakeResponse(308, location: '/player_api.php?hop=$i'),
      ]);
      await expectLater(
        sendFollowingPostRedirects(
          initialUri: Uri.parse('https://host/player_api.php'),
          method: 'POST',
          headers: const {},
          postBody: const [1],
          opener: client.opener,
        ),
        throwsA(
          isA<XtreamHttpException>()
              .having((e) => e.statusCode, 'statusCode', 308),
        ),
      );
      // The cap bounds the number of sends, no more.
      expect(client.requests, hasLength(xtreamMaxRedirectHops));
    });

    test('GET does not disable automatic redirects', () async {
      final client = FakeHttpClient(responses: [FakeResponse(200, body: 'ok')]);
      final result = await sendFollowingPostRedirects(
        initialUri: Uri.parse('https://host/player_api.php'),
        method: 'GET',
        headers: const {},
        postBody: null,
        opener: client.opener,
      );
      expect(result.response.statusCode, 200);
      expect(client.requests.single.followRedirects, isTrue);
    });
  });
}

class FakeHttpClient {
  FakeHttpClient({required this.responses});

  final List<FakeResponse> responses;
  final List<FakeRequest> requests = [];
  int next = 0;

  Future<HttpClientRequest> opener(Uri uri, String method) {
    final response = responses[next++];
    final request = FakeRequest(
      uri: uri,
      method: method,
      response: response,
    );
    requests.add(request);
    return Future.value(request);
  }
}

class FakeRequest implements HttpClientRequest {
  FakeRequest({required this.uri, required this.method, required this.response});

  @override
  final Uri uri;
  @override
  final String method;
  final FakeResponse response;
  final FakeHttpHeaders _headers = FakeHttpHeaders();
  final List<int> body = [];
  @override
  bool followRedirects = true;

  final _done = Completer<HttpClientResponse>();

  @override
  Future<HttpClientResponse> get done => _done.future;

  @override
  Future<HttpClientResponse> close() {
    // Mirror dart:io: the response stream only completes once the body
    // (written before close) has been consumed.
    _done.complete(response);
    return _done.future;
  }

  @override
  void add(List<int> data) => body.addAll(data);

  @override
  int get contentLength => body.length;
  @override
  set contentLength(int value) {}

  @override
  HttpHeaders get headers => _headers;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

class FakeResponse extends Stream<List<int>> implements HttpClientResponse {
  FakeResponse(this.statusCode, {this.location, Object body = const []})
      : _body = Stream<List<int>>.fromIterable([
          body is String ? utf8.encode(body) : List<int>.from(body as List),
        ]);

  @override
  final int statusCode;
  final String? location;
  final Stream<List<int>> _body;

  @override
  String get reasonPhrase => 'fake';

  @override
  HttpHeaders get headers => FakeHttpHeaders(location: location);

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return _body.listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  @override
  Future<HttpClientResponse> redirect([
    String? method,
    Uri? url,
    bool? followLoops,
  ]) => throw UnsupportedError('fake');

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

class FakeHttpHeaders implements HttpHeaders {
  FakeHttpHeaders({this.location});

  final String? location;
  final Map<String, List<String>> _values = {};
  ContentType? _contentType;

  @override
  void set(String name, Object value, {bool preserveHeaderCase = false}) {
    _values[name.toLowerCase()] = ['$value'];
  }

  @override
  void add(String name, Object value, {bool preserveHeaderCase = false}) =>
      _values.putIfAbsent(name.toLowerCase(), () => []).add('$value');

  @override
  String? value(String name) {
    if (name == HttpHeaders.locationHeader) return location;
    final values = _values[name.toLowerCase()];
    return values == null || values.isEmpty ? null : values.first;
  }

  List<String> values(String name) => _values[name.toLowerCase()] ?? const [];

  @override
  set contentType(ContentType? value) {
    _contentType = value;
    // Keep the raw map in sync so value()/set() agree with the typed
    // property, like the real implementation does.
    if (value != null) _values['content-type'] = [value.toString()];
  }

  @override
  ContentType? get contentType => _contentType;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}
