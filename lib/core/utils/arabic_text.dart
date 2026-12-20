/// Folds common Arabic letter variants so names typed with different
/// spellings ("أحمد" / "احمد") still match when comparing cached entries.
String normalizeArabic(String text) => text
    .trim()
    .toLowerCase()
    .replaceAll('أ', 'ا')
    .replaceAll('إ', 'ا')
    .replaceAll('آ', 'ا')
    .replaceAll('ة', 'ه')
    .replaceAll('ى', 'ي')
    .replaceAll('ـ', '')
    .replaceAll(RegExp(r'\s+'), ' ');
