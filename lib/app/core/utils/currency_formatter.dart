/// Formats monetary values matching Figma's `CAD$ 1,240.00` convention.
abstract final class CurrencyFormatter {
  static String formatCad(double amount, {bool includeDecimals = true}) {
    final isNegative = amount < 0;
    final absVal = amount.abs();
    final fixed = includeDecimals ? absVal.toStringAsFixed(2) : absVal.toStringAsFixed(0);
    final parts = fixed.split('.');
    final intPart = parts[0];
    final buffer = StringBuffer();
    for (var i = 0; i < intPart.length; i++) {
      final posFromEnd = intPart.length - i;
      if (i > 0 && posFromEnd % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(intPart[i]);
    }
    final formatted = parts.length > 1 ? '${buffer.toString()}.${parts[1]}' : buffer.toString();
    return '${isNegative ? '-' : ''}CAD\$ $formatted';
  }
}
