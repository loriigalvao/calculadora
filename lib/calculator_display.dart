import 'package:flutter/material.dart';

class CalculatorDisplay extends StatelessWidget {
  final String expression;
  final String display;

  const CalculatorDisplay({
    super.key,
    required this.expression,
    required this.display,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF0F0F1A),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Linha da expressão
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              expression.isEmpty ? ' ' : expression,
              key: ValueKey(expression),
              style: const TextStyle(
                color: Color(0xFF6B6B8A),
                fontSize: 18,
                fontFamily: 'monospace',
                letterSpacing: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
            ),
          ),
          const SizedBox(height: 8),
          // Linha do número principal
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            transitionBuilder: (child, animation) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.3),
                  end: Offset.zero,
                ).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: FittedBox(
              key: ValueKey(display),
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                display,
                style: TextStyle(
                  color: display == 'Erro'
                      ? const Color(0xFFFF6B6B)
                      : Colors.white,
                  fontSize: 64,
                  fontWeight: FontWeight.w300,
                  fontFamily: 'monospace',
                  letterSpacing: -2,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
