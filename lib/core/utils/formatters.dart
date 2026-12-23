/// Format bilangan bulat dengan pemisah ribuan titik (mis. 1250 -> 1.250).
String formatNumber(int value) {
  final text = value.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < text.length; i++) {
    final fromEnd = text.length - i;
    buffer.write(text[i]);
    if (fromEnd > 1 && fromEnd % 3 == 1) {
      buffer.write('.');
    }
  }
  return buffer.toString();
}

/// Format nominal Rupiah (mis. 200000 -> Rp 200.000).
String formatRupiah(int value) => 'Rp ${formatNumber(value)}';
