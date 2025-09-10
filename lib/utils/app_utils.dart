import 'package:intl/intl.dart';

class AppConstants {
  // Aplikasi
  static const String appName = 'Peramalan Penjualan Kopi';
  static const String appSubtitle = 'Double Exponential Smoothing';

  // Parameter Default
  static const double defaultAlpha = 0.3;
  static const int defaultForecastPeriods = 6;
  static const double minAlpha = 0.1;
  static const double maxAlpha = 1.0;
  static const int minForecastPeriods = 1;
  static const int maxForecastPeriods = 12;

  // Format
  static final NumberFormat currencyFormatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static final NumberFormat numberFormatter = NumberFormat('#,##0.00');

  static final DateFormat dateFormatter = DateFormat('MMM yyyy');

  // Colors
  static const int primaryColorValue = 0xFF1976D2;
  static const int accentColorValue = 0xFFFF9800;

  // Currency Exchange Rate (USD to IDR)
  // Kurs September 2025 - sekitar 15,300 IDR per 1 USD
  static const double usdToIdrRate = 15300.0;
}

class ValidationHelper {
  static bool isValidAlpha(double alpha) {
    return alpha >= AppConstants.minAlpha && alpha <= AppConstants.maxAlpha;
  }

  static bool isValidForecastPeriods(int periods) {
    return periods >= AppConstants.minForecastPeriods &&
        periods <= AppConstants.maxForecastPeriods;
  }

  static String? validateAlpha(double alpha) {
    if (!isValidAlpha(alpha)) {
      return 'Alpha must be between ${AppConstants.minAlpha} and ${AppConstants.maxAlpha}';
    }
    return null;
  }

  static String? validateForecastPeriods(int periods) {
    if (!isValidForecastPeriods(periods)) {
      return 'Forecast periods must be between ${AppConstants.minForecastPeriods} and ${AppConstants.maxForecastPeriods}';
    }
    return null;
  }
}

class MathHelper {
  static double roundToDecimalPlaces(double value, int decimalPlaces) {
    num factor = 1;
    for (int i = 0; i < decimalPlaces; i++) {
      factor *= 10;
    }
    return (value * factor).round() / factor;
  }

  static bool isValidNumber(double value) {
    return !value.isNaN && !value.isInfinite;
  }

  static double ensureValidNumber(double value, [double defaultValue = 0.0]) {
    return isValidNumber(value) ? value : defaultValue;
  }
}

class CurrencyHelper {
  /// Konversi dari USD ke IDR
  static double convertUsdToIdr(double usdAmount) {
    return usdAmount * AppConstants.usdToIdrRate;
  }

  /// Konversi dari IDR ke USD
  static double convertIdrToUsd(double idrAmount) {
    return idrAmount / AppConstants.usdToIdrRate;
  }

  /// Format currency dalam Rupiah
  static String formatToRupiah(double amount) {
    return AppConstants.currencyFormatter.format(amount);
  }

  /// Format currency dalam USD
  static String formatToUsd(double amount) {
    final usdFormatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$ ',
      decimalDigits: 2,
    );
    return usdFormatter.format(amount);
  }
}
