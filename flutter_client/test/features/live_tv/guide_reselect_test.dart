// FORK: unit tests for the guide re-selection helpers (see
// lib/features/live_tv/guide_reselect.dart).
import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/features/live_tv/guide_reselect.dart';
import 'package:m3u_tv/services/domain_models.dart';

void main() {
  group('categoryForChannel', () {
    const news = Category(id: '10', name: 'News');
    const sports = Category(id: '12', name: 'Sports');

    test('returns the tab matching the channel primary group', () {
      const channel = Channel(
        id: 1,
        name: 'BBC One',
        streamUrl: 'http://example.com/1.m3u8',
        categoryId: '10',
      );
      expect(categoryForChannel(channel, [sports, news]), news);
    });

    test('null when the channel has no group', () {
      const channel = Channel(
        id: 1,
        name: 'ESPN',
        streamUrl: 'http://example.com/3.m3u8',
      );
      expect(categoryForChannel(channel, [news]), isNull);
    });

    test('null when no tab exists for the group', () {
      const channel = Channel(
        id: 1,
        name: 'BBC One',
        streamUrl: 'http://example.com/1.m3u8',
        categoryId: '99',
      );
      expect(categoryForChannel(channel, [news]), isNull);
    });
  });
}
