import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../models/sales_data.dart';
import '../utils/ui_strings.dart';

class SalesChart extends StatelessWidget {
  final List<AggregatedSalesData> data;
  final String title;

  const SalesChart({Key? key, required this.data, required this.title})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return Card(
        elevation: 4,
        margin: const EdgeInsets.all(8),
        child: Container(
          height: 300,
          padding: const EdgeInsets.all(16),
          child: const Center(child: Text(UIStrings.noDataChart)),
        ),
      );
    }

    List<AggregatedSalesData> historicalData =
        data.where((item) => !item.isForecast).toList();
    List<AggregatedSalesData> forecastData =
        data.where((item) => item.isForecast).toList();

    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(4),
              ),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            height: 400,
            padding: const EdgeInsets.all(16),
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  drawHorizontalLine: true,
                  horizontalInterval: null,
                  verticalInterval: null,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.grey.withOpacity(0.3),
                      strokeWidth: 1,
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(
                      color: Colors.grey.withOpacity(0.3),
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 1,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        if (value.toInt() >= 0 && value.toInt() < data.length) {
                          final period = data[value.toInt()].period;
                          final parts = period.split('-');
                          if (parts.length == 2) {
                            final month = int.tryParse(parts[1]) ?? 1;
                            final monthName = DateFormat(
                              'MMM',
                            ).format(DateTime(2024, month));
                            return Transform.rotate(
                              angle: -0.5,
                              child: Text(
                                monthName,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            );
                          }
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: null,
                      reservedSize: 60,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        return Text(
                          NumberFormat.compact().format(value),
                          style: const TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: Colors.grey.withOpacity(0.3)),
                ),
                minX: 0,
                maxX: (data.length - 1).toDouble(),
                minY: _getMinY(),
                maxY: _getMaxY(),
                lineBarsData: [
                  // Historical data line
                  if (historicalData.isNotEmpty)
                    LineChartBarData(
                      spots: _getHistoricalSpots(historicalData),
                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter:
                            (spot, percent, barData, index) =>
                                FlDotCirclePainter(
                                  radius: 4,
                                  color: Colors.blue,
                                  strokeWidth: 2,
                                  strokeColor: Colors.white,
                                ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: Colors.blue.withOpacity(0.1),
                      ),
                    ),
                  // Forecast data line
                  if (forecastData.isNotEmpty)
                    LineChartBarData(
                      spots: _getForecastSpots(
                        forecastData,
                        historicalData.length,
                      ),
                      isCurved: true,
                      color: Colors.orange,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dashArray: [5, 5],
                      dotData: FlDotData(
                        show: true,
                        getDotPainter:
                            (spot, percent, barData, index) =>
                                FlDotSquarePainter(
                                  size: 6,
                                  color: Colors.orange,
                                  strokeWidth: 2,
                                  strokeColor: Colors.white,
                                ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: Colors.orange.withOpacity(0.1),
                      ),
                    ),
                ],
                lineTouchData: LineTouchData(
                  enabled: true,
                  touchTooltipData: LineTouchTooltipData(
                    tooltipBgColor: Colors.blueGrey.withOpacity(0.8),
                    getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
                      return touchedBarSpots.map((barSpot) {
                        final flSpot = barSpot;
                        final index = flSpot.x.toInt();
                        if (index >= 0 && index < data.length) {
                          final item = data[index];
                          return LineTooltipItem(
                            '${item.period}\n${NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0).format(item.totalSales)}\n${item.isForecast ? UIStrings.forecastType : UIStrings.actualType}',
                            const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        }
                        return null;
                      }).toList();
                    },
                  ),
                ),
              ),
            ),
          ),
          // Legend
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegendItem(Colors.blue, UIStrings.actualSalesLegend),
                const SizedBox(width: 20),
                _buildLegendItem(Colors.orange, UIStrings.forecastLegend),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<FlSpot> _getHistoricalSpots(List<AggregatedSalesData> historicalData) {
    List<FlSpot> spots = [];
    for (int i = 0; i < historicalData.length; i++) {
      spots.add(FlSpot(i.toDouble(), historicalData[i].totalSales));
    }
    return spots;
  }

  List<FlSpot> _getForecastSpots(
    List<AggregatedSalesData> forecastData,
    int offset,
  ) {
    List<FlSpot> spots = [];
    for (int i = 0; i < forecastData.length; i++) {
      spots.add(FlSpot((offset + i).toDouble(), forecastData[i].totalSales));
    }
    return spots;
  }

  double _getMinY() {
    if (data.isEmpty) return 0;
    double min = data.map((e) => e.totalSales).reduce((a, b) => a < b ? a : b);
    return (min * 0.9).floorToDouble();
  }

  double _getMaxY() {
    if (data.isEmpty) return 100;
    double max = data.map((e) => e.totalSales).reduce((a, b) => a > b ? a : b);
    return (max * 1.1).ceilToDouble();
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 3,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
