import 'dart:io';

void main() {
  stdout.write('Digite o nome da disciplina: ');
  String disciplina = stdin.readLineSync()!;

  stdout.write('Digite a primeira nota: ');
  double nota1 = double.parse(stdin.readLineSync()!);

  stdout.write('Digite a segunda nota: ');
  double nota2 = double.parse(stdin.readLineSync()!);

  stdout.write('Digite a terceira nota: ');
  double nota3 = double.parse(stdin.readLineSync()!);

  stdout.write('Digite a quarta nota: ');
  double nota4 = double.parse(stdin.readLineSync()!);

  double media = (nota1 + nota2 + nota3 + nota4) / 4;

  print('\n Resultado ');
  print('Disciplina: $disciplina');
  print('Média: $media');

  if (media >= 7) {
    print('Condição: Aprovado');
  } else {
    print('Condição: Reprovado');
  }
}