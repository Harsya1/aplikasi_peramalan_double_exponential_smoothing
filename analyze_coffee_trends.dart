import 'dart:io';
import 'dart:convert';
import 'dart:math';

void main() async {
  print('🔍 Analyzing Coffee Sales by Coffee Name...');
  print('=' * 60);

  // Read the dataset file
  final file = File('lib/dataset/coffe_sales_dataset.json');
  final contents = await file.readAsString();
  final List<dynamic> data = jsonDecode(contents);

  print('Total records: ${data.length}');

  // Analyze coffee types
  Map<String, int> coffeeCount = {};
  Map<String, double> coffeeSales = {};
  Map<String, List<Map<String, dynamic>>> coffeeByMonth = {};

  for (var record in data) {
    final coffeeName = record['coffee_name'] as String;
    final money = (record['money'] as num).toDouble();
    final date = record['Date'] as String;
    final monthKey = date.substring(0, 7); // YYYY-MM

    // Count by coffee type
    coffeeCount[coffeeName] = (coffeeCount[coffeeName] ?? 0) + 1;
    coffeeSales[coffeeName] = (coffeeSales[coffeeName] ?? 0) + money;

    // Group by month for trend analysis
    if (!coffeeByMonth.containsKey(monthKey)) {
      coffeeByMonth[monthKey] = [];
    }
    coffeeByMonth[monthKey]!.add(record);
  }

  // Sort coffee types by popularity
  final sortedCoffee =
      coffeeCount.entries.toList()..sort((a, b) => b.value.compareTo(a.value));

  print('\n☕ Coffee Types Analysis:');
  print('-' * 50);
  for (var entry in sortedCoffee) {
    final avgPrice = coffeeSales[entry.key]! / entry.value;
    print(
      '${entry.key.padRight(20)}: ${entry.value.toString().padLeft(4)} sales, '
      'Total: \$${coffeeSales[entry.key]!.toStringAsFixed(2)}, '
      'Avg: \$${avgPrice.toStringAsFixed(2)}',
    );
  }

  // Analyze monthly trends
  final sortedMonths = coffeeByMonth.keys.toList()..sort();
  print('\n📈 Monthly Sales Trend Analysis:');
  print('-' * 50);

  Map<String, List<double>> monthlyTotals = {};

  for (var month in sortedMonths) {
    double totalSales = 0;
    Map<String, double> coffeeMonthSales = {};

    for (var record in coffeeByMonth[month]!) {
      final coffeeName = record['coffee_name'] as String;
      final money = (record['money'] as num).toDouble();
      totalSales += money;
      coffeeMonthSales[coffeeName] =
          (coffeeMonthSales[coffeeName] ?? 0) + money;
    }

    monthlyTotals[month] = [totalSales];
    print('$month: \$${totalSales.toStringAsFixed(2)} total sales');

    // Show top 3 coffee types for this month
    final topCoffee =
        coffeeMonthSales.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
    print(
      '  Top 3: ${topCoffee.take(3).map((e) => '${e.key} (\$${e.value.toStringAsFixed(2)})').join(', ')}',
    );
  }

  // Detect seasonal patterns
  print('\n🔄 Seasonal Pattern Detection:');
  print('-' * 50);

  Map<int, List<double>> seasonalData = {};
  for (var month in sortedMonths) {
    final monthNum = int.parse(month.split('-')[1]);
    final totalSales = monthlyTotals[month]![0];

    if (!seasonalData.containsKey(monthNum)) {
      seasonalData[monthNum] = [];
    }
    seasonalData[monthNum]!.add(totalSales);
  }

  for (var month = 1; month <= 12; month++) {
    if (seasonalData.containsKey(month)) {
      final avg =
          seasonalData[month]!.reduce((a, b) => a + b) /
          seasonalData[month]!.length;
      final monthName =
          [
            '',
            'Jan',
            'Feb',
            'Mar',
            'Apr',
            'May',
            'Jun',
            'Jul',
            'Aug',
            'Sep',
            'Oct',
            'Nov',
            'Dec',
          ][month];
      print('$monthName: \$${avg.toStringAsFixed(2)} average');
    }
  }

  // Suggest improvements for forecasting
  print('\n💡 Forecasting Improvement Suggestions:');
  print('-' * 50);
  print(
    '1. Add seasonal variation - winter months typically have higher hot coffee sales',
  );
  print('2. Add weekly patterns - weekends vs weekdays');
  print(
    '3. Add coffee type preferences - some types are more popular in certain seasons',
  );
  print('4. Add random fluctuations - real sales have ups and downs');
  print('5. Consider external factors - holidays, weather, promotions');

  // Generate enhanced forecast with variations
  await generateEnhancedForecast();
}

Future<void> generateEnhancedForecast() async {
  print('\n🔮 Generating Enhanced Forecast with Variations...');
  print('-' * 50);

  // This would be integrated into the main forecasting service
  final suggestions = '''
  
  📋 Implementation Plan for Enhanced Forecasting:
  
  1. Coffee Type Forecasting:
     - Separate forecasts for each coffee type
     - Consider seasonal preferences (hot drinks in winter, cold in summer)
     - Account for market trends and new product introductions
  
  2. Seasonal Adjustments:
     - January: -15% (post-holiday decrease)
     - February: -10% (winter lull)
     - March: +5% (spring pickup)
     - November-December: +20% (holiday season)
  
  3. Weekly Patterns:
     - Monday: 90% of average
     - Tuesday-Thursday: 100% of average
     - Friday: 110% of average
     - Saturday: 120% of average
     - Sunday: 80% of average
  
  4. Random Variations:
     - Add ±10% random fluctuation
     - Simulate special events (±30% occasionally)
     - Model weather impact on hot vs cold drinks
  
  5. Trend Components:
     - Overall market growth: +2-5% annually
     - Product lifecycle effects
     - Competition impact
  ''';

  print(suggestions);
}
