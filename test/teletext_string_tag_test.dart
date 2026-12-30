import 'package:asn1lib/asn1lib.dart';
import 'package:test/test.dart';

void main() {
  test('TeletextString is encoded with its own tag', () {
    final bytes = ASN1TeletextString('abc').encodedBytes;

    expect(bytes.first, TELETEXT_STRING);
    expect(ASN1Parser(bytes).nextObject(), isA<ASN1TeletextString>());
  });
}
