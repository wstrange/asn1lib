import 'package:asn1lib/asn1lib.dart';
import 'package:test/test.dart';

void main() {
  test('BMPString stores non-ASCII characters as UTF-16BE', () {
    final bytes = ASN1BMPString('é€').encodedBytes;

    expect(bytes, [BMP_STRING_TYPE, 4, 0x00, 0xE9, 0x20, 0xAC]);
    expect(ASN1BMPString.fromBytes(bytes).stringValue, 'é€');
  });
}
