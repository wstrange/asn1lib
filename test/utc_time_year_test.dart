import 'package:asn1lib/asn1lib.dart';
import 'package:test/test.dart';

void main() {
  test('UTCTime two digit years follow RFC 5280', () {
    for (final year in [1950, 1970, 1975, 1999, 2000, 2049]) {
      final bytes = ASN1UtcTime(DateTime.utc(year)).encodedBytes;

      expect(ASN1UtcTime.fromBytes(bytes).dateTimeValue, DateTime.utc(year));
    }
  });
}
