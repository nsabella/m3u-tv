import 'dart:async';

import 'package:flutter/services.dart'
    show
        KeyDownEvent,
        KeyEvent,
        KeyRepeatEvent,
        KeyUpEvent,
        LogicalKeyboardKey;
// KeyEventResult is declared in widgets (focus_manager.dart), not services.
import 'package:flutter/widgets.dart' show KeyEventResult;

/// The shell's hold-Back-to-full-screen hooks, registered once from
/// LiveTvScreen.initState (same pattern as its onBackHandlerReady):
/// `canInterceptHoldBack` answers whether the gesture applies right now
/// (guide grid or its group strip focused - or, when the shell passes
/// `mainMenuFocused: true`, the app's main menu - with a healthy preview
/// playing); `expandPreview` opens the preview's channel full screen via the
/// seamless lend/handoff path (LiveTvScreen._watchLiveFromGuide). The shell
/// polls both; no preview state is published anywhere.
typedef EpgHoldBackHandler = ({
  bool Function({bool mainMenuFocused}) canInterceptHoldBack,
  bool Function() expandPreview,
});

/// TiviMate-style hold-Back gesture state machine (EPG guide preview →
/// full screen).
///
/// Claims a goBack key-down via the focus manager's early key handler so
/// neither Shortcuts nor the platform popRoute echo acts on the press until
/// key-up or the hold timer decides what it was: released before
/// [threshold] it runs exactly what a short press would have run (minus
/// the echo check, which the gesture seeds itself); held past it, the
/// press was a hold and [onHoldFired] runs instead, with the trailing
/// key-up swallowed.
///
/// All app decisions are injected as closures, so the machine itself only
/// knows about KeyEvents and Timers.
class BackHoldGesture {
  BackHoldGesture({
    this.threshold = const Duration(milliseconds: 500),
    required this.canStart,
    required this.onHoldFired,
    required this.runDeferredBack,
    required this.checkBackEcho,
    required this.seedShortcutEcho,
  });

  /// How long the key must stay down before the press counts as a hold.
  final Duration threshold;

  /// Whether the app would currently let a hold start (shell gate + the
  /// screen's canInterceptHoldBack).
  final bool Function() canStart;

  /// Runs when a claimed press has been held for [threshold].
  final void Function() onHoldFired;

  /// Runs when a claimed press is released before [threshold]; returns
  /// whether the deferred Back was consumed.
  final bool Function() runDeferredBack;

  /// Checks the shell's shortcut echo guard WITHOUT stamping it (see
  /// AppShellState's _isBackEchoPure): answers whether this key-down is the
  /// echo of a Back just handled via the platform path, so it can be
  /// dropped before the gate. Deliberately side-effect free: a pre-gate
  /// probe that stamps the guard would make the platform popRoute that
  /// follows an unclaimed press look like an echo and drop it, so Back
  /// would do nothing whenever the gate was closed (e.g. with a dialog
  /// open over the guide).
  /// FORK: the split into a pure check + a stamping seed is a fork fix for
  /// exactly that bug.
  final bool Function() checkBackEcho;

  /// Stamps the shell's shortcut echo guard (see AppShellState's
  /// _isBackEcho) when a press is claimed, so the platform popRoute that
  /// pairs with this key-down is dropped as its echo until key-up (or the
  /// hold) decides what the press was.
  final bool Function() seedShortcutEcho;

  _BackPress? _pending;

  KeyEventResult handleKey(KeyEvent event) {
    if (event.logicalKey != LogicalKeyboardKey.goBack) {
      return KeyEventResult.ignored;
    }
    if (event is KeyDownEvent) {
      return _startPress();
    }
    if (event is KeyRepeatEvent) {
      // Repeats of a held press are part of it. Repeats with no pending
      // press flow on (Shortcuts ignores repeats; nothing else listens
      // for goBack).
      return _pending != null ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    if (event is KeyUpEvent) {
      return _finishPress();
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _startPress() {
    // The echo of a Back just handled via the platform path (popRoute
    // arrived first): drop it before any gate. The probe is side-effect
    // free (see [checkBackEcho]); the guard is only stamped once the press
    // is actually claimed, below.
    if (checkBackEcho()) return KeyEventResult.handled;
    final pending = _pending;
    if (pending != null) {
      if (!pending.fired) {
        // The previous press's key-up was lost (window focus went away,
        // remote out of range). While it is still pending the key is
        // claimed; a key-up arriving later still resolves it.
        return KeyEventResult.handled;
      }
      // Once the hold has fired the press is over; a new one may start.
      _pending = null;
    }
    if (!canStart()) return KeyEventResult.ignored;
    // Claim the whole press now: Shortcuts never sees it, and the platform
    // popRoute that pairs with this key-down on Android is dropped as its
    // echo until key-up (or the hold) decides what the press was.
    seedShortcutEcho();
    _pending = _BackPress(Timer(threshold, _fireHold));
    return KeyEventResult.handled;
  }

  void _fireHold() {
    final pending = _pending;
    if (pending == null || pending.fired) return;
    pending
      ..timer = null
      ..fired = true;
    onHoldFired();
  }

  KeyEventResult _finishPress() {
    final pending = _pending;
    if (pending == null) return KeyEventResult.ignored;
    _pending = null;
    pending.timer?.cancel();
    if (pending.fired) {
      // The hold consumed the press (the player it opened stays open);
      // the trailing key-up must not turn into a second Back.
      return KeyEventResult.handled;
    }
    // Released early: a short press after all. The echo was seeded at
    // key-down; re-seed so a popRoute up to the echo window after the
    // RELEASE is dropped too, then run exactly what a short press would
    // have run.
    seedShortcutEcho();
    runDeferredBack();
    return KeyEventResult.handled;
  }

  void dispose() {
    _pending?.timer?.cancel();
    _pending = null;
  }
}

/// A BACK press the gesture has claimed at key-down (see
/// [BackHoldGesture.handleKey]): its hold timer, and whether the hold
/// already fired.
class _BackPress {
  _BackPress(this.timer);

  Timer? timer;
  bool fired = false;
}
