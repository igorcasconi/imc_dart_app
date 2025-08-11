import 'package:imc_app/classes/calculate_imc.dart';
import 'package:test/test.dart';

void main() {
  test('calculate imc saudavel', () {
    expect(CalculateImc.calculate(65, 1.70), equals('Saudável'));
  });

  test('calculate imc magreza grave', () {
    expect(CalculateImc.calculate(45, 1.70), equals('Magreza grave'));
  });

  test('calculate imc magreza moderada', () {
    expect(CalculateImc.calculate(49, 1.70), equals('Magreza moderada'));
  });

  test('calculate imc magreza moderada', () {
    expect(CalculateImc.calculate(52, 1.70), equals('Magreza leve'));
  });

  test('calculate imc sobrepeso', () {
    expect(CalculateImc.calculate(75, 1.70), equals('Sobrepeso'));
  });

  test('calculate imc obesidade grau I', () {
    expect(CalculateImc.calculate(90, 1.70), equals('Obesidade Grau I'));
  });

  test('calculate imc obesidade grau II', () {
    expect(
      CalculateImc.calculate(110, 1.70),
      equals('Obesidade Grau II (severa)'),
    );
  });

  test('calculate imc obesidade grau III', () {
    expect(
      CalculateImc.calculate(140, 1.70),
      equals('Obesidade Grau III (mórbida)'),
    );
  });
}
