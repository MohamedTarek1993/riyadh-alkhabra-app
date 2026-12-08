import 'package:aljawaa/core/utils/saudi_contact.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizes Saudi mobile numbers the site accepts', () {
    expect(normalizeSaudiMobile('0501234567'), '0501234567');
    expect(normalizeSaudiMobile('+966501234567'), '0501234567');
    expect(normalizeSaudiMobile('966501234567'), '0501234567');
    expect(normalizeSaudiMobile('501234567'), '0501234567');
    expect(normalizeSaudiMobile('٠٥٠١٢٣٤٥٦٧'), '0501234567');
    expect(normalizeSaudiMobile('05 0123 4567'), '0501234567');
    expect(normalizeSaudiMobile('1234567890'), isNull);
    expect(normalizeSaudiMobile('051234567'), isNull);
  });

  test('accepts a 10-digit national ID starting with 1 or 2', () {
    expect(isSaudiNationalId('1023456789'), isTrue);
    expect(isSaudiNationalId('٢٠٢٣٤٥٦٧٨٩'), isTrue);
    expect(isSaudiNationalId('0501234567'), isFalse);
    expect(normalizeNationalId('1 023 456 789'), '1023456789');
  });
}
