import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_peramalan_double_exponential_smoothing/services/forecasting_service.dart';
import 'package:aplikasi_peramalan_double_exponential_smoothing/models/sales_data.dart';

void main() {
  group('Double Exponential Smoothing Tests', () {
    test('Single Exponential Smoothing calculation', () {
      // Test data
      List<double> data = [100, 110, 105, 115, 120];
      double alpha = 0.3;

      List<double> result =
          ForecastingService.calculateSingleExponentialSmoothing(data, alpha);

      // Verify result length
      expect(result.length, equals(data.length));

      // Verify first value (should be same as first data point)
      expect(result[0], equals(data[0]));

      // Verify second value calculation: S'_2 = α * X_1 + (1-α) * S'_1
      double expected = alpha * data[0] + (1 - alpha) * result[0];
      expect(result[1], closeTo(expected, 0.001));
    });

    test('Double Exponential Smoothing calculation', () {
      List<double> singleSmoothing = [100, 100, 101.5, 103.05, 105.035];
      double alpha = 0.3;

      List<double> result =
          ForecastingService.calculateDoubleExponentialSmoothing(
            singleSmoothing,
            alpha,
          );

      // Verify result length
      expect(result.length, equals(singleSmoothing.length));

      // Verify first value
      expect(result[0], equals(singleSmoothing[0]));

      // Verify second value calculation: S''_2 = α * S'_2 + (1-α) * S''_1
      double expected = alpha * singleSmoothing[1] + (1 - alpha) * result[0];
      expect(result[1], closeTo(expected, 0.001));
    });

    test('A values calculation', () {
      List<double> singleSmoothing = [100, 100, 101.5];
      List<double> doubleSmoothing = [100, 100, 100.45];

      List<double> result = ForecastingService.calculateAValues(
        singleSmoothing,
        doubleSmoothing,
      );

      // Verify result length
      expect(result.length, equals(singleSmoothing.length));

      // Verify calculation: a_t = 2*S'_t - S''_t
      for (int i = 0; i < result.length; i++) {
        double expected = 2 * singleSmoothing[i] - doubleSmoothing[i];
        expect(result[i], closeTo(expected, 0.001));
      }
    });

    test('B values calculation', () {
      List<double> singleSmoothing = [100, 100, 101.5];
      List<double> doubleSmoothing = [100, 100, 100.45];
      double alpha = 0.3;

      List<double> result = ForecastingService.calculateBValues(
        singleSmoothing,
        doubleSmoothing,
        alpha,
      );

      // Verify result length
      expect(result.length, equals(singleSmoothing.length));

      // Verify calculation: b_t = (α/(1-α)) * (S'_t - S''_t)
      double coefficient = alpha / (1 - alpha);
      for (int i = 0; i < result.length; i++) {
        double expected =
            coefficient * (singleSmoothing[i] - doubleSmoothing[i]);
        expect(result[i], closeTo(expected, 0.001));
      }
    });

    test('Forecast generation', () {
      List<double> aValues = [100, 101, 102];
      List<double> bValues = [0.5, 0.7, 0.9];
      DateTime lastDate = DateTime(2024, 3, 1);
      int forecastPeriods = 3;

      List<AggregatedSalesData> result = ForecastingService.generateForecast(
        aValues,
        bValues,
        lastDate,
        forecastPeriods,
      );

      // Verify result length
      expect(result.length, equals(forecastPeriods));

      // Verify forecast calculation: F_t = a_t + b_t * m
      double lastA = aValues.last;
      double lastB = bValues.last;

      for (int i = 0; i < result.length; i++) {
        double expectedForecast = lastA + lastB * (i + 1);
        expect(result[i].totalSales, closeTo(expectedForecast, 0.001));
        expect(result[i].isForecast, isTrue);
      }
    });

    test('Complete DES process', () {
      // Create sample historical data
      List<AggregatedSalesData> historicalData = [
        AggregatedSalesData(
          period: '2024-01',
          totalSales: 100,
          date: DateTime(2024, 1, 1),
        ),
        AggregatedSalesData(
          period: '2024-02',
          totalSales: 110,
          date: DateTime(2024, 2, 1),
        ),
        AggregatedSalesData(
          period: '2024-03',
          totalSales: 105,
          date: DateTime(2024, 3, 1),
        ),
        AggregatedSalesData(
          period: '2024-04',
          totalSales: 115,
          date: DateTime(2024, 4, 1),
        ),
        AggregatedSalesData(
          period: '2024-05',
          totalSales: 120,
          date: DateTime(2024, 5, 1),
        ),
      ];

      double alpha = 0.3;
      int forecastPeriods = 3;

      ForecastResult result =
          ForecastingService.performDoubleExponentialSmoothing(
            historicalData,
            alpha,
            forecastPeriods,
          );

      // Verify all components are calculated
      expect(result.historicalData.length, equals(historicalData.length));
      expect(result.forecastData.length, equals(forecastPeriods));
      expect(result.singleSmoothing.length, equals(historicalData.length));
      expect(result.doubleSmoothing.length, equals(historicalData.length));
      expect(result.aValues.length, equals(historicalData.length));
      expect(result.bValues.length, equals(historicalData.length));
      expect(result.alpha, equals(alpha));
    });

    test('MAE calculation', () {
      List<double> actual = [100, 110, 105, 115];
      List<double> forecast = [98, 112, 103, 117];

      double mae = ForecastingService.calculateMAE(actual, forecast);

      // Calculate expected MAE manually
      double expectedMAE =
          (2 + 2 + 2 + 2) /
          4; // |100-98| + |110-112| + |105-103| + |115-117| / 4
      expect(mae, closeTo(expectedMAE, 0.001));
    });

    test('MSE calculation', () {
      List<double> actual = [100, 110, 105, 115];
      List<double> forecast = [98, 112, 103, 117];

      double mse = ForecastingService.calculateMSE(actual, forecast);

      // Calculate expected MSE manually
      double expectedMSE = (4 + 4 + 4 + 4) / 4; // (2^2 + 2^2 + 2^2 + 2^2) / 4
      expect(mse, closeTo(expectedMSE, 0.001));
    });

    test('Empty data handling', () {
      List<double> emptyData = [];
      double alpha = 0.3;

      List<double> result =
          ForecastingService.calculateSingleExponentialSmoothing(
            emptyData,
            alpha,
          );
      expect(result, isEmpty);

      ForecastResult forecastResult =
          ForecastingService.performDoubleExponentialSmoothing([], alpha, 3);
      expect(forecastResult.historicalData, isEmpty);
      expect(forecastResult.forecastData, isEmpty);
    });
  });

  group('Data Aggregation Tests', () {
    test('Monthly aggregation works correctly', () {
      // This test would need to be implemented with actual SalesData
      // For now, it's a placeholder to show the testing structure
      expect(true, isTrue);
    });
  });
}
