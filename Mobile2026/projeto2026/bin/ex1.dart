import 'dart:io';

void main() {
  print('Digite um número inteiro positivo (N):');
  
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null || n < 1) {
    print('Por favor, digite um número inteiro positivo válido.');
    return;
  }

  int soma = 0;

  for (int i = 1; i <= n; i++) {
    if (i % 2 == 0) {
      soma += i;
    }
  }

  print('A soma dos números pares de 1 até $n é: $soma');
}