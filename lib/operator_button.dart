import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum OperatorButtonStyle { primary, secondary, accent }

class OperatorButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final OperatorButtonStyle style;

  const OperatorButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = OperatorButtonStyle.primary,
  });

  @override
  State<OperatorButton> createState() => _OperatorButtonState();
}

class _OperatorButtonState extends State<OperatorButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color get _backgroundColor {
    switch (widget.style) {
      case OperatorButtonStyle.primary:
        return const Color(0xFF6C63FF);
      case OperatorButtonStyle.secondary:
        return const Color(0xFF2A2A42);
      case OperatorButtonStyle.accent:
        return const Color(0xFFFF6584);
    }
  }

  Color get _textColor {
    switch (widget.style) {
      case OperatorButtonStyle.primary:
        return Colors.white;
      case OperatorButtonStyle.secondary:
        return const Color(0xFFB0B0CC);
      case OperatorButtonStyle.accent:
        return Colors.white;
    }
  }

  List<BoxShadow> get _shadows {
    switch (widget.style) {
      case OperatorButtonStyle.primary:
        return [
          BoxShadow(
            color: const Color(0xFF6C63FF).withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ];
      case OperatorButtonStyle.secondary:
        return [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ];
      case OperatorButtonStyle.accent:
        return [
          BoxShadow(
            color: const Color(0xFFFF6584).withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ];
    }
  }

  void _onTapDown(TapDownDetails _) {
    HapticFeedback.mediumImpact();
    _controller.forward();
  }

  void _onTapUp(TapUpDetails _) {
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: GestureDetector(
          onTapDown: _onTapDown,
          onTapUp: _onTapUp,
          onTapCancel: _onTapCancel,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              height: 72,
              decoration: BoxDecoration(
                color: _backgroundColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: _shadows,
              ),
              child: Center(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    color: _textColor,
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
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
