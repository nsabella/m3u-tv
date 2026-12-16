import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// One line of text that scrolls sideways like a marquee when it is too long
/// for the space it was given (the way TV guides show long channel names).
///
/// Text that fits is shown as-is. Text that doesn't is cut with an ellipsis
/// until [active] is true (typically the row under the remote cursor); then,
/// after a short rest, it scrolls to the end, pauses, returns to the start
/// and repeats. Setting [active] back to false stops the loop and restores
/// the ellipsis. Reduced-motion platforms keep the ellipsis.
class MarqueeText extends StatefulWidget {
  const MarqueeText(
    this.text, {
    super.key,
    this.style,
    this.active = false,
    this.restDelay = const Duration(seconds: 1),
    this.endPause = const Duration(milliseconds: 1200),
    this.returnDuration = const Duration(milliseconds: 400),
    this.pixelsPerSecond = 40,
  });

  final String text;
  final TextStyle? style;

  /// Whether the loop may run. Scrolling only starts when the text actually
  /// overflows its box, so this can stay true for short names.
  final bool active;

  /// How long the text sits still before starting, and again once it is back
  /// at the start. A pause keeps quick d-pad moves from triggering handfuls
  /// of overlapping scrolls.
  final Duration restDelay;

  /// How long the end of the text is held in view before returning to the
  /// start.
  final Duration endPause;

  /// How long the quick slide back to the start takes.
  final Duration returnDuration;

  /// The marquee's reading speed.
  final double pixelsPerSecond;

  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText> {
  final _controller = ScrollController();
  Timer? _timer;
  bool _running = false;

  @override
  void didUpdateWidget(covariant MarqueeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    // New text (or shorter/longer style) is a different label: start it from
    // the beginning. Losing the cursor stops the loop wherever it is.
    if (oldWidget.text != widget.text ||
        oldWidget.style != widget.style ||
        !widget.active) {
      _reset();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _reset() {
    _timer?.cancel();
    _timer = null;
    _running = false;
    if (!_controller.hasClients) return;
    // Called from didUpdateWidget, i.e. during a build: do not move the
    // position while the framework is building the scroll view.
    final controller = _controller;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !controller.hasClients) return;
      controller.jumpTo(0);
    });
  }

  /// Starts the scroll loop the first time the text is found to overflow.
  void _startLoop() {
    if (_running || !widget.active) return;
    if (MediaQuery.disableAnimationsOf(context)) return;
    _running = true;
    _timer = Timer(widget.restDelay, _scrollForward);
  }

  Future<void> _scrollForward() async {
    if (!mounted || !widget.active || !_controller.hasClients) {
      _running = false;
      return;
    }
    final position = _controller.position;
    final distance = position.maxScrollExtent - position.pixels;
    if (distance <= 0) {
      // A relayout gave the text room after all; build restarts the loop if
      // it overflows again.
      _running = false;
      return;
    }
    await _controller.animateTo(
      position.maxScrollExtent,
      duration: Duration(
        milliseconds: (distance / widget.pixelsPerSecond * 1000).round(),
      ),
      curve: Curves.linear,
    );
    if (!mounted || !widget.active) {
      _running = false;
      return;
    }
    _timer = Timer(widget.endPause, _scrollBack);
  }

  Future<void> _scrollBack() async {
    if (!mounted || !widget.active || !_controller.hasClients) {
      _running = false;
      return;
    }
    await _controller.animateTo(
      0,
      duration: widget.returnDuration,
      curve: Curves.easeInOut,
    );
    if (!mounted || !widget.active) {
      _running = false;
      return;
    }
    _timer = Timer(widget.restDelay, _scrollForward);
  }

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style.merge(widget.style);
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          maxLines: 1,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout();
        final textHeight = painter.height;
        final overflows = painter.width > constraints.maxWidth + 0.5;
        painter.dispose();

        if (!overflows) {
          return Text(
            widget.text,
            style: widget.style,
            maxLines: 1,
            softWrap: false,
          );
        }
        if (!widget.active || MediaQuery.disableAnimationsOf(context)) {
          if (_running) _reset();
          return Text(
            widget.text,
            style: widget.style,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
          );
        }

        _startLoop();
        return SizedBox(
          height: textHeight,
          width: constraints.maxWidth,
          // Its own layer: the scroll repaints only the label, not the row's
          // logo and background.
          child: RepaintBoundary(
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(
                context,
              ).copyWith(scrollbars: false, overscroll: false),
              child: SingleChildScrollView(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(),
                child: Text(
                  widget.text,
                  style: widget.style,
                  maxLines: 1,
                  softWrap: false,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
