import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('validateEmail accepts plus tags and long TLDs', () {
      expect(Validators.validateEmail('alice+jobs@kemet.academy'), isNull);
      expect(
        Validators.validateEmail('bob.smith@sub.domain.solutions'),
        isNull,
      );
      expect(Validators.validateEmail(''), isNotNull);
      expect(Validators.validateEmail('invalid@'), isNotNull);
    });

    test('validatePhone requires at least 8 actual digits', () {
      expect(Validators.validatePhone('1-------'), isNotNull);
      expect(Validators.validatePhone('+(  )---'), isNotNull);
      expect(Validators.validatePhone('+20 100 123 4567'), isNull);
      expect(Validators.validatePhone('01001234567'), isNull);
    });

    test('validatePassword uses English fallback message', () {
      final msg = Validators.validatePassword('');
      expect(msg, isNotNull);
      expect(msg, contains('Password must be at least 8 characters'));
    });

    test('fallback messages never return raw LocaleKeys strings', () {
      expect(Validators.validateEmpty(''), isNot(contains('LocaleKeys')));
      expect(Validators.validateName('a'), isNot(contains('LocaleKeys')));
      expect(
        Validators.validatePasswordConfirm('a', 'b'),
        isNot(contains('LocaleKeys')),
      );
    });
  });
}
