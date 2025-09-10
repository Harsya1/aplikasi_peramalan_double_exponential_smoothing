import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/forecast_provider.dart';
import '../utils/ui_strings.dart';

class ParameterControls extends StatelessWidget {
  const ParameterControls({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ForecastProvider>(
      builder: (context, provider, child) {
        return Card(
          elevation: 4,
          margin: const EdgeInsets.all(8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  UIStrings.forecastParameters,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Alpha parameter control
                Row(
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text(
                        UIStrings.alphaLabel,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    Expanded(
                      child: Slider(
                        value: provider.alpha,
                        min: 0.1,
                        max: 1.0,
                        divisions: 18,
                        label: provider.alpha.toStringAsFixed(2),
                        onChanged:
                            provider.isLoading
                                ? null
                                : (value) {
                                  provider.setAlpha(value);
                                },
                      ),
                    ),
                    SizedBox(
                      width: 60,
                      child: Text(
                        provider.alpha.toStringAsFixed(2),
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Forecast periods control
                Row(
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text(
                        UIStrings.forecastPeriodsLabel,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    Expanded(
                      child: Slider(
                        value: provider.forecastPeriods.toDouble(),
                        min: 1,
                        max: 12,
                        divisions: 11,
                        label: provider.forecastPeriods.toString(),
                        onChanged:
                            provider.isLoading
                                ? null
                                : (value) {
                                  provider.setForecastPeriods(value.round());
                                },
                      ),
                    ),
                    SizedBox(
                      width: 60,
                      child: Text(
                        '${provider.forecastPeriods} ${UIStrings.monthsUnit}',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Information about parameters
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        UIStrings.parameterInfoTitle,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        UIStrings.parameterInfoContent,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.blue.shade600,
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
}
