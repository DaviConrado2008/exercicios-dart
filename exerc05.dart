import 'dart:io';

void main () {
  stdout.write('Digite a sua idade:');
  int idade1 = int.parse(stdin.readLineSync()!);

  
  if(idade1>=18){
    print("você é maior de idade!");
  }
  else {
    print("você é menor de idade!");
  }
}