import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/services/hidden_live_groups.dart';

void main() {
  test('filterHiddenLiveCategories drops groups named in kHiddenLiveGroupNames', () {
    final categories = [
      const Category(id: '270', name: 'Go-To Channels'),
      const Category(id: '4', name: 'US| ENTERTAINMENT'),
      const Category(id: '253', name: 'US| PRIME'),
    ];

    final visible = filterHiddenLiveCategories(categories);

    expect(visible.map((c) => c.id), ['4', '253']);
  });

  test('filterHiddenLiveCategories keeps everything when no group is hidden', () {
    final categories = [
      const Category(id: '4', name: 'US| ENTERTAINMENT'),
      const Category(id: '253', name: 'US| PRIME'),
    ];

    expect(filterHiddenLiveCategories(categories), categories);
  });

  test('filterHiddenLiveChannels drops channels whose category is hidden', () {
    final categories = [
      const Category(id: '270', name: 'Go-To Channels'),
      const Category(id: '4', name: 'US| ENTERTAINMENT'),
    ];
    final channels = [
      const Channel(
        id: 460056,
        name: 'US| FOX 2 DETROIT MI (WJBK)',
        streamUrl: 'https://streams.example/live/173691.m3u8',
        categoryId: '270',
      ),
      const Channel(
        id: 226,
        name: 'US| HALLMARK HD',
        streamUrl: 'https://streams.example/live/45458.m3u8',
        categoryId: '4',
      ),
    ];

    final visible = filterHiddenLiveChannels(categories, channels);

    expect(visible.map((c) => c.id), [226]);
  });

  test('filterHiddenLiveChannels keeps uncategorized channels', () {
    final categories = [const Category(id: '270', name: 'Go-To Channels')];
    final channels = [
      const Channel(
        id: 7,
        name: 'Ungrouped',
        streamUrl: 'https://streams.example/live/7.m3u8',
      ),
    ];

    expect(filterHiddenLiveChannels(categories, channels), channels);
  });

  test('filterHiddenLiveChannels keeps all channels when nothing is hidden', () {
    final categories = [const Category(id: '4', name: 'US| ENTERTAINMENT')];
    final channels = [
      const Channel(
        id: 226,
        name: 'US| HALLMARK HD',
        streamUrl: 'https://streams.example/live/45458.m3u8',
        categoryId: '4',
      ),
    ];

    expect(filterHiddenLiveChannels(categories, channels), channels);
  });
}
