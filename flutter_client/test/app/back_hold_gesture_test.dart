import 'package:flutter/services.dart';
// KeyEventResult is declared in widgets (focus_manager.dart), not services.
import 'package:flutter/widgets.dart' show KeyEventResult;
import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/app/back_hold_gesture.dart';

// The machine is driven through handleKey directly: the real dispatch path
// (FocusManager's early key handler) is covered by the hold-Back tests in
// navigation_test.dart, and flutter_test's key simulator has no known
// physical key for goBack.
const _backDown = KeyDownEvent(
  physicalKey: PhysicalKeyboardKey.escape,
  logicalKey: LogicalKeyboardKey.goBack,
  timeStamp: Duration.zero,
);
const _backUp = KeyUpEvent(
  physicalKey: PhysicalKeyboardKey.escape,
  logicalKey: LogicalKeyboardKey.goBack,
  timeStamp: Duration.zero,
);

/// Counters around a [BackHoldGesture]; the closures are the app hooks the
/// shell injects (see AppShellState._backHoldGesture).
class _GestureHarness {
  _GestureHarness({this.canStart = true, this.echo = false}) {
    gesture = BackHoldGesture(
      threshold: threshold,
      canStart: () => canStart,
      onHoldFired: () => holdFires++,
      runDeferredBack: () {
        deferredBacks++;
        return true;
      },
      checkBackEcho: () => echo,
      seedShortcutEcho: () {
        // Stamps like the shell's _isBackEcho would; the gesture must only
        // reach it when a press is actually claimed (see the FORK: closed-
        // gate regression test below).
        seeded = true;
        return echo;
      },
    );
  }

  /// Whether the shell's structural gate (player closed, live TV route,
  /// screen's canInterceptHoldBack) would let a hold start.
  final bool canStart;

  /// Whether the shell's echo guard reports this key-down as the echo of a
  /// press the platform path already handled.
  final bool echo;

  /// Set when the gesture stamps the echo guard (claim/short-release
  /// paths only - never on an unclaimed key-down).
  bool seeded = false;

  /// Short threshold so the timer tests use real (fast) delays - the
  /// machine code is identical at any threshold.
  final Duration threshold = const Duration(milliseconds: 50);

  late final BackHoldGesture gesture;
  int holdFires = 0;
  int deferredBacks = 0;

  KeyEventResult repeat() => gesture.handleKey(
    const KeyRepeatEvent(
      physicalKey: PhysicalKeyboardKey.escape,
      logicalKey: LogicalKeyboardKey.goBack,
      timeStamp: Duration.zero,
    ),
  );

  KeyEventResult pressOtherKey() => gesture.handleKey(
    const KeyDownEvent(
      physicalKey: PhysicalKeyboardKey.arrowDown,
      logicalKey: LogicalKeyboardKey.arrowDown,
      timeStamp: Duration.zero,
    ),
  );
}

