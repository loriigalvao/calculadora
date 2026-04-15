import 'package:flutter/material.dart';
import '../controllers/calculator_controller.dart';
import '../widgets/calculator_display.dart';
import '../widgets/numeric_button.dart';
import '../widgets/operator_button.dart';
import '../widgets/button_row.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorController _controller = CalculatorController();

  void _onDigit(String digit) {
    setState(() => _controller.inputDigit(digit));
  }

  void _onOperator(String op) {
    setState(() => _controller.inputOperator(op));
  }

  void _onEquals() {
    setState(() => _controller.calculate());
  }

  void _onClear() {
    setState(() => _controller.clear());
  }

  void _onToggleSign() {
    setState(() => _controller.toggleSign());
  }

  void _onPercentage() {
    setState(() => _controller.percentage());
  }

  void _onBackspace() {
    setState(() => _controller.backspace());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: Column(
          children: [
            // Título do app
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Calculadora',
                    style: TextStyle(
                      color: Color(0xFF6B6B8A),
                      fontSize: 14,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: _onBackspace,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.backspace_outlined,
                        color: Color(0xFF6B6B8A),
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Display da calculadora
            Expanded(
              flex: 3,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: CalculatorDisplay(
                  expression: _controller.expression,
                  display: _controller.display,
                ),
              ),
            ),

            // Divisor decorativo
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    const Color(0xFF6C63FF).withOpacity(0.5),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Grade de botões
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Linha 1: AC, +/-, %, ÷
                    ButtonRow(
                      buttons: [
                        OperatorButton(
                          label: 'AC',
                          onPressed: _onClear,
                          style: OperatorButtonStyle.accent,
                        ),
                        OperatorButton(
                          label: '+/-',
                          onPressed: _onToggleSign,
                          style: OperatorButtonStyle.secondary,
                        ),
                        OperatorButton(
                          label: '%',
                          onPressed: _onPercentage,
                          style: OperatorButtonStyle.secondary,
                        ),
                        OperatorButton(
                          label: '÷',
                          onPressed: () => _onOperator('÷'),
                          style: OperatorButtonStyle.primary,
                        ),
                      ],
                    ),

                    // Linha 2: 7, 8, 9, ×
                    ButtonRow(
                      buttons: [
                        NumericButton(label: '7', onPressed: () => _onDigit('7')),
                        NumericButton(label: '8', onPressed: () => _onDigit('8')),
                        NumericButton(label: '9', onPressed: () => _onDigit('9')),
                        OperatorButton(
                          label: '×',
                          onPressed: () => _onOperator('×'),
                          style: OperatorButtonStyle.primary,
                        ),
                      ],
                    ),

                    // Linha 3: 4, 5, 6, -
                    ButtonRow(
                      buttons: [
                        NumericButton(label: '4', onPressed: () => _onDigit('4')),
                        NumericButton(label: '5', onPressed: () => _onDigit('5')),
                        NumericButton(label: '6', onPressed: () => _onDigit('6')),
                        OperatorButton(
                          label: '-',
                          onPressed: () => _onOperator('-'),
                          style: OperatorButtonStyle.primary,
                        ),
                      ],
                    ),

                    // Linha 4: 1, 2, 3, +
                    ButtonRow(
                      buttons: [
                        NumericButton(label: '1', onPressed: () => _onDigit('1')),
                        NumericButton(label: '2', onPressed: () => _onDigit('2')),
                        NumericButton(label: '3', onPressed: () => _onDigit('3')),
                        OperatorButton(
                          label: '+',
                          onPressed: () => _onOperator('+'),
                          style: OperatorButtonStyle.primary,
                        ),
                      ],
                    ),

                    // Linha 5: 0 (largo), ., =
                    ButtonRow(
                      buttons: [
                        NumericButton(
                          label: '0',
                          onPressed: () => _onDigit('0'),
                          isWide: true,
                        ),
                        NumericButton(
                          label: '.',
                          onPressed: () => _onDigit('.'),
                        ),
                        OperatorButton(
                          label: '=',
                          onPressed: _onEquals,
                          style: OperatorButtonStyle.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
