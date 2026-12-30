import 'package:asn1lib/asn1lib.dart';
import 'package:test/test.dart';

void main() {
  test('new Application, Private and ContextSpecific objects encode', () {
    expect(ASN1Application().encodedBytes, [APPLICATION_CLASS, 0]);
    expect(ASN1Private().encodedBytes, [PRIVATE_CLASS, 0]);
    expect(ASN1ContextSpecific().encodedBytes, [CONTEXT_SPECIFIC_CLASS, 0]);
  });
}
