import '../models/sales_data.dart';

class ForecastingService {
  /// Menghitung Single Exponential Smoothing (SES)
  /// Rumus: S'_t = α * X_{t-1} + (1-α) * S'_{t-1}
  static List<double> calculateSingleExponentialSmoothing(
    List<double> data,
    double alpha,
  ) {
    if (data.isEmpty) return [];

    List<double> smoothed = [];

    // Nilai awal S'_1 = X_1 (nilai pertama)
    smoothed.add(data[0]);

    // Hitung SES untuk periode selanjutnya
    for (int t = 1; t < data.length; t++) {
      double st = alpha * data[t - 1] + (1 - alpha) * smoothed[t - 1];
      smoothed.add(st);
    }

    return smoothed;
  }

  /// Menghitung Double Exponential Smoothing (DES)
  /// Rumus: S''_t = α * S'_t + (1-α) * S''_{t-1}
  static List<double> calculateDoubleExponentialSmoothing(
    List<double> singleSmoothing,
    double alpha,
  ) {
    if (singleSmoothing.isEmpty) return [];

    List<double> doubleSmoothed = [];

    // Nilai awal S''_1 = S'_1
    doubleSmoothed.add(singleSmoothing[0]);

    // Hitung DES untuk periode selanjutnya
    for (int t = 1; t < singleSmoothing.length; t++) {
      double st2 =
          alpha * singleSmoothing[t] + (1 - alpha) * doubleSmoothed[t - 1];
      doubleSmoothed.add(st2);
    }

    return doubleSmoothed;
  }

  /// Menghitung nilai konstanta 'a'
  /// Rumus: a_t = 2*S'_t - S''_t
  static List<double> calculateAValues(
    List<double> singleSmoothing,
    List<double> doubleSmoothing,
  ) {
    List<double> aValues = [];

    for (int i = 0; i < singleSmoothing.length; i++) {
      double a = 2 * singleSmoothing[i] - doubleSmoothing[i];
      aValues.add(a);
    }

    return aValues;
  }

  /// Menghitung nilai konstanta 'b'
  /// Rumus: b_t = (α/(1-α)) * (S'_t - S''_t)
  static List<double> calculateBValues(
    List<double> singleSmoothing,
    List<double> doubleSmoothing,
    double alpha,
  ) {
    List<double> bValues = [];
    double coefficient = alpha / (1 - alpha);

    for (int i = 0; i < singleSmoothing.length; i++) {
      double b = coefficient * (singleSmoothing[i] - doubleSmoothing[i]);
      bValues.add(b);
    }

    return bValues;
  }

  /// Menghitung peramalan masa depan
  /// Rumus: F_t = a_t + b_t * m
  /// dimana m adalah jumlah periode ke depan
  static List<AggregatedSalesData> generateForecast(
    List<double> aValues,
    List<double> bValues,
    DateTime lastDate,
    int forecastPeriods,
  ) {
    List<AggregatedSalesData> forecasts = [];

    if (aValues.isEmpty || bValues.isEmpty) return forecasts;

    // Menggunakan nilai a dan b terakhir untuk peramalan
    double lastA = aValues.last;
    double lastB = bValues.last;

    for (int m = 1; m <= forecastPeriods; m++) {
      double forecast = lastA + lastB * m;

      // Menghitung tanggal periode forecast
      DateTime forecastDate = DateTime(lastDate.year, lastDate.month + m, 1);

      String period =
          '${forecastDate.year}-${forecastDate.month.toString().padLeft(2, '0')}';

      forecasts.add(
        AggregatedSalesData(
          period: period,
          totalSales: forecast > 0 ? forecast : 0, // Pastikan tidak negatif
          date: forecastDate,
          isForecast: true,
        ),
      );
    }

    return forecasts;
  }

  /// Fungsi utama untuk melakukan peramalan DES
  static ForecastResult performDoubleExponentialSmoothing(
    List<AggregatedSalesData> historicalData,
    double alpha,
    int forecastPeriods,
  ) {
    if (historicalData.isEmpty) {
      return ForecastResult(
        historicalData: [],
        forecastData: [],
        alpha: alpha,
        singleSmoothing: [],
        doubleSmoothing: [],
        aValues: [],
        bValues: [],
      );
    }

    // Ekstrak nilai penjualan
    List<double> salesValues =
        historicalData.map((data) => data.totalSales).toList();

    // Langkah 1: Hitung Single Exponential Smoothing
    List<double> singleSmoothing = calculateSingleExponentialSmoothing(
      salesValues,
      alpha,
    );

    // Langkah 2: Hitung Double Exponential Smoothing
    List<double> doubleSmoothing = calculateDoubleExponentialSmoothing(
      singleSmoothing,
      alpha,
    );

    // Langkah 3: Hitung nilai konstanta 'a'
    List<double> aValues = calculateAValues(singleSmoothing, doubleSmoothing);

    // Langkah 4: Hitung nilai konstanta 'b'
    List<double> bValues = calculateBValues(
      singleSmoothing,
      doubleSmoothing,
      alpha,
    );

    // Langkah 5: Generate peramalan masa depan
    List<AggregatedSalesData> forecastData = generateForecast(
      aValues,
      bValues,
      historicalData.last.date,
      forecastPeriods,
    );

    return ForecastResult(
      historicalData: historicalData,
      forecastData: forecastData,
      alpha: alpha,
      singleSmoothing: singleSmoothing,
      doubleSmoothing: doubleSmoothing,
      aValues: aValues,
      bValues: bValues,
    );
  }

  /// Menghitung Mean Absolute Error (MAE) untuk evaluasi akurasi
  static double calculateMAE(List<double> actual, List<double> forecast) {
    if (actual.length != forecast.length || actual.isEmpty) {
      return 0.0;
    }

    double sum = 0.0;
    for (int i = 0; i < actual.length; i++) {
      sum += (actual[i] - forecast[i]).abs();
    }

    return sum / actual.length;
  }

  /// Menghitung Mean Squared Error (MSE) untuk evaluasi akurasi
  static double calculateMSE(List<double> actual, List<double> forecast) {
    if (actual.length != forecast.length || actual.isEmpty) {
      return 0.0;
    }

    double sum = 0.0;
    for (int i = 0; i < actual.length; i++) {
      double error = actual[i] - forecast[i];
      sum += error * error;
    }

    return sum / actual.length;
  }
}
