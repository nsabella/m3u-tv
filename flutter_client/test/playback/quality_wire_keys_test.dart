// FORK: quality badges — the raw detection keys (videoWidth/videoHeight/
// videoFps/audioChannelCount) ride alongside videoAspectRatio on every
// native event wire map; these tests pin the parse + reduce path for the
// Media3 and Apple-mpv event types.

import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/playback/android_playback_adapter.dart';
import 'package:m3u_tv/playback/mpv_native_event.dart';
import 'package:m3u_tv/playback/playback_capabilities.dart';
import 'package:m3u_tv/playback/player_adapter.dart';

void main() {
  const source = PlaybackSource(uri: 'https://example.com/live.m3u8');

  group('AndroidMedia3Event', () {
    test('parses quality badge keys from map', () {
      final event = AndroidMedia3Event.fromMap(<String, Object?>{
        'type': 'playing',
        'videoWidth': 1920,
        'videoHeight': 1080,
        'videoFps': 25.0,
        'audioChannelCount': 6,
      });

      expect(event.videoWidth, 1920);
      expect(event.videoHeight, 1080);
      expect(event.videoFps, 25.0);
      expect(event.audioChannelCount, 6);
    });

    // The Media3 adapter's `_handleNativeEvent` forwards these fields via
    // the same copyWith path exercised in player_screen_test.dart's badge
    // tests, so no separate reduce test is needed here.
  });

  group('MpvNativeEvent', () {
    test('parses quality badge keys from map', () {
      final event = MpvNativeEvent.fromMap(<String, Object?>{
        'viewId': 1,
        'sequence': 1,
        'kind': 'FILE_LOADED',
        'videoWidth': 3840.0,
        'videoHeight': 2160.0,
        'videoFps': 59.94,
        'audioChannelCount': 2,
      });

      expect(event.videoWidth, 3840);
      expect(event.videoHeight, 2160);
      expect(event.videoFps, 59.94);
      expect(event.audioChannelCount, 2);
    });

    test('fileLoaded reducer forwards quality values onto the state', () {
      final event = MpvNativeEvent.fromMap(<String, Object?>{
        'viewId': 1,
        'sequence': 1,
        'kind': 'FILE_LOADED',
        'videoWidth': 3840.0,
        'videoHeight': 2160.0,
        'videoFps': 59.94,
        'audioChannelCount': 2,
      });
      const base = PlaybackState(
        backend: PlaybackBackend.appleMpvNative,
        status: PlaybackStatus.loading,
      );

      final reduced = MpvNativeEventReducer.reduce(
        base,
        event,
        source,
        backend: PlaybackBackend.appleMpvNative,
      );

      expect(reduced.videoWidth, 3840);
      expect(reduced.videoHeight, 2160);
      expect(reduced.videoFps, 59.94);
      expect(reduced.audioChannelCount, 2);
    });
  });
}
