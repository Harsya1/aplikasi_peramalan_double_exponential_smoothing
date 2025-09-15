class CoffeeTypeData {
  final String name;
  final double totalSales;
  final int count;
  final double averagePrice;
  final List<double> monthlySales;

  CoffeeTypeData({
    required this.name,
    required this.totalSales,
    required this.count,
    required this.averagePrice,
    required this.monthlySales,
  });

  double get averageMonthlySales =>
      monthlySales.isNotEmpty
          ? monthlySales.reduce((a, b) => a + b) / monthlySales.length
          : 0;
}

class SeasonalPattern {
  final Map<int, double> monthlyMultipliers;
  final Map<int, double> weekdayMultipliers;

  SeasonalPattern({
    required this.monthlyMultipliers,
    required this.weekdayMultipliers,
  });

  // Default seasonal patterns based on coffee industry trends
  static SeasonalPattern get defaultPattern => SeasonalPattern(
    monthlyMultipliers: {
      1: 0.85, // January - post-holiday lull
      2: 0.90, // February - winter low
      3: 1.05, // March - spring pickup
      4: 0.95, // April - moderate
      5: 1.10, // May - spring high
      6: 1.05, // June - summer start
      7: 0.95, // July - summer dip
      8: 1.00, // August - steady
      9: 1.15, // September - back to work
      10: 1.25, // October - peak season
      11: 1.20, // November - holiday prep
      12: 1.10, // December - holiday season
    },
    weekdayMultipliers: {
      1: 0.90, // Monday
      2: 1.00, // Tuesday
      3: 1.00, // Wednesday
      4: 1.00, // Thursday
      5: 1.10, // Friday
      6: 1.20, // Saturday
      7: 0.80, // Sunday
    },
  );
}
