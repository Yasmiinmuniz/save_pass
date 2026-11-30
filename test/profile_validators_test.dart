import 'package:flutter_test/flutter_test.dart';
import 'package:save_pass/src/view/profile/profile_validators.dart';

void main() {
  group('username', () {
    test('é obrigatório', () {
      expect(ProfileValidators.username(''), isNotNull);
      expect(ProfileValidators.username('   '), isNotNull);
      expect(ProfileValidators.username(null), isNotNull);
    });

    test('exige pelo menos 3 caracteres', () {
      expect(ProfileValidators.username('Al'), isNotNull);
      expect(ProfileValidators.username('Ana'), isNull);
    });
  });

  group('email', () {
    test('é obrigatório', () {
      expect(ProfileValidators.email(''), isNotNull);
    });

    test('rejeita formatos inválidos', () {
      for (final email in [
        'ana',
        'ana@',
        'ana@email',
        '@email.com',
        'ana email@x.com',
        'ana@email.c',
      ]) {
        expect(ProfileValidators.email(email), isNotNull, reason: email);
      }
    });

    test('aceita formatos válidos', () {
      for (final email in [
        'ana@email.com',
        'ana.silva+app@sub.dominio.com.br',
        '  ana@email.com  ',
      ]) {
        expect(ProfileValidators.email(email), isNull, reason: email);
      }
    });
  });

  group('password', () {
    test('é obrigatória', () {
      expect(ProfileValidators.password(''), isNotNull);
    });

    test('exige pelo menos 6 caracteres', () {
      expect(ProfileValidators.password('12345'), isNotNull);
      expect(ProfileValidators.password('123456'), isNull);
    });
  });
}
