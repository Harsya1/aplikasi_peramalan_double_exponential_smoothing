import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/forecast_provider.dart';
import '../utils/ui_strings.dart';

class ForecastOptionsWidget extends StatefulWidget {
  const ForecastOptionsWidget({Key? key}) : super(key: key);

  @override
  State<ForecastOptionsWidget> createState() => _ForecastOptionsWidgetState();
}

class _ForecastOptionsWidgetState extends State<ForecastOptionsWidget> {
  bool includeSeasonality = true;
  bool includeRandomVariation = true;
  String selectedMethod = 'enhanced'; // 'standard' or 'enhanced'

  @override
  Widget build(BuildContext context) {
    return Consumer<ForecastProvider>(
      builder: (context, provider, child) {
        return Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Opsi Peramalan',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Forecast Method Selection
                Text(
                  'Metode Peramalan:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                RadioListTile<String>(
                  title: const Text('DES Standar'),
                  subtitle: const Text('Peramalan dengan trend linear'),
                  value: 'standard',
                  groupValue: selectedMethod,
                  onChanged: (value) {
                    setState(() {
                      selectedMethod = value!;
                    });
                  },
                ),
                RadioListTile<String>(
                  title: const Text('DES Variasi Enhanced'),
                  subtitle: const Text(
                    'Dengan pola musiman dan variasi realistis',
                  ),
                  value: 'enhanced',
                  groupValue: selectedMethod,
                  onChanged: (value) {
                    setState(() {
                      selectedMethod = value!;
                    });
                  },
                ),

                const Divider(),

                // Enhanced options (only shown when enhanced is selected)
                if (selectedMethod == 'enhanced') ...[
                  Text(
                    'Opsi Enhanced:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),

                  SwitchListTile(
                    title: const Text('Pola Musiman'),
                    subtitle: const Text('Tambahkan variasi berdasarkan bulan'),
                    value: includeSeasonality,
                    onChanged: (value) {
                      setState(() {
                        includeSeasonality = value;
                      });
                    },
                  ),

                  SwitchListTile(
                    title: const Text('Variasi Random'),
                    subtitle: const Text(
                      'Tambahkan fluktuasi naik-turun realistis',
                    ),
                    value: includeRandomVariation,
                    onChanged: (value) {
                      setState(() {
                        includeRandomVariation = value;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  // Info card about enhanced features
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: Colors.blue.shade700,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Fitur Enhanced:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '• Pola musiman: Jan turun 15%, Des naik 20%\n'
                          '• Variasi random: ±15% fluktuasi alami\n'
                          '• Event khusus: Sesekali perubahan ±30%\n'
                          '• Siklus cyclical: Pola naik-turun realistis',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            provider.isLoading
                                ? null
                                : () {
                                  if (selectedMethod == 'enhanced') {
                                    provider.calculateEnhancedForecast(
                                      includeSeasonality: includeSeasonality,
                                      includeRandomVariation:
                                          includeRandomVariation,
                                    );
                                  } else {
                                    provider.calculateForecast();
                                  }
                                },
                        icon: const Icon(Icons.calculate),
                        label: Text(
                          provider.isLoading
                              ? 'Menghitung...'
                              : 'Hitung Peramalan',
                        ),
                      ),
                    ),
                  ],
                ),

                if (provider.errorMessage.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: Colors.red.shade700),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            provider.errorMessage,
                            style: TextStyle(color: Colors.red.shade700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
