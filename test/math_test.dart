import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {
  group('Res Class Logic', () {
    test('Correctly calculates y = x^2 + x - 100', () {
      final calc = Res();
      expect(calc.calculate(0), -100.0);
      expect(calc.calculate(10), 10.0);
      expect(calc.calculate(-2), -98.0);
    });
  });
}