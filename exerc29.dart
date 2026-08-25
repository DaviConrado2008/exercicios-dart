import 'dart:io';

void main() {
  stdout.write('Digite um número inteiro: ');
  int? numero = int.tryParse(stdin.readLineSync() ?? '');


  if (numero == null) {
    print('\nErro: Por favor, digite um número inteiro válido.');
    return;
  }

  if (numero <= 1) {
    print('\n$numero não é um número primo.');
    return;
  }

  bool ePrimo = true;


  for (int i = 2; i <= numero ~/ 2; i++) {
    if (numero % i == 0) {
      ePrimo = false;
      break;
    }
  }

  if (ePrimo) {
    print('\n$numero é um número primo.');
  } else {
    print('\n$numero não é um número primo.');
  }
}