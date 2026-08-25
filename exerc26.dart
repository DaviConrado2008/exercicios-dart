
import 'dart:io';

void main() {
  int pares = 0;
  int impares = 0;

  print('--- Contador de Números Pares e Ímpares ---');
  print('Digite números inteiros (digite um número negativo para encerrar):\n');

  while (true) {
    stdout.write('Digite um número: ');
    int? numero = int.tryParse(stdin.readLineSync() ?? '');


    if (numero == null) {
      print('Por favor, digite um número inteiro válido.');
      continue;
    }


    if (numero < 0) {
      break;
    }

  
    if (numero % 2 == 0) {
      pares++;
    } else {
      impares++;
    }
  }


  print('\n=== Resultado Final ===');
  print('Quantidade de números pares: $pares');
  print('Quantidade de números ímpares: $impares');
}