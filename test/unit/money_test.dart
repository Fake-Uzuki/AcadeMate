import 'package:academate/core/money/money.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Money value object', () {
    test('parses exact decimal strings without float drift', () {
      final a = Money.tryParse('0.10');
      final b = Money.tryParse('0.20');
      expect(a, isNotNull);
      expect(b, isNotNull);
      expect((a! + b!).minorUnits, 30);
      expect((a + b).format(), '₱0.30');
    });

    test('handles thousands separators, symbols, and negative values', () {
      final parsed = Money.tryParse('₱1,250.75');
      expect(parsed?.minorUnits, 125075);
      expect(parsed?.format(), '₱1,250.75');

      final neg = Money.tryParse('-45.5');
      expect(neg?.minorUnits, -4550);
      expect(neg?.format(), '-₱45.50');
    });

    test('supports 0-decimal currencies like JPY', () {
      final jpy = Money.tryParse('1500', currencyCode: 'JPY', minorUnitDigits: 0);
      expect(jpy?.minorUnits, 1500);
      expect(jpy?.format(), '¥1,500');
      expect(
        Money.tryParse('1500.50', currencyCode: 'JPY', minorUnitDigits: 0),
        isNull,
      );
    });

    test('rejects invalid input strings', () {
      expect(Money.tryParse(''), isNull);
      expect(Money.tryParse('abc'), isNull);
      expect(Money.tryParse('12.345'), isNull);
      expect(Money.tryParse('12.3.4'), isNull);
    });

    test('throws when combining mismatched currencies', () {
      const php = Money(100, currencyCode: 'PHP');
      const usd = Money(100, currencyCode: 'USD');
      expect(() => php + usd, throwsArgumentError);
      expect(() => php - usd, throwsArgumentError);
    });
  });
}
