import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/forecast_provider.dart';
import '../utils/app_utils.dart';
import '../utils/ui_strings.dart';

class StatisticsCard extends StatelessWidget {
  const StatisticsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ForecastProvider>(
      builder: (context, provider, child) {
        final stats = provider.getSummaryStatistics();
        final accuracy = provider.getForecastAccuracy();
        final currencyFormatter = NumberFormat.currency(
          locale: 'id_ID',
          symbol: 'Rp ',
          decimalDigits: 0,
        );

        if (stats.isEmpty) {
          return const SizedBox.shrink();
        }

        return Card(
          elevation: 4,
          margin: const EdgeInsets.all(8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  UIStrings.statisticsTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Summary Statistics
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        UIStrings.dataSummaryTitle,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildStatRow(
                        UIStrings.totalPeriods,
                        '${stats['total_periods']} ${UIStrings.monthsUnit}',
                      ),
                      _buildStatRow(
                        UIStrings.totalSales,
                        currencyFormatter.format(stats['total_sales']),
                      ),
                      _buildStatRow(
                        UIStrings.averageSales,
                        currencyFormatter.format(stats['average_sales']),
                      ),
                      _buildStatRow(
                        UIStrings.minSales,
                        currencyFormatter.format(stats['min_sales']),
                      ),
                      _buildStatRow(
                        UIStrings.maxSales,
                        currencyFormatter.format(stats['max_sales']),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Forecast Accuracy
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.orange.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        UIStrings.forecastAccuracyTitle,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildStatRow(
                        UIStrings.meanAbsoluteError,
                        currencyFormatter.format(accuracy['MAE'] ?? 0),
                      ),
                      _buildStatRow(
                        UIStrings.meanSquaredError,
                        NumberFormat('#,##0.00').format(accuracy['MSE'] ?? 0),
                      ),
                      _buildStatRow(
                        UIStrings.alphaParameter,
                        '${stats['alpha']}',
                      ),
                      _buildStatRow(
                        UIStrings.forecastPeriods,
                        '${stats['forecast_periods']} ${UIStrings.monthsUnit}',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Currency Information
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.teal.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        UIStrings.currencyInfoTitle,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        UIStrings.currencyInfoContent,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.teal.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Methodology Information
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.purple.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        UIStrings.methodologyTitle,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.purple.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        UIStrings.methodologyContent,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.purple.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
