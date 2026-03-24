import 'dart:io';

void main() {
  print('Digite um número inteiro não negativo:');
  
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null || n < 0) {
    print('Por favor, digite um número inteiro não negativo válido.');
    return;
  }

  int fatorial = 1;

  for (int i = 1; i <= n; i++) {
    fatorial *= i;
  }

  print('O fatorial de $n é: $fatorial');
}