import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/sales_data.dart';

class DataService {
  static Future<List<SalesData>> loadCoffeeSalesData() async {
    try {
      final String response = await rootBundle.loadString(
        'lib/dataset/coffe_sales_dataset.json',
      );
      final List<dynamic> data = json.decode(response);

      return data.map((json) => SalesData.fromJson(json)).toList();
    } catch (e) {
      print('Error loading coffee sales data: $e');
      return [];
    }
  }

  static List<AggregatedSalesData> aggregateDataByMonth(
    List<SalesData> salesData,
  ) {
    Map<String, double> monthlyTotals = {};
    Map<String, DateTime> monthlyDates = {};

    for (SalesData sale in salesData) {
      String yearMonth =
          '${sale.date.year}-${sale.date.month.toString().padLeft(2, '0')}';

      monthlyTotals[yearMonth] = (monthlyTotals[yearMonth] ?? 0) + sale.value;
      monthlyDates[yearMonth] = DateTime(sale.date.year, sale.date.month, 1);
    }

    List<AggregatedSalesData> aggregatedData = [];

    // Sort by date
    List<String> sortedKeys =
        monthlyTotals.keys.toList()
          ..sort((a, b) => monthlyDates[a]!.compareTo(monthlyDates[b]!));

    for (String key in sortedKeys) {
      aggregatedData.add(
        AggregatedSalesData(
          period: key,
          totalSales: monthlyTotals[key]!,
          date: monthlyDates[key]!,
        ),
      );
    }

    return aggregatedData;
  }
}
