import 'dart:io';

void main() {
  print('Digite um número inteiro maior que 1:');
  
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null || n <= 1) {
    print('Por favor, digite um número inteiro maior que 1.');
    return;
  }

  bool ehPrimo = true;

  for (int i = 2; i <= n ~/ 2; i++) {
    if (n % i == 0) {
      ehPrimo = false;
      break;
    }
  }

  if (ehPrimo) {
    print('$n é um número primo.');
  } else {
    print('$n não é um número primo.');
  }
}