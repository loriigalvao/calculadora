class CalculatorController {
  String _display = '0';
  String _expression = '';
  double _firstOperand = 0;
  String _operator = '';
  bool _waitingForSecondOperand = false;
  bool _hasResult = false;

  String get display => _display;
  String get expression => _expression;

  void inputDigit(String digit) {
    if (_hasResult) {
      _display = digit;
      _expression = digit;
      _hasResult = false;
      _waitingForSecondOperand = false;
    } else if (_waitingForSecondOperand) {
      _display = digit;
      _waitingForSecondOperand = false;
    } else {
      if (_display == '0' && digit != '.') {
        _display = digit;
      } else {
        if (digit == '.' && _display.contains('.')) return;
        _display = _display + digit;
      }
    }
  }

  void inputOperator(String op) {
    if (_waitingForSecondOperand) {
      _operator = op;
      _expression = '${_formatNumber(_firstOperand)} $op';
      return;
    }

    final currentValue = double.tryParse(_display) ?? 0;

    if (_operator.isNotEmpty && !_waitingForSecondOperand) {
      final result = _calculate(_firstOperand, currentValue, _operator);
      _display = _formatNumber(result);
      _expression = '${_formatNumber(result)} $op';
      _firstOperand = result;
    } else {
      _firstOperand = currentValue;
      _expression = '${_formatNumber(_firstOperand)} $op';
    }

    _operator = op;
    _waitingForSecondOperand = true;
    _hasResult = false;
  }

  void calculate() {
    if (_operator.isEmpty || _waitingForSecondOperand) return;

    final secondOperand = double.tryParse(_display) ?? 0;
    _expression = '${_formatNumber(_firstOperand)} $_operator ${_formatNumber(secondOperand)} =';

    final result = _calculate(_firstOperand, secondOperand, _operator);
    _display = _formatNumber(result);
    _operator = '';
    _waitingForSecondOperand = false;
    _hasResult = true;
  }

  double _calculate(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        if (b == 0) return double.nan;
        return a / b;
      default:
        return b;
    }
  }

  String _formatNumber(double value) {
    if (value.isNaN) return 'Erro';
    if (value.isInfinite) return 'Erro';
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    String result = value.toStringAsFixed(8);
    result = result.replaceAll(RegExp(r'0+$'), '');
    result = result.replaceAll(RegExp(r'\.$'), '');
    return result;
  }

  void clear() {
    _display = '0';
    _expression = '';
    _firstOperand = 0;
    _operator = '';
    _waitingForSecondOperand = false;
    _hasResult = false;
  }

  void toggleSign() {
    final value = double.tryParse(_display) ?? 0;
    _display = _formatNumber(value * -1);
  }

  void percentage() {
    final value = double.tryParse(_display) ?? 0;
    _display = _formatNumber(value / 100);
  }

  void backspace() {
    if (_hasResult || _display == '0') return;
    if (_display.length <= 1) {
      _display = '0';
    } else {
      _display = _display.substring(0, _display.length - 1);
    }
  }
}
