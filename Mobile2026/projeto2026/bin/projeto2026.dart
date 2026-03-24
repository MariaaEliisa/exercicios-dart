import 'dart:io';

void main() {
  print('Digite sua idade:');
  
  int? idade = int.tryParse(stdin.readLineSync() ?? '');

  if (idade == null || idade < 0) {
    print('Por favor, digite uma idade válida.');
    return;
  }

  if (idade >= 18) {
    print('Você é maior de idade.');
  } else {
    print('Você é menor de idade.');
  }
}