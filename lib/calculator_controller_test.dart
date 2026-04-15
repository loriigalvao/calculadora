import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_app/controllers/calculator_controller.dart';

void main() {
  late CalculatorController controller;

  setUp(() {
    controller = CalculatorController();
  });

  group('CalculatorController - Entrada de dígitos', () {
    test('Digitar um número simples', () {
      controller.inputDigit('5');
      expect(controller.display, '5');
    });

    test('Digitar múltiplos dígitos', () {
      controller.inputDigit('1');
      controller.inputDigit('2');
      controller.inputDigit('3');
      expect(controller.display, '123');
    });

    test('Não permite dois pontos decimais', () {
      controller.inputDigit('1');
      controller.inputDigit('.');
      controller.inputDigit('5');
      controller.inputDigit('.');
      expect(controller.display, '1.5');
    });
  });

  group('CalculatorController - Operações básicas', () {
    test('Adição: 3 + 4 = 7', () {
      controller.inputDigit('3');
      controller.inputOperator('+');
      controller.inputDigit('4');
      controller.calculate();
      expect(controller.display, '7');
    });

    test('Subtração: 10 - 3 = 7', () {
      controller.inputDigit('1');
      controller.inputDigit('0');
      controller.inputOperator('-');
      controller.inputDigit('3');
      controller.calculate();
      expect(controller.display, '7');
    });

    test('Multiplicação: 6 × 7 = 42', () {
      controller.inputDigit('6');
      controller.inputOperator('×');
      controller.inputDigit('7');
      controller.calculate();
      expect(controller.display, '42');
    });

    test('Divisão: 15 ÷ 3 = 5', () {
      controller.inputDigit('1');
      controller.inputDigit('5');
      controller.inputOperator('÷');
      controller.inputDigit('3');
      controller.calculate();
      expect(controller.display, '5');
    });

    test('Divisão por zero retorna Erro', () {
      controller.inputDigit('5');
      controller.inputOperator('÷');
      controller.inputDigit('0');
      controller.calculate();
      expect(controller.display, 'Erro');
    });
  });

  group('CalculatorController - Funções especiais', () {
    test('Limpar reseta o estado', () {
      controller.inputDigit('9');
      controller.inputOperator('+');
      controller.inputDigit('1');
      controller.clear();
      expect(controller.display, '0');
      expect(controller.expression, '');
    });

    test('Toggle de sinal: 5 -> -5', () {
      controller.inputDigit('5');
      controller.toggleSign();
      expect(controller.display, '-5');
    });

    test('Porcentagem: 50 -> 0.5', () {
      controller.inputDigit('5');
      controller.inputDigit('0');
      controller.percentage();
      expect(controller.display, '0.5');
    });

    test('Backspace remove último dígito', () {
      controller.inputDigit('1');
      controller.inputDigit('2');
      controller.inputDigit('3');
      controller.backspace();
      expect(controller.display, '12');
    });
  });
}
