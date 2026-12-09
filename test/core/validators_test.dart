import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/helpers/validators.dart';

void main() {
  group('Validators', () {
    test('validateEmailOrNull accepts null and empty without throwing', () {
      expect(Validators.validateEmailOrNull(null), isNull);
      expect(Validators.validateEmailOrNull(''), isNull);
      expect(Validators.validateEmailOrNull('   '), isNull);
      expect(
        Validators.validateEmailOrNull('user+tag@company.solutions'),
        isNull,
      );
      expect(Validators.validateEmailOrNull('not-an-email'), isNotNull);
    });

    test('validatePhoneOrNull accepts null and empty without throwing', () {
      expect(Validators.validatePhoneOrNull(null), isNull);
      expect(Validators.validatePhoneOrNull(''), isNull);
      expect(Validators.validatePhoneOrNull('   '), isNull);
      expect(Validators.validatePhoneOrNull('501234567'), isNull);
      expect(Validators.validatePhoneOrNull('123'), isNotNull);
    });

    test('validateEmail accepts plus tags and long TLDs', () {
      expect(Validators.validateEmail('alice+jobs@kemet.academy'), isNull);
      expect(
        Validators.validateEmail('bob.smith@sub.domain.solutions'),
        isNull,
      );
      expect(Validators.validateEmail(''), isNotNull);
      expect(Validators.validateEmail('invalid@'), isNotNull);
    });

    test('fallback messages never return raw LocaleKeys strings', () {
      expect(Validators.validateEmpty(''), isNot(contains('LocaleKeys')));
      expect(Validators.validateName('a'), isNot(contains('LocaleKeys')));
      expect(Validators.validateNote('short'), isNot(contains('LocaleKeys')));
      expect(
        Validators.validatePasswordConfirm('a', 'b'),
        isNot(contains('LocaleKeys')),
      );
      expect(
        Validators.validateDropDown<int>(null),
        isNot(contains('LocaleKeys')),
      );
      expect(Validators.validateUrl(null), isNot(contains('LocaleKeys')));
    });
  });
}