void main() {
  test('hold past the threshold fires once; key-up is swallowed', () async {
    final h = _GestureHarness();
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    await Future<void>.delayed(h.threshold + const Duration(milliseconds: 40));
    expect(h.holdFires, 1);
    expect(h.gesture.handleKey(_backUp), KeyEventResult.handled);
    expect(h.deferredBacks, 0);
  });

  test('early release runs the deferred back exactly once', () async {
    final h = _GestureHarness();
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    await Future<void>.delayed(h.threshold - const Duration(milliseconds: 20));
    expect(h.gesture.handleKey(_backUp), KeyEventResult.handled);
    expect(h.deferredBacks, 1);
    expect(h.holdFires, 0);
    await Future<void>.delayed(h.threshold + const Duration(milliseconds: 40));
    expect(h.holdFires, 0);
  });

  test('an echo-seeded key-down is dropped before the gate', () async {
    final h = _GestureHarness(echo: true);
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    expect(h.gesture.handleKey(_backUp), KeyEventResult.ignored);
    await Future<void>.delayed(h.threshold + const Duration(milliseconds: 40));
    expect(h.holdFires, 0);
    expect(h.deferredBacks, 0);
  });

  test('the gate saying no leaves the key alone', () async {
    final h = _GestureHarness(canStart: false);
    expect(h.gesture.handleKey(_backDown), KeyEventResult.ignored);
    expect(h.gesture.handleKey(_backUp), KeyEventResult.ignored);
    await Future<void>.delayed(h.threshold + const Duration(milliseconds: 40));
    expect(h.holdFires, 0);
    expect(h.deferredBacks, 0);
  });

  test('a lost key-up does not wedge the gesture', () {
    final h = _GestureHarness();
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    // Duplicate key-down while the first press is still pending.
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    expect(h.gesture.handleKey(_backUp), KeyEventResult.handled);
    expect(h.deferredBacks, 1);
    expect(h.holdFires, 0);
  });

  test('after a hold fired, a fresh press can start and release', () async {
    final h = _GestureHarness();
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    await Future<void>.delayed(h.threshold + const Duration(milliseconds: 40));
    expect(h.holdFires, 1);
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    expect(h.gesture.handleKey(_backUp), KeyEventResult.handled);
    expect(h.holdFires, 1);
    expect(h.deferredBacks, 1);
  });

  test('dispose cancels a pending hold', () async {
    final h = _GestureHarness();
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    h.gesture.dispose();
    await Future<void>.delayed(h.threshold + const Duration(milliseconds: 40));
    expect(h.holdFires, 0);
    expect(h.gesture.handleKey(_backUp), KeyEventResult.ignored);
  });

  test('key repeats are claimed only while a press is pending', () {
    final h = _GestureHarness();
    expect(h.repeat(), KeyEventResult.ignored);
    expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
    expect(h.repeat(), KeyEventResult.handled);
    h.gesture.dispose();
  });

  test('keys other than goBack are ignored and start nothing', () {
    final h = _GestureHarness();
    expect(h.pressOtherKey(), KeyEventResult.ignored);
    expect(
      h.gesture.handleKey(
        const KeyUpEvent(
          physicalKey: PhysicalKeyboardKey.arrowDown,
          logicalKey: LogicalKeyboardKey.arrowDown,
          timeStamp: Duration.zero,
        ),
      ),
      KeyEventResult.ignored,
    );
    // The unrelated press must not have claimed anything: a goBack key-up
    // finds no pending press.
    expect(h.gesture.handleKey(_backUp), KeyEventResult.ignored);
    expect(h.holdFires, 0);
    expect(h.deferredBacks, 0);
    h.gesture.dispose();
  });
  group('FORK: an unclaimed key-down must not stamp the echo guard', () {
    // Regression: _startPress used to probe the (stamping) echo guard
    // before the gate, so a goBack key-down with the gate closed - e.g. a
    // dialog open over the guide - stamped the guard; the platform
    // popRoute that followed ~180ms later was then dropped as its echo and
    // Back did nothing at all while the dialog was open.
    test('closed gate: key-down ignored, guard unstamped', () {
      final h = _GestureHarness(canStart: false);
      expect(h.gesture.handleKey(_backDown), KeyEventResult.ignored);
      expect(h.seeded, isFalse);
      expect(h.deferredBacks, 0);
      expect(h.holdFires, 0);
    });

    test('open gate: claiming stamps the guard', () {
      final h = _GestureHarness();
      expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
      expect(h.seeded, isTrue);
      h.gesture.dispose();
    });

    test('echo of a platform-handled back drops before the gate, unstamped',
        () {
      final h = _GestureHarness(echo: true);
      expect(h.gesture.handleKey(_backDown), KeyEventResult.handled);
      expect(h.seeded, isFalse);
      expect(h.deferredBacks, 0);
      expect(h.holdFires, 0);
    });
  });

}
