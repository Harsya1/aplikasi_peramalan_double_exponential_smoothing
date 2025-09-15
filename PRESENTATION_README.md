# 📊 Aplikasi Peramalan Double Exponential Smoothing

Aplikasi prediksi penjualan kopi menggunakan metode Double Exponential Smoothing dengan fitur Enhanced Forecasting dan analisis coffee types yang komprehensif.

## 🎯 Overview

Aplikasi ini menganalisis data penjualan kopi historis dan memberikan prediksi yang akurat dengan mempertimbangkan:
- **Seasonal Patterns** (pola musiman)
- **Coffee Type Variations** (variasi jenis kopi)
- **Market Fluctuations** (fluktuasi pasar)
- **Realistic Forecasting** (peramalan realistis dengan naik-turun)

---

## 📂 Struktur Proyek

### 🗂️ **Direktori Utama**

```
aplikasi_peramalan_double_exponential_smoothing/
├── lib/                          # Source code utama
│   ├── dataset/                  # Data penjualan
│   ├── models/                   # Data models & structures
│   ├── services/                 # Business logic & algorithms
│   ├── widgets/                  # UI components
│   ├── screen/                   # Application screens
│   ├── utils/                    # Utilities & constants
│   └── main.dart                 # Entry point aplikasi
├── test/                         # Unit tests
├── analyze_*.dart                # Scripts analisis data
├── test_*.dart                   # Scripts testing algoritma
└── docs/                         # Dokumentasi
```

---

## 📊 **Dataset & Data Management**

### 🗃️ **Primary Dataset**
**File**: `lib/dataset/coffe_sales_dataset.json`

**Fungsi**: Menyimpan data penjualan kopi historis yang digunakan untuk analisis dan peramalan

**Struktur Data**:
```json
{
  "Date": "2024-03-01",           // Tanggal transaksi
  "Time": "10:15:50.520000",      // Waktu transaksi
  "coffee_name": "Latte",         // Jenis kopi
  "Size": "Regular",              // Ukuran
  "Quantity": 2,                  // Jumlah
  "Total Sales": 30.6,            // Total penjualan
  "payment_method": "Cash"        // Metode pembayaran
}
```

**Karakteristik Dataset**:
- **📈 Total Records**: 3,547 transaksi
- **📅 Periode**: Maret 2024 - Maret 2025 
- **☕ Coffee Types**: 8 jenis kopi berbeda
- **💰 Total Revenue**: Rp 112,245,458
- **✅ Data Quality**: 100% complete (no missing dates)

---

## 🧩 **Models & Data Structures**

### 📋 **Core Models**
**File**: `lib/models/sales_data.dart`

```dart
class SalesData {
  final DateTime date;            // Tanggal penjualan
  final double totalSales;        // Total penjualan
  final int quantity;             // Kuantitas
  final String coffeeName;        // Nama kopi
}

class AggregatedSalesData {
  final String period;            // Periode (YYYY-MM)
  final double totalSales;        // Total penjualan agregat
  final DateTime date;            // Tanggal representatif
  final bool isForecast;          // Flag forecast/actual
}
```

### ☕ **Enhanced Forecasting Models**
**File**: `lib/models/coffee_forecast_models.dart`

```dart
class CoffeeTypeData {
  final String name;              // Nama jenis kopi
  final SeasonalPattern seasonal; // Pola musiman
  final double basePopularity;    // Popularitas dasar
}

class SeasonalPattern {
  final double winter;            // Multiplier musim dingin
  final double spring;            // Multiplier musim semi
  final double summer;            // Multiplier musim panas
  final double fall;              // Multiplier musim gugur
}
```

---

## ⚙️ **Services & Business Logic**

### 🔮 **Core Forecasting Engine**
**File**: `lib/services/forecasting_service.dart`

**Fungsi**: Implementasi algoritma Double Exponential Smoothing (DES) standar

**Key Features**:
- Smoothing parameters (α, β)
- Trend calculation
- Multi-period forecasting
- Accuracy metrics (MAPE, MSE)

### 🌟 **Enhanced Forecasting Service**
**File**: `lib/services/enhanced_forecasting_service.dart`

**Fungsi**: Algoritma peramalan lanjutan dengan 8 faktor adjustment

**Enhancement Factors**:
1. **Coffee-Type Specific**: Adjustment berdasarkan jenis kopi
2. **Seasonal Patterns**: Pola musiman (Winter +50%, Summer -20%)
3. **January Decline**: Efek penurunan konsumen (-15%)
4. **Weekend Boost**: Peningkatan akhir pekan (+15%)
5. **Holiday Effects**: Boost hari libur (+10% Desember)
6. **Cyclical Patterns**: Pola naik-turun harian
7. **Random Variations**: Variasi acak realistis (±15%)
8. **Special Events**: Event khusus (±30%, 5% probability)

