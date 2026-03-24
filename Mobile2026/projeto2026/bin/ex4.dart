import 'dart:io';

void main() {
  print('Digite uma palavra:');
  
  String? palavra = stdin.readLineSync();

  if (palavra == null || palavra.isEmpty) {
    print('Por favor, digite uma palavra válida.');
    return;
  }

  String invertida = palavra.split('').reversed.join('');

  if (palavra.toLowerCase() == invertida.toLowerCase()) {
    print('"$palavra" é um palíndromo.');
  } else {
    print('"$palavra" não é um palíndromo.');
  }
}