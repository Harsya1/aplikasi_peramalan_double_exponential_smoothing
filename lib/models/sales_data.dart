import '../utils/app_utils.dart';

class SalesData {
  final DateTime date;
  final double value; // Value sudah dalam IDR
  final bool isForecast;

  SalesData({required this.date, required this.value, this.isForecast = false});

  factory SalesData.fromJson(Map<String, dynamic> json) {
    // Konversi dari USD ke IDR
    double usdValue = json['money'].toDouble();
    double idrValue = CurrencyHelper.convertUsdToIdr(usdValue);

    return SalesData(
      date: DateTime.parse(json['Date']),
      value: idrValue, // Simpan dalam Rupiah
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'value': value,
      'isForecast': isForecast,
    };
  }

  @override
  String toString() {
    return 'SalesData(date: $date, value: $value, isForecast: $isForecast)';
  }
}

class AggregatedSalesData {
  final String period; // YYYY-MM format for monthly aggregation
  final double totalSales;
  final DateTime date;
  final bool isForecast;

  AggregatedSalesData({
    required this.period,
    required this.totalSales,
    required this.date,
    this.isForecast = false,
  });

  @override
  String toString() {
    return 'AggregatedSalesData(period: $period, totalSales: $totalSales, isForecast: $isForecast)';
  }
}

class ForecastResult {
  final List<AggregatedSalesData> historicalData;
  final List<AggregatedSalesData> forecastData;
  final double alpha;
  final List<double> singleSmoothing;
  final List<double> doubleSmoothing;
  final List<double> aValues;
  final List<double> bValues;

  ForecastResult({
    required this.historicalData,
    required this.forecastData,
    required this.alpha,
    required this.singleSmoothing,
    required this.doubleSmoothing,
    required this.aValues,
    required this.bValues,
  });
}
