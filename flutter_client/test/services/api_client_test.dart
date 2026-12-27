import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:m3u_tv/services/api_client.dart';

void main() {
  final uri = Uri.parse('https://editor.example/api/tv/u/p/notifications');

  test('postJson sends a JSON body and decodes the reply', () async {
    late http.Request sent;
    final api = ApiClient(
      client: MockClient((request) async {
        sent = request;
        return http.Response(jsonEncode({'id': 7}), 200);
      }),
    );

    final body = await api.postJson(uri, {'log': 'x'}, headers: {'x-a': '1'});

    expect(body, {'id': 7});
    expect(sent.method, 'POST');
    expect(sent.headers['content-type'], startsWith('application/json'));
    expect(sent.headers['x-a'], '1');
    expect(jsonDecode(sent.body), {'log': 'x'});
  });

  test('an empty body decodes to null', () async {
    final api = ApiClient(
      client: MockClient((_) async => http.Response('', 204)),
    );
    expect(await api.getJson(uri), isNull);
  });

  test('an error status throws ApiException carrying the body', () async {
    final api = ApiClient(
      client: MockClient((_) async => http.Response('nope', 503)),
    );
    await expectLater(
      api.getJson(uri),
      throwsA(
        isA<ApiException>()
            .having((e) => e.statusCode, 'statusCode', 503)
            .having((e) => e.body, 'body', 'nope')
            .having((e) => e.uri, 'uri', uri),
      ),
    );
  });

  test('send returns error responses without throwing', () async {
    final api = ApiClient(
      client: MockClient(
        (_) async => http.Response('{"error":"authorization_pending"}', 400),
      ),
    );
    final response = await api.send('POST', uri, json: const {});
    expect(response.isError, isTrue);
    expect(await response.json(), {'error': 'authorization_pending'});
  });

  test('a stalled server times out', () async {
    final api = ApiClient(
      client: MockClient((_) => Completer<http.Response>().future),
      timeout: const Duration(milliseconds: 20),
    );
    await expectLater(api.getJson(uri), throwsA(isA<TimeoutException>()));
  });

  group('POST redirects (FORK: dart:io never replays bodies)', () {
    final httpUri = Uri.parse('http://editor.example/api/device/code');
    final httpsUri = Uri.parse('https://editor.example/api/device/code');

    test('a same-host 308 is followed with the body replayed', () async {
      final sent = <http.Request>[];
      final api = ApiClient(
        client: MockClient((request) async {
          sent.add(request);
          if (request.url.scheme == 'http') {
            return http.Response('', 308, headers: {'location': '$httpsUri'});
          }
          return http.Response(jsonEncode({'user_code': 'ABCD-1234'}), 200);
        }),
      );

      final response = await api.send(
        'POST',
        httpUri,
        json: const {'a': 1},
        headers: const {'x-a': '1'},
      );

      expect(response.statusCode, 200);
      expect(response.uri, httpsUri);
      expect(await response.json(), {'user_code': 'ABCD-1234'});
      expect(sent, hasLength(2));
      expect(sent.last.method, 'POST');
      expect(sent.last.url, httpsUri);
      expect(sent.last.headers['content-type'], startsWith('application/json'));
      expect(sent.last.headers['x-a'], '1');
      expect(jsonDecode(sent.last.body), {'a': 1});
    });

    test('a relative Location is resolved against the request URI', () async {
      final sent = <http.Request>[];
      final api = ApiClient(
        client: MockClient((request) async {
          sent.add(request);
          if (sent.length == 1) {
            return http.Response('', 307, headers: {'location': '/next'});
          }
          return http.Response('{}', 200);
        }),
      );

      final response = await api.send('DELETE', httpUri, json: const {});

      expect(response.uri, Uri.parse('http://editor.example/next'));
      expect(sent.last.url, Uri.parse('http://editor.example/next'));
    });

    test('a cross-host redirect is not followed', () async {
      final sent = <http.Request>[];
      final api = ApiClient(
        client: MockClient((request) async {
          sent.add(request);
          return http.Response(
            '',
            308,
            headers: {'location': 'https://elsewhere.example/x'},
          );
        }),
      );

      final response = await api.send('POST', httpUri, json: const {});

      expect(response.statusCode, 308);
      expect(response.uri, httpUri);
      expect(sent, hasLength(1));
    });

    test('a missing Location stops the loop', () async {
      var calls = 0;
      final api = ApiClient(
        client: MockClient((_) async {
          calls++;
          return http.Response('', 308);
        }),
      );

      final response = await api.send('POST', httpUri, json: const {});

      expect(response.statusCode, 308);
      expect(calls, 1);
    });

    test('the hop cap stops a redirect loop', () async {
      var calls = 0;
      final api = ApiClient(
        client: MockClient((request) async {
          calls++;
          return http.Response('', 308, headers: {'location': '$httpsUri'});
        }),
      );

      final response = await api.send('POST', httpUri, json: const {});

      expect(response.statusCode, 308);
      expect(calls, 8);
    });

    test('GETs keep dart:io automatic following (no manual loop)', () async {
      var calls = 0;
      final api = ApiClient(
        client: MockClient((_) async {
          calls++;
          return http.Response('', 308, headers: {'location': '$httpsUri'});
        }),
      );

      final response = await api.send('GET', httpUri);

      expect(response.statusCode, 308);
      expect(response.uri, httpUri);
      expect(calls, 1);
    });
  });
}
