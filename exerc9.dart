import 'dart:io';

void main() {
  stdout.write('Digite a sua idade:');
  int num = int.parse(stdin.readLineSync()!);

  if (num % 5 == 0) {
    print ('O número $num é multiplico de 5.');

   } else {
      print ('O número $num não  é multiplico de 5.');

    }

   }