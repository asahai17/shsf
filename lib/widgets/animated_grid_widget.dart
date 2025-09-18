import 'dart:async';
import 'package:flutter/material.dart';

class AnimatedGridWidget extends StatefulWidget {
  final int totalItems;
  final int itemsInLine;
  final bool reverse;
  final Color fillColor;
  final double speedFactor; // seconds per step

  const AnimatedGridWidget({
    super.key,
    required this.totalItems,
    required this.itemsInLine,
    required this.reverse,
    required this.fillColor,
    required this.speedFactor,
  });

  @override
  State<AnimatedGridWidget> createState() => _AnimatedGridWidgetState();
}

class _AnimatedGridWidgetState extends State<AnimatedGridWidget> {
  double progress = 0.0; // 0.0 → 1.0
  int currentIndex = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.reverse ? widget.totalItems - 1 : 0;
    startLoop();
  }

  @override
  void didUpdateWidget(covariant AnimatedGridWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    timer?.cancel();
    progress = 0.0;
    currentIndex = widget.reverse ? widget.totalItems - 1 : 0;
    startLoop();
  }

  void startLoop() {
    timer = Timer.periodic(
      const Duration(milliseconds: 16), // ~60 FPS
          (_) {
        setState(() {
          progress += 0.016 / widget.speedFactor; // increment by fraction
          if (progress >= 1.0) {
            progress = 0.0;
            if (widget.reverse) {
              currentIndex--;
              if (currentIndex < 0) currentIndex = widget.totalItems - 1;
            } else {
              currentIndex++;
              if (currentIndex >= widget.totalItems) currentIndex = 0;
            }
          }
        });
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: widget.itemsInLine,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 6, // makes the height smaller
      ),
      itemCount: widget.totalItems,
      itemBuilder: (context, index) {
        double fill = 0.0;

        if (widget.reverse) {
          if (index > currentIndex) {
            fill = 1.0;
          } else if (index == currentIndex) {
            fill = progress;
          }
        } else {
          if (index < currentIndex) {
            fill = 1.0;
          } else if (index == currentIndex) {
            fill = progress;
          }
        }

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.black, width: 1.5),
          ),
          child: FractionallySizedBox(
            alignment:
            widget.reverse ? Alignment.centerRight : Alignment.centerLeft,
            widthFactor: fill,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  begin: widget.reverse
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  end: widget.reverse
                      ? Alignment.centerLeft
                      : Alignment.centerRight,
                  colors: [
                    // ignore: deprecated_member_use
                    widget.fillColor.withOpacity(0.3), // light
                    widget.fillColor, // dark
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
