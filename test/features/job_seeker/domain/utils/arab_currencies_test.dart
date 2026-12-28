import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/domain/utils/arab_currencies.dart';

void main() {
  group('ArabCurrencies', () {
    test('localizedName, localizedCountry, and displayLabel respect language', () {
      expect(ArabCurrencies.egp.localizedName(isArabic: true), 'جنيه مصري');
      expect(
        ArabCurrencies.egp.localizedName(isArabic: false),
        'Egyptian Pound',
      );
      expect(ArabCurrencies.egp.localizedCountry(isArabic: true), 'مصر');
      expect(ArabCurrencies.egp.localizedCountry(isArabic: false), 'Egypt');
      expect(
        ArabCurrencies.egp.displayLabel(isArabic: false),
        contains('Egyptian Pound (EGP)'),
      );
    });

    test('formatSalary returns null for empty or whitespace amount', () {
      expect(
        ArabCurrencies.formatSalary(
          amount: '   ',
          currency: ArabCurrencies.egp,
          isArabic: true,
        ),
        isNull,
      );
    });

    test('formatSalary formats amount with localized currency and caps at 255', () {
      expect(
        ArabCurrencies.formatSalary(
          amount: ' 8000 ',
          currency: ArabCurrencies.egp,
          isArabic: true,
        ),
        '8000 جنيه مصري',
      );

      final longAmount = '9' * 260;
      final formatted = ArabCurrencies.formatSalary(
        amount: longAmount,
        currency: ArabCurrencies.egp,
        isArabic: false,
      );
      expect(formatted!.length, 255);
    });

    test('parseSalary extracts amount and matched currency in Arabic, English, or code', () {
      final ar = ArabCurrencies.parseSalary('8000 جنيه مصري');
      expect(ar.amount, '8000');
      expect(ar.currency?.code, 'EGP');

      final code = ArabCurrencies.parseSalary('5000.50 sar');
      expect(code.amount, '5000.50');
      expect(code.currency?.code, 'SAR');

      final en = ArabCurrencies.parseSalary('12000 UAE Dirham');
      expect(en.amount, '12000');
      expect(en.currency?.code, 'AED');

      final empty = ArabCurrencies.parseSalary(null);
      expect(empty.amount, '');
      expect(empty.currency, isNull);
    });
  });
}
