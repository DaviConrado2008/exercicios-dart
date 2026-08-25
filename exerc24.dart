import 'dart:io';

String converterParaExtenso(int numero) {
  const unidades = [
    'zero', 'um', 'dois', 'três', 'quatro',
    'cinco', 'seis', 'sete', 'oito', 'nove'
  ];

  const especiais = [
    'dez', 'onze', 'doze', 'treze', 'quatorze',
    'quinze', 'dezesseis', 'dezessete', 'dezoito', 'dezenove'
  ];

  const dezenas = [
    'vinte', 'trinta', 'quarenta', 'cinquenta',
    'sessenta', 'setenta', 'oitenta', 'noventa'
  ];

  if (numero < 10) {
    return unidades[numero];
  } else if (numero < 20) {
    return especiais[numero - 10];
  } else {
    int dezena = numero ~/ 10;
    int unidade = numero % 10;

    if (unidade == 0) {
      return dezenas[dezena - 2];
    } else {
      return '${dezenas[dezena - 2]} e ${unidades[unidade]}';
    }
  }
}

void main() {
  stdout.write('Digite um número inteiro entre 0 e 99: ');
  int? numero = int.tryParse(stdin.readLineSync() ?? '');

  if (numero == null || numero < 0 || numero > 99) {
    print('\nErro: Por favor, digite um número inteiro válido de 0 a 99.');
    return;
  }

  print('\nResultado: ${converterParaExtenso(numero)}');
}