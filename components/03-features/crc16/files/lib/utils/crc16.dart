/// CRC-16/XMODEM: poly=0x1021, init=0, refin/refout=false, xorout=0.
/// Returns the checksum; the caller selects the input range and byte order.
int crc16Xmodem(List<int> bytes) {
  var crc = 0;
  for (final byte in bytes) {
    if (byte < 0 || byte > 0xFF) {
      throw RangeError.range(byte, 0, 0xFF, 'bytes');
    }
    crc ^= byte << 8;
    for (var bit = 0; bit < 8; bit++) {
      crc = ((crc & 0x8000) != 0 ? (crc << 1) ^ 0x1021 : crc << 1) & 0xFFFF;
    }
  }
  return crc;
}
