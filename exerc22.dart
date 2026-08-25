import 'dart:io';
import 'dart:math';

void main() {

  stdout.write('Digite o valor do coeficiente a: ');
  double? a = double.tryParse(stdin.readLineSync() ?? '');

  if (a == null || a == 0) {
    print('\nErro: O coeficiente "a" deve ser um número diferente de 0 para ser uma equação do 2º grau. Programa encerrado.');
    return; 
  }

  stdout.write('Digite o valor do coeficiente b: ');
  double? b = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Digite o valor do coeficiente c: ');
  double? c = double.tryParse(stdin.readLineSync() ?? '');

  if (b == null || c == null) {
    print('\nErro: Digite apenas números válidos para os coeficientes.');
    return;
  }


  if (b == 0 || c == 0) {
    print('\nNota: Esta é uma equação incompleta do 2º grau (b = 0 ou c = 0).');
  } else {
    print('\nNota: Esta é uma equação completa do 2º grau.');
  }

  double delta = (b * b) - (4 * a * c);
  print('Valor de Delta (Δ): $delta');


  if (delta < 0) {
    print('\nO delta calculado é negativo. A equação não possui raízes reais.');
  } else if (delta == 0) {

    double x = -b / (2 * a);
    print('\nO delta é igual a zero. A equação possui apenas uma raiz real:');
    print('x = $x');
  } else {

    double x1 = (-b + sqrt(delta)) / (2 * a);
    double x2 = (-b - sqrt(delta)) / (2 * a);
    print('\nO delta é positivo. A equação possui duas raízes reais:');
    print('x\' = $x1');
    print('x\'\' = $x2');
  }
}