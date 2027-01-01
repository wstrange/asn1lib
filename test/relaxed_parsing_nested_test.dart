import 'dart:typed_data';

import 'package:asn1lib/asn1lib.dart';
import 'package:test/test.dart';

void main() {
  // VisibleString "hi", a type the parser has no class for
  const visible = [0x1a, 0x02, 0x68, 0x69];

  Uint8List wrap(int tag, List<int> value) =>
      Uint8List.fromList([tag, value.length, ...value]);

  void expectVisible(ASN1Object o) {
    expect(o.tag, 0x1a);
    expect(o.encodedBytes, visible);
  }

  group('relaxedParsing keeps an unknown type inside', () {
    test('a sequence', () {
      var p = ASN1Parser(wrap(0x30, visible), relaxedParsing: true);
      expectVisible((p.nextObject() as ASN1Sequence).elements.single);
    });

    test('a set', () {
      var p = ASN1Parser(wrap(0x31, visible), relaxedParsing: true);
      expectVisible((p.nextObject() as ASN1Set).elements.single);
    });

    test('a constructed application type', () {
      var p = ASN1Parser(wrap(0x63, visible), relaxedParsing: true);
      expectVisible((p.nextObject() as ASN1Sequence).elements.single);
    });
  });

  test('without relaxedParsing a nested unknown type still throws', () {
    for (var tag in [0x30, 0x31, 0x63]) {
      var p = ASN1Parser(wrap(tag, visible));
      expect(p.nextObject, throwsA(isA<ASN1Exception>()));
    }
  });
}
