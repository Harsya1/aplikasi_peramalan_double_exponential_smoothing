import 'package:flutter/foundation.dart';
import '../models/sales_data.dart';
import '../services/data_service.dart';
import '../services/forecasting_service.dart';
import '../services/enhanced_forecasting_service.dart';
import '../utils/ui_strings.dart';

class ForecastProvider extends ChangeNotifier {
  List<AggregatedSalesData> _historicalData = [];
  List<AggregatedSalesData> _forecastData = [];
  double _alpha = 0.3;
  int _forecastPeriods = 6;
  bool _isLoading = false;
  String _errorMessage = '';
  ForecastResult? _lastForecastResult;

  // Getters
  List<AggregatedSalesData> get historicalData => _historicalData;
  List<AggregatedSalesData> get forecastData => _forecastData;
  double get alpha => _alpha;
  int get forecastPeriods => _forecastPeriods;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  ForecastResult? get lastForecastResult => _lastForecastResult;

  List<AggregatedSalesData> get combinedData {
    return [..._historicalData, ..._forecastData];
  }

  // Setters
  void setAlpha(double newAlpha) {
    if (newAlpha >= 0.1 && newAlpha <= 1.0) {
      _alpha = newAlpha;
      notifyListeners();
      if (_historicalData.isNotEmpty) {
        _performForecasting();
      }
    }
  }

  void setForecastPeriods(int periods) {
    if (periods > 0 && periods <= 24) {
      _forecastPeriods = periods;
      notifyListeners();
      if (_historicalData.isNotEmpty) {
        _performForecasting();
      }
    }
  }

  Future<void> loadData() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      // Load raw sales data
      List<SalesData> rawData = await DataService.loadCoffeeSalesData();

      if (rawData.isEmpty) {
        throw Exception('No data found in the dataset');
      }

      // Aggregate data by month
      _historicalData = DataService.aggregateDataByMonth(rawData);

      if (_historicalData.isEmpty) {
        throw Exception(UIStrings.failedToAggregate);
      }

      // Perform initial forecasting
      await _performForecasting();
    } catch (e) {
      _errorMessage = '${UIStrings.errorLoadingData}${e.toString()}';
      debugPrint(_errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _performForecasting() async {
    try {
      _lastForecastResult =
          ForecastingService.performDoubleExponentialSmoothing(
            _historicalData,
            _alpha,
            _forecastPeriods,
          );

      _forecastData = _lastForecastResult!.forecastData;
    } catch (e) {
      _errorMessage = '${UIStrings.errorForecasting}${e.toString()}';
      debugPrint(_errorMessage);
      _forecastData = [];
    }
  }

  // New method for enhanced forecasting with variations
  Future<void> calculateEnhancedForecast({
    bool includeSeasonality = true,
    bool includeRandomVariation = true,
  }) async {
    if (_historicalData.isEmpty) {
      await loadData();
      return;
    }

    try {
      // Use enhanced forecasting service
      _forecastData = EnhancedForecastingService.generateEnhancedForecast(
        historicalData: _historicalData,
        alpha: _alpha,
        forecastPeriods: _forecastPeriods,
        includeSeasonality: includeSeasonality,
        includeRandomVariation: includeRandomVariation,
      );

      // Update statistics and notify listeners
      notifyListeners();
    } catch (e) {
      _errorMessage = '${UIStrings.errorForecasting}${e.toString()}';
      debugPrint(_errorMessage);
      _forecastData = [];
      notifyListeners();
    }
  }

  // Calculate forecast with standard DES method
  void calculateForecast() {
    _performForecasting().then((_) => notifyListeners());
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }

  // Get forecast accuracy metrics
  Map<String, double> getForecastAccuracy() {
    if (_lastForecastResult == null || _historicalData.length < 2) {
      return {'MAE': 0.0, 'MSE': 0.0};
    }

    // Use in-sample forecast for accuracy calculation
    List<double> actualValues =
        _historicalData
            .skip(1) // Skip first value as it's used for initialization
            .map((data) => data.totalSales)
            .toList();

    List<double> forecastValues =
        _lastForecastResult!.aValues.take(actualValues.length).toList();

    double mae = ForecastingService.calculateMAE(actualValues, forecastValues);
    double mse = ForecastingService.calculateMSE(actualValues, forecastValues);

    return {'MAE': mae, 'MSE': mse};
  }

  // Get summary statistics
  Map<String, dynamic> getSummaryStatistics() {
    if (_historicalData.isEmpty) {
      return {};
    }

    List<double> values =
        _historicalData.map((data) => data.totalSales).toList();

    double total = values.reduce((a, b) => a + b);
    double average = total / values.length;
    double min = values.reduce((a, b) => a < b ? a : b);
    double max = values.reduce((a, b) => a > b ? a : b);

    return {
      'total_periods': _historicalData.length,
      'total_sales': total,
      'average_sales': average,
      'min_sales': min,
      'max_sales': max,
      'forecast_periods': _forecastPeriods,
      'alpha': _alpha,
    };
  }
}
