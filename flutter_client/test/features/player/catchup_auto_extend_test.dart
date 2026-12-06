import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/features/player/catchup_auto_extend.dart';
import 'package:m3u_tv/features/player/catchup_timeline.dart';

void main() {
  final programStart = DateTime.utc(2026, 10, 1, 20);
  final programEnd = DateTime.utc(2026, 10, 1, 21);
  final airingEnd = programEnd.add(const Duration(hours: 1));

  final airingMetadata = <String, Object?>{
    'airing': true,
    'program_end_real': airingEnd.toIso8601String(),
  };

  final catchup = CatchupTimeline(
    programStart: programStart,
    programEnd: programEnd,
  );

  test('reopens at the minute of the current position with the longer window',
      () {
    final now = programEnd.add(const Duration(minutes: 10));
    final reopened = <(CatchupTimeline, String)>[];

    final extended = autoExtendCatchup(
      catchup: catchup,
      metadata: airingMetadata,
      // Within the archived hour: positionOf clamps past-the-end positions.
      currentStreamPosition: const Duration(minutes: 25, seconds: 40),
      now: now,
      resolveUrl: (start, length) => 'https://host/timeshift?at=$start',
      reopen: (timeline, url) async => reopened.add((timeline, url)),
    );

    expect(extended, isTrue);
    final (timeline, url) = reopened.single;
    expect(timeline.programStart, programStart);
    expect(timeline.streamStart, programStart.add(const Duration(minutes: 25)),
        reason: 'floored to the minute');
    expect(
      timeline.programEnd,
      now.add(CatchupTimeline.extensionLookahead),
      reason: 'lookahead past now while the show airs',
    );
    expect(url, contains('at=${programStart.toUtc().add(const Duration(minutes: 25))}'));
  });

  test('ignores non-airing playback', () {
    expect(
      autoExtendCatchup(
        catchup: catchup,
        metadata: const <String, Object?>{},
        currentStreamPosition: Duration.zero,
        now: programEnd,
        resolveUrl: (_, _) => 'https://host/timeshift',
        reopen: (_, _) async {},
      ),
      isFalse,
    );
  });

  test('ignores metadata without a real end', () {
    expect(
      autoExtendCatchup(
        catchup: catchup,
        metadata: const <String, Object?>{'airing': true},
        currentStreamPosition: Duration.zero,
        now: programEnd,
        resolveUrl: (_, _) => 'https://host/timeshift',
        reopen: (_, _) async {},
      ),
      isFalse,
    );
  });

  test('declines when the archive already covers the show', () {
    // The archive's window already reaches the real end: extensionEnd is
    // null (no growth), nothing to reopen.
    final full = CatchupTimeline(
      programStart: programStart,
      programEnd: airingEnd,
    );
    expect(
      autoExtendCatchup(
        catchup: full,
        metadata: airingMetadata,
        currentStreamPosition: Duration.zero,
        now: airingEnd.add(const Duration(hours: 2)),
        resolveUrl: (_, _) => 'https://host/timeshift',
        reopen: (_, _) async {},
      ),
      isFalse,
    );
  });

  test('declines when no url can be resolved', () {
    expect(
      autoExtendCatchup(
        catchup: catchup,
        metadata: airingMetadata,
        currentStreamPosition: Duration.zero,
        now: programEnd.add(const Duration(minutes: 10)),
        resolveUrl: (_, _) => null,
        reopen: (_, _) async {},
      ),
      isFalse,
    );
  });

  test('declines without a catchup timeline', () {
    expect(
      autoExtendCatchup(
        catchup: null,
        metadata: airingMetadata,
        currentStreamPosition: Duration.zero,
        now: programEnd.add(const Duration(minutes: 10)),
        resolveUrl: (_, _) => 'https://host/timeshift',
        reopen: (_, _) async {},
      ),
      isFalse,
    );
  });
}
