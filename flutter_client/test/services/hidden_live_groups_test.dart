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

  test('filterHiddenLiveCategories keeps unrelated categories untouched', () {
    final categories = [
      const Category(id: '4', name: 'US| ENTERTAINMENT'),
      const Category(id: '253', name: 'US| PRIME'),
    ];

    expect(filterHiddenLiveCategories(categories), categories);
  });

  test('hidden group NAMES match exactly, not as substrings', () {
    final categories = [
      const Category(id: '270', name: 'Go-To Channels'),
      const Category(id: '4', name: 'US| ENTERTAINMENT'),
    ];

    final visible = filterHiddenLiveCategories(categories);

    expect(visible.map((c) => c.name), ['US| ENTERTAINMENT']);
  });
}
