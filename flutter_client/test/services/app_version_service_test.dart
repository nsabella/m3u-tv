import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:m3u_tv/services/api_client.dart';
import 'package:m3u_tv/services/apk_update_service.dart';
import 'package:m3u_tv/services/app_version_service.dart';
import 'package:m3u_tv/services/secure_storage.dart';

AppVersionService _serviceReporting(String remoteVersion) => AppVersionService(
  apiClient: ApiClient(
    client: MockClient(
      (_) async =>
          http.Response('name: m3u_tv\nversion: $remoteVersion\n', 200),
    ),
  ),
);

/// Pretends the install is a sideload build polling a feed that serves
/// [release], so check() takes the in-app-update path.
class _FakeApkUpdates extends ApkUpdateService {
  _FakeApkUpdates(this.release) : super(enabled: false);

  final ApkRelease release;

  @override
  Future<bool> canSelfUpdate() async => true;

  @override
  Future<ApkRelease?> latestRelease() async => release;
}

ApkRelease _releaseNamed(String version) => ApkRelease(
  version: version,
  apkName: 'm3u-tv-v$version-android.apk',
  apkUrl: Uri.parse('https://example.com/m3u-tv-v$version-android.apk'),
  checksumUrl: Uri.parse(
    'https://example.com/m3u-tv-v$version-android.apk.sha256',
  ),
);

/// The version bundled pubspec.yaml carries, e.g. `1.4.1-nsab.1` (this
/// scheme's tests are relative to it, so they keep passing across bumps).
Future<String> _installedVersion() =>
    _serviceReporting('0.0.0').currentVersion().then((v) => v!);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the bundled version keeps its -nsab.N suffix and drops the build', () async {
    final current = await _installedVersion();
    expect(current, startsWith('1.4.'));
    expect(current, contains('-nsab.'));
    expect(current, isNot(contains('+')));
  });

  test('a newer release is new once, and unread until marked read', () async {
    final storage = InMemorySecureStorage();
    final service = _serviceReporting('999.0.0');

    final first = await service.updateNotice(storage);
    expect(first?.version, '999.0.0');
    expect(first?.isNew, isTrue);
    expect(first?.isRead, isFalse);

    final relaunch = await service.updateNotice(storage);
    expect(relaunch?.isNew, isFalse);
    expect(relaunch?.isRead, isFalse);

    await service.markNoticeRead(storage, '999.0.0');
    expect((await service.updateNotice(storage))?.isRead, isTrue);

    final next = await _serviceReporting('999.0.1').updateNotice(storage);
    expect(next?.isNew, isTrue);
    expect(next?.isRead, isFalse);
  });

  test('no notice when the installed version is current', () async {
    expect(
      await _serviceReporting('0.0.1').updateNotice(InMemorySecureStorage()),
      isNull,
    );
  });

  test('no notice when the remote check fails', () async {
    final service = AppVersionService(
      apiClient: ApiClient(
        client: MockClient((_) async => http.Response('', 500)),
      ),
    );
    expect(await service.updateNotice(InMemorySecureStorage()), isNull);
  });

  group('fork (nsab) version comparison', () {
    test('a release one nsab ahead of the install is offered', () async {
      final current = await _installedVersion();
      final dash = current.indexOf('-nsab.');
      expect(dash, greaterThan(0), reason: 'pubspec carries -nsab.N');
      final n = int.parse(current.substring(dash + '-nsab.'.length));
      final next = '${current.substring(0, dash)}-nsab.${n + 1}';

      final check = await AppVersionService(
        apkUpdates: _FakeApkUpdates(_releaseNamed(next)),
      ).check();
      expect(check.updateAvailable, isTrue);
      expect(check.latestVersion, next);
      expect(check.installableRelease?.apkName, 'm3u-tv-v$next-android.apk');
    });

    test('a plain upstream release of the same base is not newer', () async {
      final current = await _installedVersion();
      final base = current.split('-nsab.').first;

      final check = await AppVersionService(
        apkUpdates: _FakeApkUpdates(_releaseNamed(base)),
      ).check();
      expect(check.updateAvailable, isFalse);
    });

    test('a base bump wins over any same-base fork number', () async {
      final current = await _installedVersion();
      final parts = current.split('-nsab.').first.split('.');
      final bumped = '${parts[0]}.${parts[1]}.${int.parse(parts[2]) + 1}';

      final check = await AppVersionService(
        apkUpdates: _FakeApkUpdates(_releaseNamed(bumped)),
      ).check();
      expect(check.updateAvailable, isTrue);
      expect(check.latestVersion, bumped);
    });

    test('multi-digit fork numbers compare numerically', () async {
      final current = await _installedVersion();
      final dash = current.indexOf('-nsab.');
      final n = int.parse(current.substring(dash + '-nsab.'.length));
      final base = current.substring(0, dash);

      final check = await AppVersionService(
        apkUpdates: _FakeApkUpdates(_releaseNamed('$base-nsab.${n + 10}')),
      ).check();
      expect(check.updateAvailable, isTrue);
    });
  });
}
