/// Saudi mobiles accepted by the club forms: 10 digits starting with 05.
String? normalizeSaudiMobile(String raw) {
  var digits = _westernDigits(raw);
  if (digits.startsWith('00966')) {
    digits = digits.substring(5);
  }
  if (digits.startsWith('966')) {
    digits = '0${digits.substring(3)}';
  }
  if (digits.startsWith('5') && digits.length == 9) {
    digits = '0$digits';
  }
  if (RegExp(r'^05\d{8}$').hasMatch(digits)) {
    return digits;
  }
  return null;
}

/// National ID as digits only. Returns an empty string when none were entered.
String normalizeNationalId(String raw) => _westernDigits(raw);

bool isSaudiNationalId(String raw) {
  return RegExp(r'^[12]\d{9}$').hasMatch(normalizeNationalId(raw));
}

String _westernDigits(String raw) {
  const String arabic = '٠١٢٣٤٥٦٧٨٩';
  const String western = '0123456789';
  final StringBuffer buffer = StringBuffer();
  for (final int rune in raw.runes) {
    final String char = String.fromCharCode(rune);
    final int index = arabic.indexOf(char);
    if (index >= 0) {
      buffer.write(western[index]);
      continue;
    }
    if (RegExp(r'[0-9]').hasMatch(char)) {
      buffer.write(char);
    }
  }
  return buffer.toString();
}
