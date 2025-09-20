import 'package:flutter/material.dart';

class AnimatedCell extends StatefulWidget {
  final String value;
  final bool isWinning;
  final double cellSize;

  const AnimatedCell({
    super.key,
    required this.value,
    required this.isWinning,
    required this.cellSize,
  });

  @override
  State<AnimatedCell> createState() => _AnimatedCellState();
}

class _AnimatedCellState extends State<AnimatedCell> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    if (widget.value.isNotEmpty) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedCell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      if (widget.value.isNotEmpty) {
        _controller.forward(from: 0.0);
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _bgColor(bool winning) {
    return winning ? Colors.white.withOpacity(0.08) : Colors.white.withOpacity(0.03);
  }

  @override
  Widget build(BuildContext context) {
    final fontSize = widget.cellSize * 0.6;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      decoration: BoxDecoration(
        color: _bgColor(widget.isWinning),
        borderRadius: BorderRadius.circular(widget.cellSize * 0.14),
        border: Border.all(color: widget.isWinning ? Colors.white70 : Colors.white12, width: widget.isWinning ? 2 : 1),
      ),
      child: Center(
        child: ScaleTransition(
          scale: _scale,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            transitionBuilder: (child, anim) => RotationTransition(turns: Tween(begin: 0.2, end: 1.0).animate(anim), child: FadeTransition(opacity: anim, child: child)),
            child: widget.value.isEmpty
                ? SizedBox(key: const ValueKey('empty'), width: widget.cellSize * 0.6, height: widget.cellSize * 0.6)
                : SizedBox(
              key: ValueKey(widget.value + widget.cellSize.toString()),
              width: widget.cellSize,
              height: widget.cellSize,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  widget.value,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    color: widget.value == 'X' ? Colors.redAccent : Colors.lightBlueAccent,
                    shadows: widget.isWinning
                        ? [
                      Shadow(
                        color: widget.value == 'X' ? Colors.redAccent.withOpacity(0.6) : Colors.lightBlueAccent.withOpacity(0.6),
                        blurRadius: 10,
                      )
                    ]
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
