import 'dart:io';

void main() {
  print('Digite um número para ver a tabuada:');
  
  int? numero = int.tryParse(stdin.readLineSync() ?? '');

  if (numero == null) {
    print('Por favor, digite um número inteiro válido.');
    return;
  }

  print('\nTabuada do $numero:\n');

  for (int i = 1; i <= 10; i++) {
    print('$numero x $i = ${numero * i}');
  }
}