import 'dart:io';

void main () {
    stdout.write('Digite o primeiro número: ');
  double num1 = double.parse(stdin.readLineSync()!);

  stdout.write('Digite o segundo número: ');
  double num2 = double.parse(stdin.readLineSync()!);

   stdout.write('É uma + ou - ?: ');
   String operacao = stdin.readLineSync()!.toLowerCase();

   double resultado;

   if (operacao == '+') {
    resultado = num1 + num2;

   }else{
    resultado = num1 - num2;

   }
   print('O resultado é: $resultado');


}



   

  





