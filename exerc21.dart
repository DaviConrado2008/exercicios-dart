import 'dart:io';

void main() {
 
  stdout.write('Digite o primeiro número: ');
  double? num1 = double.tryParse(stdin.readLineSync() ?? '');

 
  stdout.write('Digite o segundo número: ');
  double? num2 = double.tryParse(stdin.readLineSync() ?? '');

  
  if (num1 == null || num2 == null) {
    print('\nErro: Digite apenas números válidos!');
    return;
  }


  print('\nEscolha a operação:');
  print('1 - Soma (+)');
  print('2 - Subtração (-)');
  print('3 - Multiplicação (*)');
  print('4 - Divisão (/)');
  stdout.write('Digite o número ou símbolo da operação: ');
  String? operacao = stdin.readLineSync()?.trim();

  
  switch (operacao) {
    case '1':
    case '+':
    case 'Soma':
    case 'soma':
      print('\nResultado: $num1 + $num2 = ${num1 + num2}');
      break;

    case '2':
    case '-':
    case 'Subtração':
    case 'subtração':
    case 'Subtracao':
    case 'subtracao':
      print('\nResultado: $num1 - $num2 = ${num1 - num2}');
      break;

    case '3':
    case '*':
    case 'Multiplicação':
    case 'multiplicação':
    case 'Multiplicacao':
    case 'multiplicacao':
      print('\nResultado: $num1 * $num2 = ${num1 * num2}');
      break;

    case '4':
    case '/':
    case 'Divisão':
    case 'divisão':
    case 'Divisao':
    case 'divisao':
      if (num2 != 0) {
        print('\nResultado: $num1 / $num2 = ${num1 / num2}');
      } else {
        print('\nErro: Não é possível dividir por zero!');
      }
      break;

    default:
      print('\nOperação inválida!');
  }
}