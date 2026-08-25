import 'dart:io';

void main() {
  stdout.write('Digite um número inteiro não negativo: ');
  int? numero = int.tryParse(stdin.readLineSync() ?? '');


  if (numero == null || numero < 0) {
    print('\nErro: Por favor, digite um número inteiro maior ou igual a 0.');
    return;
  }


  if (numero == 0) {
    print('\n0! = 1');
    return;
  }

  int fatorial = 1;
  List<int> termos = [];

  for (int i = numero; i >= 1; i--) {
    fatorial *= i;
    termos.add(i);
  }


  String representacao = termos.join('.');
  print('\n$numero! = $representacao = $fatorial');
}