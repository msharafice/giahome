String normalizePersian(String text) {
  return text
      .replaceAll('ي', 'ی')
      .replaceAll('ئ', 'ی')
      .replaceAll('ى', 'ی')
      .replaceAll('ك', 'ک')
      .replaceAll('ؤ', 'و')
      .replaceAll('إ', 'ا')
      .replaceAll('أ', 'ا')
      .replaceAll('ة', 'ه')
      .trim();
}

int persianCompare(String a, String b) {
  final aa = normalizePersian(a);
  final bb = normalizePersian(b);

  return aa.compareTo(bb);
}