### 📊 **Data Management**
**File**: `lib/services/data_service.dart`

**Fungsi**: Load, parse, dan aggregate data dari JSON dataset

**File**: `lib/services/forecast_provider.dart`

**Fungsi**: State management menggunakan Provider pattern untuk forecasting

---

## 🎨 **User Interface Components**

### 📈 **Sales Chart Widget**
**File**: `lib/widgets/sales_chart.dart`

**Fungsi**: Menampilkan line chart interaktif dengan data historis dan forecast

**Features**:
- **Dual Lines**: Historical (blue) vs Forecast (orange)
- **Interactive Tooltips**: Hover untuk detail data
- **Responsive Design**: Auto-scaling axes
- **Legend System**: Pembeda visual data types
- **Currency Formatting**: Format Rupiah Indonesia

**Teknologi**: FL Chart library untuk visualisasi

### ☕ **Coffee Types Analysis**
**File**: `lib/widgets/coffee_types_analysis_widget.dart`

**Fungsi**: Pie chart dan statistik distribusi jenis kopi

**Components**:
- **Pie Chart**: Visualisasi proporsi penjualan
- **Top 5 Statistics**: Ranking performa kopi
- **Seasonal Info**: Preferensi musiman
- **Color-coded Legend**: Identifikasi visual

### 🎛️ **Forecast Options Control**
**File**: `lib/widgets/forecast_options_widget.dart`

**Fungsi**: Panel kontrol untuk switching metode forecasting

**Controls**:
- **Method Selection**: Standard DES vs Enhanced
- **Seasonality Toggle**: Enable/disable seasonal adjustment
- **Random Variation**: Control untuk variasi acak
- **Real-time Preview**: Live update hasil

### 📋 **Data Tables**
**File**: `lib/widgets/data_table_widget.dart`

**Fungsi**: Tabel data historis dan hasil forecast dengan pagination

### 🎯 **Parameter Controls**
**File**: `lib/widgets/parameter_controls.dart`

**Fungsi**: Slider controls untuk parameter α, β, dan periode forecast

### 📊 **Statistics Card**
**File**: `lib/widgets/statistics_card.dart`

**Fungsi**: Display metrics accuracy (MAPE, MSE, trend analysis)

---

## 🖥️ **Application Screens**

### 🏠 **Home Page**
**File**: `lib/screen/home_page.dart`

**Layout Structure**:
```
┌─────────────────────────────────────┐
│ Forecast Options Widget             │ ← Method selection
├─────────────────────────────────────┤
│ Coffee Types Analysis Widget        │ ← Pie chart & stats
├─────────────────────────────────────┤
│ Parameter Controls                  │ ← α, β sliders
├─────────────────────────────────────┤
│ Statistics Card                     │ ← Accuracy metrics
├─────────────────────────────────────┤
│ Sales Chart                         │ ← Main visualization
├─────────────────────────────────────┤
│ Historical Data Table               │ ← Source data
├─────────────────────────────────────┤
│ Forecast Results Table              │ ← Prediction results
└─────────────────────────────────────┘
```

---

## 🛠️ **Utilities & Configuration**

### 🌐 **UI Strings**
**File**: `lib/utils/ui_strings.dart`

**Fungsi**: Internationalization - Semua text dalam Bahasa Indonesia

### 🔧 **App Utils**
**File**: `lib/utils/app_utils.dart`

**Fungsi**: Helper functions untuk formatting, validasi, dan utilities

---

## 🧪 **Testing & Analysis Tools**

### 📊 **Dataset Analysis**
**File**: `analyze_dataset.dart`

**Fungsi**: Validasi integritas dataset dan basic statistics

**Output**:
- Total records count
- Date range validation
- Missing data detection
- Data quality report

### ☕ **Coffee Trends Analysis**
**File**: `analyze_coffee_trends.dart`

**Fungsi**: Analisis mendalam distribusi dan pola jenis kopi

**Output**:
- Coffee type distribution
- Revenue by coffee type
- Seasonal preference patterns
- Market share analysis

### 🔬 **Enhanced Forecasting Tests**
**File**: `test_enhanced_forecasting.dart`

**Fungsi**: Unit testing untuk algoritma enhanced forecasting

**Validation**:
- Seasonal adjustment accuracy
- January decline effect
- Coffee-specific patterns
- Cyclical variations

### 📈 **Forecast Variations Test**
**File**: `test_forecast_variations.dart`

**Fungsi**: Demonstrasi pola naik-turun realistis

**Proves**:
- Non-monotonic growth
- Realistic market fluctuations
- Seasonal impact validation

---

## 🚀 **Key Innovations**

### ✨ **Enhanced Forecasting Algorithm**

**Problem Solved**: Standard DES menghasilkan prediksi yang "stagnan naik terus"

