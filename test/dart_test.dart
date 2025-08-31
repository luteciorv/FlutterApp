import 'package:flutter_test/flutter_test.dart';

bool isPerfect(int num) {
  if (num < 1) return false;
  int sum = 0;
  for (int i = 1; i <= num ~/ 2; i++) {
    if (num % i == 0) {
      sum += i;
    }
  }
  return sum == num;
}

int factorial(int n) {
  if (n < 0) throw ArgumentError('Número deve ser não negativo.');
  int result = 1;
  int i = n;
  while (i > 1) {
    result *= i;
    i--;
  }
  return result;
}

bool verificarSeNumeroPrimo(int numero) {
  if (numero <= 1) return false;

  int qntDivisores = 1;
  for (int i = 2; i <= numero / 2; i++) {
    if (numero % i == 0) {
      qntDivisores++;
    }
  }

  return (qntDivisores == 1);
}

int somarDigitos(int numero){
  if(numero < 0) throw ArgumentError('Número deve ser positivo');
  int soma = 0;
  while(numero > 0){
    soma += numero % 10;
    numero = numero ~/ 10;
  }
  return soma;
}

void main() {
  group('Testes de Número perfeito', () {
    test('Número perfeito 6', () {
      expect(isPerfect(6), isTrue);
    });

    test('Número negativo não deve ser perfeito', () {
      expect(isPerfect(-6), isFalse);
    });
  });

  group('Testes de Fatorial', () {
    test('Fatorial de 5', () {
      expect(factorial(5), equals(120));
    });
    test('Fatorial de 0', () {
      expect(factorial(0), equals(1));
    });

    test('Fatorial de número negativo deve lançar erro', () {
      expect(() => factorial(-3), throwsArgumentError);
    });
  });

  group('Testes de número primo', () {
    test('7 é número primo', () {
      expect(verificarSeNumeroPrimo(7), isTrue);
    });

    test('10 não é número primo', () {
      expect(verificarSeNumeroPrimo(10), isFalse);
    });

    test('1 não é número primo', () {
      expect(verificarSeNumeroPrimo(1), isFalse);
    });
  });

  group('Testes de soma de dígitos', () {
    test('Soma de dígitos de 123', () {
      expect(somarDigitos(123), equals(6));
    });

    test('Soma de dígitos de 0', () {
      expect(somarDigitos(0), equals(0));
    });

    test('Soma de dígitos de número negativo deve lançar erro', () {
      expect(() => somarDigitos(-123), throwsArgumentError);
    });
  });
}
