import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_peramalan_double_exponential_smoothing/utils/app_utils.dart';

void main() {
  group('Currency Conversion Tests', () {
    test('USD to IDR conversion with sample data', () {
      // Contoh data dari dataset (dalam USD)
      List<double> sampleUsdValues = [38.7, 28.9, 45.2, 32.1, 55.8];
      List<double> expectedIdrValues = [
        591510.0, // 38.7 * 15300
        442170.0, // 28.9 * 15300
        691560.0, // 45.2 * 15300
        491130.0, // 32.1 * 15300
        853740.0, // 55.8 * 15300
      ];

      for (int i = 0; i < sampleUsdValues.length; i++) {
        double actualIdr = CurrencyHelper.convertUsdToIdr(sampleUsdValues[i]);
        expect(actualIdr, equals(expectedIdrValues[i]));
      }
    });

    test('Exchange rate constant', () {
      expect(AppConstants.usdToIdrRate, equals(15300.0));
    });

    test('Currency formatting', () {
      double testAmount = 591510.0;

      String rupiahFormatted = CurrencyHelper.formatToRupiah(testAmount);
      expect(rupiahFormatted, contains('Rp'));
      expect(rupiahFormatted, contains('591'));

      double testUsdAmount = 38.7;
      String usdFormatted = CurrencyHelper.formatToUsd(testUsdAmount);
      expect(usdFormatted, contains('\$'));
      expect(usdFormatted, contains('38.7'));
    });

    test('Round trip conversion (USD -> IDR -> USD)', () {
      double originalUsd = 100.0;
      double idr = CurrencyHelper.convertUsdToIdr(originalUsd);
      double backToUsd = CurrencyHelper.convertIdrToUsd(idr);

      expect(backToUsd, closeTo(originalUsd, 0.001));
    });

    test('Zero and negative values', () {
      expect(CurrencyHelper.convertUsdToIdr(0), equals(0));
      expect(CurrencyHelper.convertUsdToIdr(-10), equals(-153000));
    });
  });

  group('AppConstants Tests', () {
    test('Currency formatter locale', () {
      expect(AppConstants.currencyFormatter.locale, equals('id_ID'));
    });

    test('Exchange rate is positive', () {
      expect(AppConstants.usdToIdrRate, greaterThan(0));
    });
  });

  group('Sample Data Conversion Demo', () {
    test('Print conversion examples', () {
      // Test ini akan menampilkan contoh konversi di console
      print('\n=== Currency Conversion Examples ===');

      List<double> sampleUsdValues = [38.7, 28.9, 45.2, 32.1, 55.8];

      print('Original USD Values vs Converted IDR Values:');
      print('--------------------------------------------');

      for (double usdValue in sampleUsdValues) {
        double idrValue = CurrencyHelper.convertUsdToIdr(usdValue);
        String usdFormatted = CurrencyHelper.formatToUsd(usdValue);
        String idrFormatted = CurrencyHelper.formatToRupiah(idrValue);

        print('$usdFormatted → $idrFormatted');
      }

      print(
        '\nExchange Rate: 1 USD = ${AppConstants.usdToIdrRate.toStringAsFixed(0)} IDR',
      );
      print('Date: September 2025 (estimated rate)');

      // Test ini selalu pass, tujuannya hanya untuk demo
      expect(true, isTrue);
    });
  });
}
