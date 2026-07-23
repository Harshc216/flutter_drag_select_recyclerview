import 'dart:async';
import 'package:flutter/material.dart';

/// Helper to handle automatic scrolling when drag position is near the edges of the viewport.
class AutoScrollHelper {
  AutoScrollHelper({
    required this.scrollController,
    this.scrollSpeed = 15.0,
    this.threshold = 50.0,
  });

  /// The scroll controller of the list/grid.
  final ScrollController scrollController;

  /// Speed of auto scroll (pixels per tick).
  final double scrollSpeed;

  /// Distance from top/bottom boundary to trigger auto scroll.
  final double threshold;

  Timer? _timer;

  /// Cancel any active auto scroll.
  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  /// Checks the finger y-position and triggers auto scroll if within threshold boundaries.
  void checkAndScroll({
    required double localY,
    required double viewportHeight,
    required VoidCallback onScrollUpdate,
  }) {
    if (!scrollController.hasClients) return;

    final double maxScroll = scrollController.position.maxScrollExtent;
    final double currentScroll = scrollController.position.pixels;

    if (localY < threshold && currentScroll > 0) {
      // Dragging near the top edge, scroll up
      _startScrolling(
        direction: -1,
        maxScroll: maxScroll,
        onScrollUpdate: onScrollUpdate,
      );
    } else if (localY > viewportHeight - threshold && currentScroll < maxScroll) {
      // Dragging near the bottom edge, scroll down
      _startScrolling(
        direction: 1,
        maxScroll: maxScroll,
        onScrollUpdate: onScrollUpdate,
      );
    } else {
      stop();
    }
  }

  void _startScrolling({
    required int direction,
    required double maxScroll,
    required VoidCallback onScrollUpdate,
  }) {
    if (_timer != null) return; // Scroll timer is already active

    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (!scrollController.hasClients) {
        stop();
        return;
      }

      final double currentScroll = scrollController.position.pixels;
      final double newScroll = (currentScroll + direction * scrollSpeed).clamp(0.0, maxScroll);

      if (newScroll == currentScroll) {
        stop();
        return;
      }

      scrollController.jumpTo(newScroll);
      onScrollUpdate();
    });
  }
}
