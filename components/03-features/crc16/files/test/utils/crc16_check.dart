import '../../lib/utils/crc16.dart';

void check(bool condition, String message) {
  if (!condition) throw StateError(message);
}

void main() {
  check(crc16Xmodem([]) == 0, 'Empty input');
  check(crc16Xmodem('123456789'.codeUnits) == 0x31C3, 'XMODEM check vector');
  check(crc16Xmodem([0xFF]) == 0x1EF0, 'Unsigned byte');
  final bytes = List<int>.unmodifiable(List.generate(5120, (i) => i % 256));
  check(crc16Xmodem(bytes) == 30039, 'Independent long-input vector');
  check(bytes.length == 5120 && bytes[255] == 255, 'Input unchanged');
  for (final value in [-1, 256]) {
    var rejected = false;
    try {
      crc16Xmodem([value]);
    } on RangeError {
      rejected = true;
    }
    check(rejected, 'Out-of-range input');
  }
  print('CRC-16/XMODEM checks passed.');
}
