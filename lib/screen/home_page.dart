import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/forecast_provider.dart';
import '../widgets/data_table_widget.dart';
import '../widgets/sales_chart.dart';
import '../widgets/parameter_controls.dart';
import '../widgets/statistics_card.dart';
import '../widgets/forecast_options_widget.dart';
import '../widgets/coffee_types_analysis_widget.dart';
import '../utils/ui_strings.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Load data when the widget is first created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ForecastProvider>().loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(UIStrings.appTitle),
            Text(
              UIStrings.appSubtitle,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ForecastProvider>().loadData();
            },
            tooltip: UIStrings.refreshTooltip,
          ),
        ],
      ),
      body: Consumer<ForecastProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text(UIStrings.loadingData),
                ],
              ),
            );
          }

          if (provider.errorMessage.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    UIStrings.errorTitle,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.red.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      provider.errorMessage,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      provider.clearError();
                      provider.loadData();
                    },
                    child: const Text(UIStrings.retryButton),
                  ),
                ],
              ),
            );
          }

          if (provider.historicalData.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.data_usage_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    UIStrings.noDataTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    UIStrings.noDataMessage,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                // Forecast Options (New Enhanced Features)
                const ForecastOptionsWidget(),

                // Coffee Types Analysis (New Feature)
                const CoffeeTypesAnalysisWidget(),

                // Parameter Controls
                const ParameterControls(),

                // Statistics and Accuracy
                const StatisticsCard(),

                // Chart
                SalesChart(
                  data: provider.combinedData,
                  title: UIStrings.chartTitle,
                ),

                // Historical Data Table
                SalesDataTable(
                  data: provider.historicalData,
                  title: UIStrings.historicalDataTitle,
                ),

                // Forecast Data Table
                if (provider.forecastData.isNotEmpty)
                  SalesDataTable(
                    data: provider.forecastData,
                    title: UIStrings.forecastResultsTitle,
                  ),

                // Bottom padding
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
      floatingActionButton: Consumer<ForecastProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading || provider.historicalData.isEmpty) {
            return const SizedBox.shrink();
          }

          return FloatingActionButton.extended(
            onPressed: () {
              _showForecastDialog(context, provider);
            },
            label: const Text(UIStrings.adjustForecast),
            icon: const Icon(Icons.tune),
          );
        },
      ),
    );
  }

  void _showForecastDialog(BuildContext context, ForecastProvider provider) {
    double tempAlpha = provider.alpha;
    int tempPeriods = provider.forecastPeriods;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text(UIStrings.adjustParametersTitle),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${UIStrings.alphaParameter}: ${tempAlpha.toStringAsFixed(2)}',
                  ),
                  Slider(
                    value: tempAlpha,
                    min: 0.1,
                    max: 1.0,
                    divisions: 18,
                    onChanged: (value) {
                      setState(() {
                        tempAlpha = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${UIStrings.forecastPeriods}: $tempPeriods ${UIStrings.monthsUnit}',
                  ),
                  Slider(
                    value: tempPeriods.toDouble(),
                    min: 1,
                    max: 12,
                    divisions: 11,
                    onChanged: (value) {
                      setState(() {
                        tempPeriods = value.round();
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(UIStrings.cancelButton),
                ),
                ElevatedButton(
                  onPressed: () {
                    provider.setAlpha(tempAlpha);
                    provider.setForecastPeriods(tempPeriods);
                    Navigator.of(context).pop();
                  },
                  child: const Text(UIStrings.applyButton),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
