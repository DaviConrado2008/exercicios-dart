import 'dart:io';


String normalizarTexto(String texto) {
  String resultado = texto.toLowerCase();

  // Mapeamento de substituição de caracteres acentuados
  const comAcento = 'àáâãäéèêëíìîïóòôõöúùûüç';
  const semAcento = 'aaaaaeeeeiiiiooooouuuuc';

  for (int i = 0; i < comAcento.length; i++) {
    resultado = resultado.replaceAll(comAcento[i], semAcento[i]);
  }


  resultado = resultado.replaceAll(RegExp(r'[^a-z0-9]'), '');

  return resultado;
}

void main() {
  stdout.write('Digite uma palavra ou frase: ');
  String entrada = stdin.readLineSync() ?? '';

  if (entrada.trim().isEmpty) {
    print('\nErro: Por favor, digite um texto válido.');
    return;
  }

  String textoLimpo = normalizarTexto(entrada);

  // Inverte a string
  String textoInvertido = textoLimpo.split('').reversed.join('');


  print('\nTexto limpo para análise: $textoLimpo');
  print('Texto invertido: $textoInvertido');


  if (textoLimpo == textoInvertido) {
    print('\n"$entrada" É um palíndromo!');
  } else {
    print('\n"$entrada" NÃO é um palíndromo.');
  }
}