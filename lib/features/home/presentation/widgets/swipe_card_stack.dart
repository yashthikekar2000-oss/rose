import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/user.dart';
import 'profile_card.dart';
import 'swipe_stamp.dart';

/// Tinder-style deck: drag-follow + rotation, LIKE/NOPE stamps, fly-out and
/// spring-back, next card revealed behind, and an undo entrance.
class SwipeCardStack extends StatefulWidget {
  final User current;
  final User? next;
  final int deckIndex;

  /// Changes whenever the whole deck is replaced (fetch / pull-to-refresh) so a
  /// reset-to-0 is not mistaken for an undo.
  final int deckVersion;
  final bool canUndo;
  final VoidCallback onSwipeLeft;
  final VoidCallback onSwipeRight;
  final VoidCallback onUndo;
  final VoidCallback onMore;
  final VoidCallback onRose;

  const SwipeCardStack({
    super.key,
    required this.current,
    required this.next,
    required this.deckIndex,
    required this.deckVersion,
    required this.canUndo,
    required this.onSwipeLeft,
    required this.onSwipeRight,
    required this.onUndo,
    required this.onMore,
    required this.onRose,
  });

  @override
  State<SwipeCardStack> createState() => _SwipeCardStackState();
}

class _SwipeCardStackState extends State<SwipeCardStack>
    with SingleTickerProviderStateMixin {
  static const double _maxAngle = 0.209; // ±12°

  Offset _drag = Offset.zero;
  Size _size = Size.zero;

  late final AnimationController _controller;
  Animation<Offset>? _anim;
  VoidCallback? _onAnimEnd;

  /// True only while the undo-entrance animation plays, so the LIKE/NOPE stamps
  /// (which key off drag distance) are not drawn as the card slides back in.
  bool _animatingUndo = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this)
      ..addListener(() {
        if (_anim != null) setState(() => _drag = _anim!.value);
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          final cb = _onAnimEnd;
          _onAnimEnd = null;
          cb?.call();
        }
      });
  }

  @override
  void didUpdateWidget(covariant SwipeCardStack old) {
    super.didUpdateWidget(old);
    if (widget.deckVersion != old.deckVersion) {
      // Whole deck replaced (fetch / refresh) — center the fresh card, no anim.
      _controller.stop();
      _anim = null;
      _animatingUndo = false;
      _drag = Offset.zero;
    } else if (widget.deckIndex > old.deckIndex) {
      // Forward advance committed by the bloc — center the incoming card. (The
      // old card stayed off-screen after its fly-out to avoid a center flash.)
      _drag = Offset.zero;
    } else if (widget.deckIndex < old.deckIndex) {
      // Undo — slide the returning card back in from the side it left.
      _playUndoEntrance();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double get _threshold => _size.width * 0.35;

  void _onDragStart(DragStartDetails _) {
    _controller.stop();
    _animatingUndo = false;
  }

  void _onDragUpdate(DragUpdateDetails d) {
    setState(() => _drag += Offset(d.delta.dx, d.delta.dy * 0.4));
  }

  void _onDragEnd(DragEndDetails d) {
    final vx = d.velocity.pixelsPerSecond.dx;
    final goRight = _drag.dx > _threshold || vx > 800;
    final goLeft = _drag.dx < -_threshold || vx < -800;

    if (goRight) {
      _flyOut(1);
    } else if (goLeft) {
      _flyOut(-1);
    } else {
      _springBack();
    }
  }

  void _flyOut(int dir) {
    final endX = dir * _size.width * 1.6;
    final endY = _drag.dy + (_drag.dy.sign == 0 ? -40 : _drag.dy.sign * 120);
    _animateTo(
      Offset(endX, endY),
      AppConstants.flyOut,
      Curves.easeOut,
      onEnd: () {
        // Keep the card off-screen; didUpdateWidget re-centers the next card
        // once the bloc commits the advance (deckIndex increases).
        if (dir > 0) {
          widget.onSwipeRight();
        } else {
          widget.onSwipeLeft();
        }
      },
    );
  }

  void _springBack() {
    _animateTo(Offset.zero, AppConstants.springBack, Curves.easeOutBack);
  }

  void _playUndoEntrance() {
    _animatingUndo = true;
    _drag = Offset(-_size.width * 1.4, -30);
    _animateTo(
      Offset.zero,
      AppConstants.undo,
      Curves.easeOutCubic,
      onEnd: () => setState(() => _animatingUndo = false),
    );
  }

  void _animateTo(Offset target, Duration duration, Curve curve,
      {VoidCallback? onEnd}) {
    _onAnimEnd = onEnd;
    _anim = Tween<Offset>(begin: _drag, end: target)
        .animate(CurvedAnimation(parent: _controller, curve: curve));
    _controller
      ..duration = duration
      ..forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _size = Size(constraints.maxWidth, constraints.maxHeight);
        final progress = (_drag.dx / (_size.width * 0.5)).clamp(-1.0, 1.0);
        final angle = _maxAngle * progress;

        return Stack(
          alignment: Alignment.center,
          children: [
            // Card behind (next user) — scales up as the top card leaves.
            if (widget.next != null) _behindCard(progress.abs()),

            // Top card
            RepaintBoundary(
              child: Transform.translate(
                offset: _drag,
                child: Transform.rotate(
                  alignment: Alignment.bottomCenter,
                  angle: angle,
                  child: GestureDetector(
                    onHorizontalDragStart: _onDragStart,
                    onHorizontalDragUpdate: _onDragUpdate,
                    onHorizontalDragEnd: _onDragEnd,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ProfileCard(
                          user: widget.current,
                          canUndo: widget.canUndo,
                          onUndo: widget.onUndo,
                          onMore: widget.onMore,
                          onRose: widget.onRose,
                        ),
                        // Stamps only track a real user drag — never the undo slide.
                        if (!_animatingUndo) _stamps(progress),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _behindCard(double progressAbs) {
    // scale .95 → 1.0 as the top card is dragged away.
    final scale = 0.95 + 0.05 * progressAbs.clamp(0.0, 1.0);
    return Transform.scale(
      scale: scale,
      child: Opacity(
        opacity: 0.6 + 0.4 * progressAbs.clamp(0.0, 1.0),
        child: ProfileCard(
          user: widget.next!,
          showTopButtons: false,
          onRose: null,
        ),
      ),
    );
  }

  Widget _stamps(double progress) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Stack(
        children: [
          if (progress > 0.02)
            Align(
              alignment: Alignment.topRight,
              child: SwipeStamp(
                text: 'LIKE',
                color: SwipeStamp.like,
                angle: -0.26,
                opacity: progress,
              ),
            ),
          if (progress < -0.02)
            Align(
              alignment: Alignment.topLeft,
              child: SwipeStamp(
                text: 'NOPE',
                color: SwipeStamp.nope,
                angle: 0.26,
                opacity: -progress,
              ),
            ),
        ],
      ),
    );
  }
}
