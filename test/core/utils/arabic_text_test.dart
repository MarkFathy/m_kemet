import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/utils/arabic_text.dart';

void main() {
  group('normalizeArabic', () {
    test('normalizes alef variants, taa marbuta, alef maqsura, and tatweel', () {
      expect(normalizeArabic('أحمد إبراهيم آمن'), 'احمد ابراهيم امن');
      expect(normalizeArabic('شركة تقنية'), 'شركه تقنيه');
      expect(normalizeArabic('مصطفى على'), 'مصطفي علي');
      expect(normalizeArabic('مـصـر'), 'مصر');
    });

    test('trims, collapses whitespace, and lowercases Latin text', () {
      expect(normalizeArabic('  Flutter   Dev  '), 'flutter dev');
      expect(normalizeArabic(''), '');
    });
  });
}
