import 'dart:io'; 

void main () {


  stdout.write('Digite a quantidade de termos (n) da série de Fibonacci: ');
  int? qtde = int.tryParse(stdin.readLineSync() ?? '');

  if (qtde == null || qtde <=0 ) {
    print('\qtde Erro: Por favor, digite um número inteiro maior que 0');return;
  }

  print('\qtdeSérie de Fibonacci até o $qtde° termo:');
  
  int a = 1;
  int b = 2;

  for (int i = 1; i <= qtde; i++) {
    stdout.write('$a ');

    int proximo = a+b;

    a = b;
    b = proximo;

  }

  print('');
  
}