import 'dart:io';

void main() {
  print('Em que turno você estuda?:');
  print('M - Matutino\nV - Vespertino\nN - Noturno');
  String letra = stdin.readLineSync()!;

  if (letra == 'M') {
    print ('Bom dia!');

    }else if (letra == 'V') {
      print ('Boa tarde!');

    }else if (letra == 'N') {
      print ('Boa noite!');
    
    }else {
      print('Valor inválido');
    }
}



  


  
  