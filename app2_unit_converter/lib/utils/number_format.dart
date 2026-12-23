String formatNumber(double value) {
  if (!value.isFinite) return '—';
  return value.toStringAsFixed(4).replaceFirst(RegExp(r'\.?0+$'), '');
}
