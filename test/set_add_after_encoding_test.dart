import 'dart:typed_data';

import 'package:asn1lib/asn1lib.dart';
import 'package:test/test.dart';

void main() {
  test('adding to an encoded SET encodes it again', () {
    final set = ASN1Set()..add(ASN1Integer(BigInt.one));
    expect(set.encodedBytes, hasLength(5));

    set.add(ASN1Integer(BigInt.two));

    final parsed = ASN1Set.fromBytes(Uint8List.fromList(set.encodedBytes));
    expect(parsed.elements, hasLength(2));
  });
}
