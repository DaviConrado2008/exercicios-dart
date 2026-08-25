import 'dart:io';

void main() {
  print('Digite o valor do depósito:');
  double valorDeposito = double.parse(stdin.readLineSync()!);

  print('Digite o valor da taxa de juros:');
  double valorJuros = double.parse(stdin.readLineSync()!);

  double rendimento = valorDeposito + valorJuros;
  double valorTotal = valorDeposito + rendimento;


  print('Valor do rendimento: R\$${rendimento.toStringAsFixed(2)}');
  print('Valor total: R\$${valorTotal.toStringAsFixed(2)}');


  }