class UIStrings {
  // App Bar
  static const String appTitle = 'Peramalan Penjualan Kopi';
  static const String appSubtitle = 'Double Exponential Smoothing';
  static const String refreshTooltip = 'Muat Ulang Data';

  // Loading & Error States
  static const String loadingData = 'Memuat data penjualan kopi...';
  static const String errorTitle = 'Terjadi Kesalahan';
  static const String retryButton = 'Coba Lagi';
  static const String noDataTitle = 'Tidak Ada Data';
  static const String noDataMessage = 'Silakan periksa dataset dan coba lagi.';
  static const String noDataChart = 'Tidak ada data untuk ditampilkan';

  // Parameter Controls
  static const String parametersTitle = 'Parameter Peramalan';
  static const String forecastParameters = 'Parameter Peramalan';
  static const String alphaLabel = 'Alpha (α):';
  static const String forecastPeriodsLabel = 'Periode Peramalan:';
  static const String monthsUnit = 'bulan';
  static const String parameterInfoTitle = 'Informasi Parameter:';
  static const String parameterInfoContent =
      '• Alpha (α): Parameter smoothing (0.1-1.0)\n'
      '  - Nilai tinggi: Lebih responsif terhadap perubahan terbaru\n'
      '  - Nilai rendah: Lebih stabil, kurang responsif\n'
      '• Periode Peramalan: Jumlah bulan ke depan yang akan diprediksi\n'
      '• Semua nilai dikonversi otomatis dari USD ke IDR';

  // Statistics Card
  static const String statisticsTitle = 'Statistik & Akurasi';
  static const String dataSummaryTitle = 'Ringkasan Data';
  static const String forecastAccuracyTitle = 'Akurasi Peramalan';
  static const String currencyInfoTitle = 'Informasi Mata Uang';
  static const String methodologyTitle = 'Double Exponential Smoothing (DES)';

  // Statistics Labels
  static const String totalPeriods = 'Total Periode';
  static const String totalSales = 'Total Penjualan';
  static const String averageSales = 'Rata-rata Penjualan';
  static const String minSales = 'Penjualan Minimum';
  static const String maxSales = 'Penjualan Maksimum';
  static const String meanAbsoluteError = 'Mean Absolute Error (MAE)';
  static const String meanSquaredError = 'Mean Squared Error (MSE)';
  static const String alphaParameter = 'Alpha (α)';
  static const String forecastPeriods = 'Periode Peramalan';

  // Currency Information
  static const String currencyInfoContent =
      'Dataset asli menggunakan mata uang USD dan dikonversi otomatis ke IDR:\n'
      '• Kurs Tukar: 1 USD = 15.300 IDR\n'
      '• Semua nilai penjualan ditampilkan dalam Rupiah Indonesia (IDR)\n'
      '• Konversi diterapkan selama proses pemuatan data';

  // Methodology Information
  static const String methodologyContent =
      'Metode yang digunakan untuk meramalkan data dengan pola trend:\n'
      '• Single Smoothing: S\'ₜ = α × Xₜ₋₁ + (1-α) × S\'ₜ₋₁\n'
      '• Double Smoothing: S\'\'ₜ = α × S\'ₜ + (1-α) × S\'\'ₜ₋₁\n'
      '• Peramalan: Fₜ = aₜ + bₜ × m\n'
      '  dimana aₜ = 2S\'ₜ - S\'\'ₜ dan bₜ = (α/(1-α)) × (S\'ₜ - S\'\'ₜ)';

  // Data Table
  static const String historicalDataTitle = 'Data Penjualan Historis';
  static const String forecastResultsTitle = 'Hasil Peramalan';
  static const String noDataAvailable = 'Tidak ada data tersedia';
  static const String periodColumn = 'Periode';
  static const String salesColumn = 'Penjualan';
  static const String typeColumn = 'Jenis';
  static const String actualType = 'Aktual';
  static const String forecastType = 'Ramalan';

  // Chart
  static const String chartTitle = 'Grafik Peramalan Penjualan Kopi';
  static const String actualSalesLegend = 'Penjualan Aktual';
  static const String forecastLegend = 'Peramalan';

  // Floating Action Button
  static const String adjustForecast = 'Sesuaikan Peramalan';
  static const String adjustParametersTitle = 'Sesuaikan Parameter Peramalan';
  static const String cancelButton = 'Batal';
  static const String applyButton = 'Terapkan';

  // Error Messages
  static const String errorLoadingData = 'Kesalahan memuat data: ';
  static const String errorForecasting = 'Kesalahan melakukan peramalan: ';
  static const String noDataInDataset = 'Tidak ada data dalam dataset';
  static const String failedToAggregate = 'Gagal mengagregasi data';

  // Months in Indonesian
  static const List<String> monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Ags',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  static const List<String> monthNamesFull = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];
}
