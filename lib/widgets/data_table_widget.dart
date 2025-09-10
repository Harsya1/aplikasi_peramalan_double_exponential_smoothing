import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/sales_data.dart';
import '../utils/ui_strings.dart';

class SalesDataTable extends StatelessWidget {
  final List<AggregatedSalesData> data;
  final String title;

  const SalesDataTable({Key? key, required this.data, required this.title})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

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
          if (data.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(UIStrings.noDataAvailable),
            )
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(
                    label: Text(
                      UIStrings.periodColumn,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      UIStrings.salesColumn,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    numeric: true,
                  ),
                  DataColumn(
                    label: Text(
                      UIStrings.typeColumn,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
                rows:
                    data.map((item) {
                      return DataRow(
                        cells: [
                          DataCell(Text(item.period)),
                          DataCell(
                            Text(
                              currencyFormatter.format(item.totalSales),
                              style: TextStyle(
                                color:
                                    item.isForecast
                                        ? Colors.blue
                                        : Colors.black,
                                fontWeight:
                                    item.isForecast
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    item.isForecast
                                        ? Colors.blue
                                        : Colors.green,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                item.isForecast
                                    ? UIStrings.forecastType
                                    : UIStrings.actualType,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}
