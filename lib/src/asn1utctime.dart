part of '../asn1lib.dart';

///
/// An ASN1 UtcTime value.
///
/// UTCTime values take the form of either 'YYMMDDhhmmssZ' or 'YYMMDDhhmmss(+|-)hhmm'.
/// The first form indicates (by the literal letter 'Z') UTC time.
/// The second form indicates a time that differs from UTC by plus or minus
/// The hours and minutes represented by the final 'hhmm'.
///
class ASN1UtcTime extends ASN1Object {
  // The decoded date value
  late final DateTime dateTimeValue;

  ///
  /// Create an [ASN1UtcTime] initialized with DateTime value.
  ///
  /// Optionally override the tag
  ///
  ASN1UtcTime(this.dateTimeValue, {super.tag = UTC_TIME_TYPE});

  ///
  /// Create an [ASN1UtcTime] from an encoded list of bytes
  ///
  ASN1UtcTime.fromBytes(super.bytes) : super.fromBytes() {
    // The DateTime.parse() function wants:
    // * Either T or space as separator between date and time.
    // * Full year with 4 digits (the UtcTime in ASN.1 has only two digits for year).
    // so we need to add that in order for DateTime to parse the Utc value
    var octets = valueBytes();
    var stringValue = ascii.decode(octets);
    if (stringValue.length < 10) {
      throw ASN1Exception('Invalid ASN.1 encoding: UTCTime value is too short');
    }
    var y2 = int.parse(stringValue.substring(0, 2));
    // RFC 5280: 50-99 are 1950-1999, 00-49 are 2000-2049
    if (y2 >= 50) {
      stringValue = '19$stringValue';
    } else {
      stringValue = '20$stringValue';
    }
    stringValue = '${stringValue.substring(0, 8)}T${stringValue.substring(8)}';

    dateTimeValue = DateTime.parse(stringValue);
  }

  @override
  Uint8List _encode() {
    var utc = dateTimeValue.toUtc();
    var year = utc.year.toString().substring(2).padLeft(2, '0');
    var month = utc.month.toString().padLeft(2, '0');
    var day = utc.day.toString().padLeft(2, '0');
    var hour = utc.hour.toString().padLeft(2, '0');
    var minute = utc.minute.toString().padLeft(2, '0');
    var second = utc.second.toString().padLeft(2, '0');
    // Encode string to YYMMDDhhmm[ss]Z
    var utcString = '$year$month$day$hour$minute${second}Z';
    var valBytes = <int>[];
    valBytes.addAll(ascii.encode(utcString));
    _valueByteLength = valBytes.length;
    _encodeHeader();
    _setValueBytes(valBytes);
    return _encodedBytes!;
  }

  @override
  String toString() => 'UtcTime($dateTimeValue)';
}
