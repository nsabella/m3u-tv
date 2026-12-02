import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/services/favorites_service.dart';

void main() {
  test('replaceAll preserves the incoming order, not sorted', () async {
    final service = FavoritesService();
    await service.replaceAll([9, 3, 5]);
    expect(await service.all(), [9, 3, 5]);
  });

  test('add appends at the end; remove keeps the remaining order', () async {
    final service = FavoritesService();
    await service.replaceAll([9, 3, 5]);
    await service.add(1);
    expect(await service.all(), [9, 3, 5, 1]);
    await service.remove(3);
    expect(await service.all(), [9, 5, 1]);
  });

  test('toggle appends a new favorite at the end', () async {
    final service = FavoritesService();
    await service.replaceAll([9, 3, 5]);
    await service.toggle(7);
    expect(await service.all(), [9, 3, 5, 7]);
    await service.toggle(7);
    expect(await service.all(), [9, 3, 5]);
  });

  test('isFavorite works against the ordered set', () async {
    final service = FavoritesService();
    await service.replaceAll([9, 3, 5]);
    expect(await service.isFavorite(3), isTrue);
    expect(await service.isFavorite(4), isFalse);
  });
}
