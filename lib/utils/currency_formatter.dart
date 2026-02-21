/// Format currency/harga dengan pemisah ribuan (.)
String formatCurrency(int value) {
  return value.toString().replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
    (match) => '${match[1]}.',
  );
}

/// Format currency dengan prefix Rp
String formatRupiah(int value) {
  return 'Rp${formatCurrency(value)}';
}

/// Parse currency string to int
int parseCurrency(String value) {
  return int.parse(value.replaceAll('.', ''));
}
