import 'dart:io';

void main() {
  print('Digite seu peso (kg):');
  double? peso = double.tryParse(stdin.readLineSync() ?? '');

  print('Digite sua altura (m):');
  double? altura = double.tryParse(stdin.readLineSync() ?? '');

  if (peso == null || altura == null || altura <= 0) {
    print('Por favor, digite valores válidos.');
    return;
  }

  double imc = peso / (altura * altura);

  print('Seu IMC é: ${imc.toStringAsFixed(2)}');

  if (imc < 18.5) {
    print('Classificação: Abaixo do peso');
  } else if (imc < 25) {
    print('Classificação: Peso normal');
  } else if (imc < 30) {
    print('Classificação: Sobrepeso');
  } else if (imc < 35) {
    print('Classificação: Obesidade grau I');
  } else if (imc < 40) {
    print('Classificação: Obesidade grau II');
  } else {
    print('Classificação: Obesidade grau III');
  }
}