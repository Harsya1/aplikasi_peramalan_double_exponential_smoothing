import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class CoffeeTypesAnalysisWidget extends StatelessWidget {
  const CoffeeTypesAnalysisWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '☕ Analisis Jenis Kopi',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Coffee types pie chart
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: _getCoffeeTypeSections(),
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Legend
            Wrap(children: _buildLegend()),

            const SizedBox(height: 16),

            // Coffee types statistics
            _buildCoffeeTypeStats(context),

            const SizedBox(height: 16),

            // Seasonal preferences info
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.wb_sunny, color: Colors.orange.shade700),
                      const SizedBox(width: 8),
                      Text(
                        'Preferensi Musiman:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange.shade700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '🔥 Winter (Nov-Feb): Hot Chocolate, Cocoa +30%\n'
                    '☕ Fall (Sep-Dec): Latte, Cappuccino +20%\n'
                    '💪 Year-round: Americano, Espresso steady\n'
                    '📈 Peak Season: Oktober (penjualan tertinggi)',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _getCoffeeTypeSections() {
    // Data based on our analysis
    final coffeeData = [
      {
        'name': 'Americano with Milk',
        'sales': 24751.12,
        'color': Colors.brown.shade300,
      },
      {'name': 'Latte', 'sales': 26875.30, 'color': Colors.brown.shade400},
      {'name': 'Americano', 'sales': 14650.26, 'color': Colors.brown.shade500},
      {'name': 'Cappuccino', 'sales': 17439.14, 'color': Colors.brown.shade600},
      {'name': 'Cortado', 'sales': 7384.86, 'color': Colors.brown.shade700},
      {
        'name': 'Hot Chocolate',
        'sales': 9933.46,
        'color': Colors.orange.shade400,
      },
      {'name': 'Cocoa', 'sales': 8521.16, 'color': Colors.orange.shade600},
      {'name': 'Espresso', 'sales': 2690.28, 'color': Colors.brown.shade800},
    ];

    final totalSales = coffeeData.fold<double>(
      0,
      (sum, item) => sum + (item['sales'] as double),
    );

    return coffeeData.map((data) {
      final percentage = ((data['sales'] as double) / totalSales * 100);
      return PieChartSectionData(
        color: data['color'] as Color,
        value: data['sales'] as double,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 80,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  List<Widget> _buildLegend() {
    final coffeeData = [
      {'name': 'Americano with Milk', 'color': Colors.brown.shade300},
      {'name': 'Latte', 'color': Colors.brown.shade400},
      {'name': 'Americano', 'color': Colors.brown.shade500},
      {'name': 'Cappuccino', 'color': Colors.brown.shade600},
      {'name': 'Cortado', 'color': Colors.brown.shade700},
      {'name': 'Hot Chocolate', 'color': Colors.orange.shade400},
      {'name': 'Cocoa', 'color': Colors.orange.shade600},
      {'name': 'Espresso', 'color': Colors.brown.shade800},
    ];

    return coffeeData.map((data) {
      return Container(
        margin: const EdgeInsets.only(right: 16, bottom: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: data['color'] as Color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
            Text(data['name'] as String, style: const TextStyle(fontSize: 10)),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildCoffeeTypeStats(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Top 5 Jenis Kopi Terlaris:',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        _buildStatRow('🥇 Latte', '757 penjualan', 'Rp 26,875,300'),
        _buildStatRow(
          '🥈 Americano with Milk',
          '809 penjualan',
          'Rp 24,751,120',
        ),
        _buildStatRow('🥉 Cappuccino', '486 penjualan', 'Rp 17,439,140'),
        _buildStatRow('4️⃣ Americano', '564 penjualan', 'Rp 14,650,260'),
        _buildStatRow('5️⃣ Hot Chocolate', '276 penjualan', 'Rp 9,933,460'),
      ],
    );
  }

  Widget _buildStatRow(String rank, String count, String sales) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: Text(
              rank,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(
            width: 100,
            child: Text(count, style: const TextStyle(fontSize: 12)),
          ),
          Text(
            sales,
            style: const TextStyle(fontSize: 12, color: Colors.green),
          ),
        ],
      ),
    );
  }
}
