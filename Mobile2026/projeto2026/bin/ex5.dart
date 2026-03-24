import 'dart:io';

void main() {
  print('Digite a temperatura em Celsius:');
  
  double? celsius = double.tryParse(stdin.readLineSync() ?? '');

  if (celsius == null) {
    print('Por favor, digite um número válido.');
    return;
  }

  double fahrenheit = (celsius * 9 / 5) + 32;

  print('$celsius°C equivalem a ${fahrenheit.toStringAsFixed(2)}°F');
}