/// Fixed-precision monetary value backed by integer minor units (e.g., centavos).
///
/// Avoids floating-point arithmetic drift across storage, sync, and UI calculations.
class Money implements Comparable<Money> {
  const Money(
    this.minorUnits, {
    this.currencyCode = 'PHP',
    this.minorUnitDigits = 2,
  }) : assert(minorUnitDigits >= 0 && minorUnitDigits <= 3);

  /// Zero amount in the given currency.
  const Money.zero({
    this.currencyCode = 'PHP',
    this.minorUnitDigits = 2,
  }) : minorUnits = 0;

  final int minorUnits;
  final String currencyCode;
  final int minorUnitDigits;

  bool get isZero => minorUnits == 0;
  bool get isNegative => minorUnits < 0;
  bool get isPositive => minorUnits > 0;

  Money abs() => Money(
        minorUnits.abs(),
        currencyCode: currencyCode,
        minorUnitDigits: minorUnitDigits,
      );

  Money operator -() => Money(
        -minorUnits,
        currencyCode: currencyCode,
        minorUnitDigits: minorUnitDigits,
      );

  Money operator +(Money other) {
    _assertSameCurrency(other);
    return Money(
      minorUnits + other.minorUnits,
      currencyCode: currencyCode,
      minorUnitDigits: minorUnitDigits,
    );
  }

  Money operator -(Money other) {
    _assertSameCurrency(other);
    return Money(
      minorUnits - other.minorUnits,
      currencyCode: currencyCode,
      minorUnitDigits: minorUnitDigits,
    );
  }

  void _assertSameCurrency(Money other) {
    if (currencyCode != other.currencyCode ||
        minorUnitDigits != other.minorUnitDigits) {
      throw ArgumentError(
        'Cannot combine $currencyCode($minorUnitDigits) with '
        '${other.currencyCode}(${other.minorUnitDigits}).',
      );
    }
  }

  /// Parses a user-entered decimal string (e.g. "125.50", "1,200", "-45.5")
  /// using pure string/integer math — never `double.parse`.
  ///
  /// Returns `null` if the string is empty, malformed, or has more decimal
  /// digits than [minorUnitDigits].
  static Money? tryParse(
    String input, {
    String currencyCode = 'PHP',
    int minorUnitDigits = 2,
  }) {
    final cleaned = input.trim().replaceAll(',', '').replaceAll(' ', '');
    if (cleaned.isEmpty) return null;

    var negative = false;
    var unsigned = cleaned;
    if (unsigned.startsWith('-')) {
      negative = true;
      unsigned = unsigned.substring(1);
    } else if (unsigned.startsWith('+')) {
      unsigned = unsigned.substring(1);
    }

    if (unsigned.isEmpty) return null;

    // Strip known currency symbols if pasted.
    for (final sym in const ['₱', '\$', '€', '£', '¥']) {
      if (unsigned.startsWith(sym)) {
        unsigned = unsigned.substring(sym.length).trim();
        break;
      }
    }
    if (unsigned.isEmpty) return null;

    final parts = unsigned.split('.');
    if (parts.length > 2) return null;

    final wholeStr = parts[0].isEmpty ? '0' : parts[0];
    if (!RegExp(r'^\d+$').hasMatch(wholeStr)) return null;

    final fracStr = parts.length == 2 ? parts[1] : '';
    if (fracStr.isNotEmpty && !RegExp(r'^\d+$').hasMatch(fracStr)) {
      return null;
    }
    if (fracStr.length > minorUnitDigits) return null;

    final whole = BigInt.parse(wholeStr);
    final scale = _pow10(minorUnitDigits);
    final paddedFrac = fracStr.padRight(minorUnitDigits, '0');
    final frac = paddedFrac.isEmpty ? BigInt.zero : BigInt.parse(paddedFrac);

    var total = whole * BigInt.from(scale) + frac;
    if (negative && total != BigInt.zero) {
      total = -total;
    }
    if (!total.isValidInt) return null;

    return Money(
      total.toInt(),
      currencyCode: currencyCode.toUpperCase(),
      minorUnitDigits: minorUnitDigits,
    );
  }

  /// Formats the amount with currency symbol and thousands separators.
  String format({bool includeSymbol = true, bool showPlus = false}) {
    final absUnits = minorUnits.abs();
    final scale = _pow10(minorUnitDigits);
    final whole = absUnits ~/ scale;
    final frac = absUnits % scale;

    final wholeFormatted = _addThousandsSeparators(whole.toString());
    final number = minorUnitDigits == 0
        ? wholeFormatted
        : '$wholeFormatted.${frac.toString().padLeft(minorUnitDigits, '0')}';

    final sign = minorUnits < 0
        ? '-'
        : (showPlus && minorUnits > 0 ? '+' : '');
    if (!includeSymbol) return '$sign$number';

    final sym = symbolFor(currencyCode);
    return '$sign$sym$number';
  }

  /// Formats as plain editable input string without thousands separators.
  String toPlainString() {
    final absUnits = minorUnits.abs();
    final scale = _pow10(minorUnitDigits);
    final whole = absUnits ~/ scale;
    final frac = absUnits % scale;
    final sign = minorUnits < 0 ? '-' : '';
    if (minorUnitDigits == 0) return '$sign$whole';
    return '$sign$whole.${frac.toString().padLeft(minorUnitDigits, '0')}';
  }

  static int defaultMinorUnitDigits(String currencyCode) {
    switch (currencyCode.toUpperCase()) {
      case 'JPY':
      case 'KRW':
      case 'VND':
        return 0;
      case 'KWD':
      case 'BHD':
        return 3;
      default:
        return 2;
    }
  }

  static String symbolFor(String currencyCode) {
    switch (currencyCode.toUpperCase()) {
      case 'PHP':
        return '₱';
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      case 'JPY':
        return '¥';
      case 'KRW':
        return '₩';
      case 'SGD':
        return 'S\$';
      case 'AUD':
        return 'A\$';
      case 'CAD':
        return 'C\$';
      default:
        return '${currencyCode.toUpperCase()} ';
    }
  }

  static int _pow10(int digits) {
    var result = 1;
    for (var i = 0; i < digits; i++) {
      result *= 10;
    }
    return result;
  }

  static String _addThousandsSeparators(String digits) {
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final posFromEnd = digits.length - i;
      buffer.write(digits[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write(',');
      }
    }
    return buffer.toString();
  }

  @override
  int compareTo(Money other) {
    _assertSameCurrency(other);
    return minorUnits.compareTo(other.minorUnits);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Money &&
          minorUnits == other.minorUnits &&
          currencyCode == other.currencyCode &&
          minorUnitDigits == other.minorUnitDigits;

  @override
  int get hashCode => Object.hash(minorUnits, currencyCode, minorUnitDigits);

  @override
  String toString() => format();
}
