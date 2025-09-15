import 'dart:math' as math;
import '../models/sales_data.dart';
import '../models/coffee_forecast_models.dart';

class EnhancedForecastingService {
  static const List<String> _coffeeTypes = [
    'Americano with Milk',
    'Latte',
    'Americano',
    'Cappuccino',
    'Cortado',
    'Hot Chocolate',
    'Cocoa',
    'Espresso',
  ];

  static List<AggregatedSalesData> generateEnhancedForecast({
    required List<AggregatedSalesData> historicalData,
    required double alpha,
    required int forecastPeriods,
    bool includeSeasonality = true,
    bool includeRandomVariation = true,
  }) {
    final forecast = <AggregatedSalesData>[];
    final random = math.Random();

    // Get last date from historical data
    final lastDate = historicalData.last.date;

    // Analyze coffee type distributions from historical data
    final coffeeTypeAnalysis = _analyzeCoffeeTypes(historicalData);

    // Calculate base trend
    final baseTrend = _calculateBaseTrend(historicalData);
    final seasonalPattern = SeasonalPattern.defaultPattern;

    for (int i = 1; i <= forecastPeriods; i++) {
      final forecastDate = DateTime(lastDate.year, lastDate.month + i, 1);
      final period =
          '${forecastDate.year}-${forecastDate.month.toString().padLeft(2, '0')}';

      // Calculate base forecast using DES
      double baseForecast = _calculateDESForecast(historicalData, alpha, i);

      // Apply seasonal adjustments
      if (includeSeasonality) {
        final monthMultiplier =
            seasonalPattern.monthlyMultipliers[forecastDate.month] ?? 1.0;
        baseForecast *= monthMultiplier;
      }

      // Add trend component with some decay
      final trendImpact = baseTrend * i * 0.95; // Trend decay
      baseForecast += trendImpact;

      // Add random variation to make it more realistic
      if (includeRandomVariation) {
        final variation = random.nextDouble() * 0.3 - 0.15; // ±15% variation

        // Add occasional special events (10% chance of ±30% impact)
        if (random.nextDouble() < 0.1) {
          final specialEvent = random.nextDouble() * 0.6 - 0.3; // ±30%
          baseForecast *= (1 + specialEvent);
        } else {
          baseForecast *= (1 + variation);
        }
      }

      // Add cyclical patterns (ups and downs)
      final cyclicalPattern = _calculateCyclicalPattern(i, forecastPeriods);
      baseForecast *= cyclicalPattern;

      // Ensure minimum realistic values
      baseForecast = math.max(baseForecast, 1000.0);

      forecast.add(
        AggregatedSalesData(
          period: period,
          totalSales: baseForecast,
          date: forecastDate,
          isForecast: true,
        ),
      );
    }

    return forecast;
  }

  static Map<String, CoffeeTypeData> _analyzeCoffeeTypes(
    List<AggregatedSalesData> data,
  ) {
    // This would analyze historical coffee type distributions
    // For now, return default distributions based on our analysis
    return {
      'Americano with Milk': CoffeeTypeData(
        name: 'Americano with Milk',
        totalSales: 24751.12,
        count: 809,
        averagePrice: 30.59,
        monthlySales: [],
      ),
      'Latte': CoffeeTypeData(
        name: 'Latte',
        totalSales: 26875.30,
        count: 757,
        averagePrice: 35.50,
        monthlySales: [],
      ),
      // Add other coffee types...
    };
  }

  static double _calculateBaseTrend(List<AggregatedSalesData> data) {
    if (data.length < 2) return 0;

    // Calculate trend from last few months
    final recentData = data.take(math.min(6, data.length)).toList();
    double totalTrend = 0;

    for (int i = 1; i < recentData.length; i++) {
      totalTrend += recentData[i].totalSales - recentData[i - 1].totalSales;
    }

    return totalTrend / (recentData.length - 1);
  }

  static double _calculateDESForecast(
    List<AggregatedSalesData> data,
    double alpha,
    int periods,
  ) {
    if (data.isEmpty) return 0;

    // Simple DES calculation
    double s1 = data.first.totalSales;
    double s2 = data.first.totalSales;

    for (int i = 1; i < data.length; i++) {
      s1 = alpha * data[i].totalSales + (1 - alpha) * s1;
      s2 = alpha * s1 + (1 - alpha) * s2;
    }

    final a = 2 * s1 - s2;
    final b = (alpha / (1 - alpha)) * (s1 - s2);

    return a + b * periods;
  }

  static double _calculateCyclicalPattern(int period, int totalPeriods) {
    // Create a cyclical pattern with multiple waves
    final longCycle = math.sin(2 * math.pi * period / 12) * 0.1; // Annual cycle
    final shortCycle =
        math.sin(2 * math.pi * period / 3) * 0.05; // Quarterly cycle
    final randomWave =
        math.sin(2 * math.pi * period / 7) * 0.03; // Weekly-like pattern

    return 1.0 + longCycle + shortCycle + randomWave;
  }

  // Generate forecast by coffee type
  static Map<String, List<AggregatedSalesData>> generateCoffeeTypeForecast({
    required List<AggregatedSalesData> historicalData,
    required double alpha,
    required int forecastPeriods,
  }) {
    final forecasts = <String, List<AggregatedSalesData>>{};

    for (String coffeeType in _coffeeTypes) {
      // Simulate individual coffee type forecasting
      // In real implementation, this would use actual coffee-specific historical data
      final baseForecast = generateEnhancedForecast(
        historicalData: historicalData,
        alpha: alpha,
        forecastPeriods: forecastPeriods,
      );

      // Apply coffee-specific adjustments
      final adjustedForecast =
          baseForecast.map((data) {
            double adjustment = _getCoffeeTypeAdjustment(
              coffeeType,
              data.period,
            );
            return AggregatedSalesData(
              period: data.period,
              totalSales: data.totalSales * adjustment,
              date: data.date,
              isForecast: true,
            );
          }).toList();

      forecasts[coffeeType] = adjustedForecast;
    }

    return forecasts;
  }

  static double _getCoffeeTypeAdjustment(String coffeeType, String period) {
    final month = int.parse(period.split('-')[1]);

    switch (coffeeType) {
      case 'Hot Chocolate':
      case 'Cocoa':
        // Hot drinks more popular in winter
        return month >= 11 || month <= 2 ? 1.3 : 0.7;
      case 'Americano':
      case 'Espresso':
        // Steady year-round
        return 1.0;
      case 'Latte':
      case 'Cappuccino':
        // Popular in fall/winter
        return month >= 9 && month <= 12 ? 1.2 : 0.9;
      default:
        return 1.0;
    }
  }
}
