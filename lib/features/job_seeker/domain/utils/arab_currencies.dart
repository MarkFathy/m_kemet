class ArabCurrency {
  final String code;
  final String flag;
  final String nameAr;
  final String nameEn;
  final String countryAr;
  final String countryEn;

  const ArabCurrency({
    required this.code,
    required this.flag,
    required this.nameAr,
    required this.nameEn,
    required this.countryAr,
    required this.countryEn,
  });

  String localizedName({required bool isArabic}) => isArabic ? nameAr : nameEn;

  String localizedCountry({required bool isArabic}) =>
      isArabic ? countryAr : countryEn;

  String displayLabel({required bool isArabic}) =>
      '$flag ${localizedName(isArabic: isArabic)} ($code)';
}

abstract final class ArabCurrencies {
  static const ArabCurrency egp = ArabCurrency(
    code: 'EGP',
    flag: '🇪🇬',
    nameAr: 'جنيه مصري',
    nameEn: 'Egyptian Pound',
    countryAr: 'مصر',
    countryEn: 'Egypt',
  );

  static const List<ArabCurrency> all = [
    egp,
    ArabCurrency(
      code: 'SAR',
      flag: '🇸🇦',
      nameAr: 'ريال سعودي',
      nameEn: 'Saudi Riyal',
      countryAr: 'السعودية',
      countryEn: 'Saudi Arabia',
    ),
    ArabCurrency(
      code: 'AED',
      flag: '🇦🇪',
      nameAr: 'درهم إماراتي',
      nameEn: 'UAE Dirham',
      countryAr: 'الإمارات',
      countryEn: 'UAE',
    ),
    ArabCurrency(
      code: 'KWD',
      flag: '🇰🇼',
      nameAr: 'دينار كويتي',
      nameEn: 'Kuwaiti Dinar',
      countryAr: 'الكويت',
      countryEn: 'Kuwait',
    ),
    ArabCurrency(
      code: 'QAR',
      flag: '🇶🇦',
      nameAr: 'ريال قطري',
      nameEn: 'Qatari Riyal',
      countryAr: 'قطر',
      countryEn: 'Qatar',
    ),
    ArabCurrency(
      code: 'BHD',
      flag: '🇧🇭',
      nameAr: 'دينار بحريني',
      nameEn: 'Bahraini Dinar',
      countryAr: 'البحرين',
      countryEn: 'Bahrain',
    ),
    ArabCurrency(
      code: 'OMR',
      flag: '🇴🇲',
      nameAr: 'ريال عماني',
      nameEn: 'Omani Rial',
      countryAr: 'عمان',
      countryEn: 'Oman',
    ),
    ArabCurrency(
      code: 'JOD',
      flag: '🇯🇴',
      nameAr: 'دينار أردني',
      nameEn: 'Jordanian Dinar',
      countryAr: 'الأردن',
      countryEn: 'Jordan',
    ),
    ArabCurrency(
      code: 'LBP',
      flag: '🇱🇧',
      nameAr: 'ليرة لبنانية',
      nameEn: 'Lebanese Pound',
      countryAr: 'لبنان',
      countryEn: 'Lebanon',
    ),
    ArabCurrency(
      code: 'IQD',
      flag: '🇮🇶',
      nameAr: 'دينار عراقي',
      nameEn: 'Iraqi Dinar',
      countryAr: 'العراق',
      countryEn: 'Iraq',
    ),
    ArabCurrency(
      code: 'SYP',
      flag: '🇸🇾',
      nameAr: 'ليرة سورية',
      nameEn: 'Syrian Pound',
      countryAr: 'سوريا',
      countryEn: 'Syria',
    ),
    ArabCurrency(
      code: 'ILS',
      flag: '🇵🇸',
      nameAr: 'شيكل',
      nameEn: 'Shekel',
      countryAr: 'فلسطين',
      countryEn: 'Palestine',
    ),
    ArabCurrency(
      code: 'YER',
      flag: '🇾🇪',
      nameAr: 'ريال يمني',
      nameEn: 'Yemeni Rial',
      countryAr: 'اليمن',
      countryEn: 'Yemen',
    ),
    ArabCurrency(
      code: 'SDG',
      flag: '🇸🇩',
      nameAr: 'جنيه سوداني',
      nameEn: 'Sudanese Pound',
      countryAr: 'السودان',
      countryEn: 'Sudan',
    ),
    ArabCurrency(
      code: 'LYD',
      flag: '🇱🇾',
      nameAr: 'دينار ليبي',
      nameEn: 'Libyan Dinar',
      countryAr: 'ليبيا',
      countryEn: 'Libya',
    ),
    ArabCurrency(
      code: 'TND',
      flag: '🇹🇳',
      nameAr: 'دينار تونسي',
      nameEn: 'Tunisian Dinar',
      countryAr: 'تونس',
      countryEn: 'Tunisia',
    ),
    ArabCurrency(
      code: 'DZD',
      flag: '🇩🇿',
      nameAr: 'دينار جزائري',
      nameEn: 'Algerian Dinar',
      countryAr: 'الجزائر',
      countryEn: 'Algeria',
    ),
    ArabCurrency(
      code: 'MAD',
      flag: '🇲🇦',
      nameAr: 'درهم مغربي',
      nameEn: 'Moroccan Dirham',
      countryAr: 'المغرب',
      countryEn: 'Morocco',
    ),
    ArabCurrency(
      code: 'MRU',
      flag: '🇲🇷',
      nameAr: 'أوقية موريتانية',
      nameEn: 'Mauritanian Ouguiya',
      countryAr: 'موريتانيا',
      countryEn: 'Mauritania',
    ),
    ArabCurrency(
      code: 'SOS',
      flag: '🇸🇴',
      nameAr: 'شلن صومالي',
      nameEn: 'Somali Shilling',
      countryAr: 'الصومال',
      countryEn: 'Somalia',
    ),
    ArabCurrency(
      code: 'DJF',
      flag: '🇩🇯',
      nameAr: 'فرنك جيبوتي',
      nameEn: 'Djiboutian Franc',
      countryAr: 'جيبوتي',
      countryEn: 'Djibouti',
    ),
    ArabCurrency(
      code: 'KMF',
      flag: '🇰🇲',
      nameAr: 'فرنك قمري',
      nameEn: 'Comorian Franc',
      countryAr: 'جزر القمر',
      countryEn: 'Comoros',
    ),
  ];

  /// Formats [amount] + [currency] into a single string (max 255 chars).
  static String? formatSalary({
    required String amount,
    required ArabCurrency currency,
    required bool isArabic,
  }) {
    final cleanAmount = amount.trim();
    if (cleanAmount.isEmpty) return null;
    final combined = '$cleanAmount ${currency.localizedName(isArabic: isArabic)}';
    return combined.length <= 255 ? combined : combined.substring(0, 255);
  }

  /// Splits an existing backend salary string like "8000 جنيه مصري" into
  /// its numeric amount and matched [ArabCurrency] (if any).
  static ({String amount, ArabCurrency? currency}) parseSalary(String? raw) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return (amount: '', currency: null);

    ArabCurrency? matched;
    final lower = trimmed.toLowerCase();
    for (final c in all) {
      if (trimmed.contains(c.nameAr) ||
          lower.contains(c.nameEn.toLowerCase()) ||
          lower.contains(c.code.toLowerCase())) {
        matched = c;
        break;
      }
    }

    final numMatch = RegExp(r'[0-9]+(?:\.[0-9]+)?').firstMatch(trimmed);
    final amount = numMatch?.group(0) ?? '';
    return (amount: amount, currency: matched);
  }
}
