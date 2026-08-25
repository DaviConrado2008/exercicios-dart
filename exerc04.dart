import 'dart:io';

void main() {
  stdout.write('Digite o primeiro número: ');
  double num1 = double.parse(stdin.readLineSync()!);

  stdout.write('Digite o segundo número: ');
  double num2 = double.parse(stdin.readLineSync()!);

  if (num1 > num2) {
    print('O maior número é: $num1');
  } else if (num2 > num1) {
    print('O maior número é: $num2');
  } else {
    print('Os dois números são iguais.');
  }
}