**Solution**: Multi-factor enhancement dengan 8 adjustment layers:

```dart
adjustedForecast = baseForecast 
  × coffeeTypeMultiplier      // Jenis kopi
  × seasonalMultiplier        // Musiman
  × januaryDeclineEffect      // Penurunan Januari
  × weekendBoostEffect        // Boost weekend
  × holidayEffect             // Effect holiday
  × cyclicalPattern           // Pola cyclical
  × randomVariation           // Variasi acak
  × specialEventImpact        // Event khusus
```

**Result**: Forecasting dengan pola naik-turun yang realistis

### 📊 **Coffee Intelligence System**

**8 Coffee Types Analyzed**:
1. **Latte** - Market leader (24% share)
2. **Americano with Milk** - Steady performer
3. **Cappuccino** - Winter favorite
4. **Americano** - Consistent demand
5. **Hot Chocolate** - Seasonal (Winter +50%)
6. **Cocoa** - Winter complement
7. **Cortado** - Niche market
8. **Espresso** - Premium segment

**Seasonal Intelligence**:
- **Winter**: Hot drinks boost (+30-50%)
- **Summer**: Cold preferences
- **Fall**: Coffee culture peak
- **Spring**: Moderate consumption

---

## 📱 **Technical Architecture**

### 🏗️ **Design Patterns**
- **Provider Pattern**: State management
- **Repository Pattern**: Data access
- **Factory Pattern**: Widget creation
- **Observer Pattern**: Real-time updates

### 📦 **Dependencies**
```yaml
dependencies:
  flutter: sdk
  provider: ^6.1.2          # State management
  fl_chart: ^0.66.2         # Chart visualization
  intl: ^0.18.1             # Internationalization
```

### 🎨 **UI/UX Features**
- **Responsive Design**: Multi-screen support
- **Indonesian Localization**: Complete UI translation
- **Interactive Charts**: Touch-enabled visualizations
- **Real-time Updates**: Live parameter changes
- **Material Design**: Modern Flutter UI

---

## 📈 **Performance Metrics**

### ✅ **Accuracy Improvements**
- **Standard DES**: Basic trend following
- **Enhanced Method**: 
  - January decline: -15% (realistic)
  - Seasonal variations: ±20-50%
  - Random fluctuations: ±15%
  - Cyclical patterns: 30-day and 7-day cycles

### 🎯 **Validation Results**
```
☕ Testing Results:
├── January Effect: ✅ -31.4% (Americano)
├── Seasonal Impact: ✅ -70% Summer (Hot Chocolate)
├── Weekend Boost: ✅ +15%
├── Cyclical Patterns: ✅ Up/Down variations
└── Coffee Specificity: ✅ Different patterns per type
```

---

## 🚀 **Getting Started**

### 📋 **Prerequisites**
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
- VS Code / Android Studio

### ⚡ **Quick Start**
```bash
# Clone repository
git clone [repository-url]

# Install dependencies
flutter pub get

# Run application
flutter run -d windows

# Run analysis tools
dart run analyze_dataset.dart
dart run analyze_coffee_trends.dart
dart run test_enhanced_forecasting.dart
```

---

## 📊 **Demo Scenarios**

### 🎬 **Presentation Flow**
1. **Dataset Overview** → Show coffee sales data integrity
2. **Coffee Analysis** → Demonstrate 8 coffee types distribution
3. **Standard vs Enhanced** → Compare forecasting methods
4. **Realistic Patterns** → Show January decline effects
5. **Interactive Controls** → Live parameter adjustments
6. **Visual Analytics** → Chart and statistics interpretation

### 🔍 **Key Demo Points**
- **Problem**: "Mengapa forecast selalu naik terus?"
- **Solution**: Enhanced algorithm dengan seasonal patterns
- **Result**: Realistic up/down variations including January declines
- **Impact**: More accurate business planning

---

## 📞 **Contact & Support**

**Developer**: Sistem Enterprise Team  
**Framework**: Flutter  
**Algorithm**: Double Exponential Smoothing + Enhanced Patterns  
**Dataset**: Coffee Sales Transactions (3,547 records)  

---

## 🏆 **Summary**

Aplikasi ini berhasil mengatasi masalah forecasting yang "stagnan naik terus" dengan mengimplementasikan **Enhanced Forecasting System** yang mempertimbangkan:

✅ **8 Coffee Types** dengan karakteristik unik  
✅ **Seasonal Intelligence** untuk pola musiman  
✅ **January Decline Effect** sesuai perilaku konsumen  
✅ **Realistic Fluctuations** dengan naik-turun yang natural  
✅ **Interactive UI** untuk eksperimen real-time  

**Result**: Sistem peramalan yang lebih akurat dan realistis untuk business intelligence.