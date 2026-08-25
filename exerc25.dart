import 'dart:io';

void main() {

  stdout.write('Digite o primeiro número inteiro: ');
  int? num1 = int.tryParse(stdin.readLineSync() ?? '');


  stdout.write('Digite o segundo número inteiro: ');
  int? num2 = int.tryParse(stdin.readLineSync() ?? '');

  if (num1 == null || num2 == null) {
    print('\nErro: Por favor, digite apenas números inteiros válidos.');
    return;
  }

  
  int inicio = num1 < num2 ? num1 : num2;
  int fim = num1 > num2 ? num1 : num2;


  if (fim - inicio <= 1) {
    print('\nNão existem números inteiros no intervalo entre $num1 e $num2.');
    return;
  }

  print('\nNúmeros no intervalo entre $num1 e $num2:');


  for (int i = inicio + 1; i < fim; i++) {
    stdout.write('$i ');
  }
  print(''); 
}