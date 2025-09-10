# Coffee Sales Forecasting App

Aplikasi mobile Flutter yang mengimplementasikan metode **Double Exponential Smoothing (DES)** untuk meramalkan penjualan kopi berdasarkan data historis.

## 🎯 Tujuan Aplikasi

Mengembangkan aplikasi peramalan yang intuitif dan fungsional untuk memprediksi data penjualan dan trend, ditujukan untuk analis data, manajer bisnis, atau siapa pun yang tertarik pada peramalan data.

## ✨ Fitur Utama

### 1. **Manajemen Data**
- Membaca dan mengolah dataset penjualan kopi dari file JSON
- **Konversi Mata Uang Otomatis**: Data USD dikonversi ke IDR (1 USD = 15,300 IDR)
- Agregasi data berdasarkan periode bulanan
- Visualisasi data historis dalam bentuk tabel dan grafik

### 2. **Implementasi Double Exponential Smoothing**
- **Single Exponential Smoothing (SES)**: S'ₜ = α × Xₜ₋₁ + (1-α) × S'ₜ₋₁
- **Double Exponential Smoothing (DES)**: S''ₜ = α × S'ₜ + (1-α) × S''ₜ₋₁
- Perhitungan konstanta: 
  - aₜ = 2S'ₜ - S''ₜ
  - bₜ = (α/(1-α)) × (S'ₜ - S''ₜ)
- Peramalan: Fₜ = aₜ + bₜ × m

### 3. **Kontrol Parameter**
- Slider untuk menyesuaikan nilai Alpha (α) dari 0.1 hingga 1.0
- Pengaturan jumlah periode peramalan (1-12 bulan)
- Update real-time saat parameter diubah

### 4. **Visualisasi Data**
- Grafik interaktif menggunakan FL Chart
- Line chart untuk data historis dan hasil peramalan
- Tabel data dengan format mata uang Rupiah
- Indikator visual untuk membedakan data aktual dan forecast

### 5. **Statistik dan Akurasi**
- Ringkasan statistik data (total, rata-rata, min, max)
- Metrik akurasi: Mean Absolute Error (MAE) dan Mean Squared Error (MSE)
- Informasi metodologi DES

## 🛠️ Teknologi yang Digunakan

- **Flutter**: Framework UI cross-platform
- **Provider**: State management
- **FL Chart**: Visualisasi grafik interaktif
- **Intl**: Format angka dan mata uang

## 📁 Struktur Proyek

```
lib/
├── main.dart                   # Entry point aplikasi
├── models/
│   └── sales_data.dart        # Model data penjualan
├── services/
│   ├── data_service.dart      # Service untuk membaca data
│   ├── forecasting_service.dart # Implementasi algoritma DES
│   └── forecast_provider.dart  # State management dengan Provider
├── widgets/
│   ├── data_table_widget.dart # Widget tabel data
│   ├── sales_chart.dart       # Widget grafik
│   ├── parameter_controls.dart # Widget kontrol parameter
│   └── statistics_card.dart   # Widget statistik
├── screen/
│   └── home_page.dart         # Halaman utama
├── utils/
│   └── app_utils.dart         # Utility functions & currency helper
└── dataset/
    └── coffe_sales_dataset.json # Dataset penjualan kopi

test/
├── widget_test.dart           # Test algoritma DES
└── currency_test.dart         # Test konversi mata uang
```

## 🚀 Cara Menjalankan

1. **Pastikan Flutter sudah terinstall**
   ```bash
   flutter doctor
   ```

2. **Clone atau download proyek**

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Jalankan aplikasi**
   ```bash
   flutter run
   ```

5. **Jalankan test (opsional)**
   ```bash
   # Test semua
   flutter test
   
   # Test algoritma DES saja
   flutter test test/widget_test.dart
   
   # Test konversi mata uang saja  
   flutter test test/currency_test.dart
   ```

## 📊 Dataset

Aplikasi menggunakan dataset penjualan kopi dengan struktur:
- `Date`: Tanggal transaksi
- `money`: Nilai penjualan (dalam USD, dikonversi otomatis ke IDR)
- `coffee_name`: Jenis kopi
- `Month_name`: Nama bulan
- Dan field lainnya

Data diagregasi berdasarkan bulan untuk proses peramalan.

## 💱 Konversi Mata Uang

### Fitur Konversi Otomatis
- **Data Asli**: Dataset menggunakan mata uang USD
- **Tampilan Aplikasi**: Semua nilai ditampilkan dalam IDR (Rupiah)
- **Kurs Referensi**: 1 USD = 15,300 IDR (September 2025)
- **Proses Konversi**: Dilakukan otomatis saat memuat data

### Contoh Konversi
```
USD $38.70 → IDR Rp 592,110
USD $28.90 → IDR Rp 442,170  
USD $45.20 → IDR Rp 691,560
```

### Pembaruan Kurs
Untuk memperbarui kurs mata uang, edit nilai `usdToIdrRate` di file:
```
lib/utils/app_utils.dart
```

## 🧮 Algoritma Double Exponential Smoothing

### Langkah 1: Single Exponential Smoothing
```
S'₁ = X₁ (nilai awal)
S'ₜ = α × Xₜ₋₁ + (1-α) × S'ₜ₋₁
```

### Langkah 2: Double Exponential Smoothing
```
S''₁ = S'₁ (nilai awal)
S''ₜ = α × S'ₜ + (1-α) × S''ₜ₋₁
```

### Langkah 3: Perhitungan Konstanta
```
aₜ = 2S'ₜ - S''ₜ
bₜ = (α/(1-α)) × (S'ₜ - S''ₜ)
```

### Langkah 4: Peramalan
```
Fₜ₊ₘ = aₜ + bₜ × m
```

dimana:
- **α**: Parameter smoothing (0.1 ≤ α ≤ 1.0)
- **m**: Jumlah periode ke depan yang akan diramalkan
- **Xₜ**: Data aktual pada periode t
- **S'ₜ**: Single smoothing pada periode t
- **S''ₜ**: Double smoothing pada periode t

## 📱 Screenshot Aplikasi

### Halaman Utama
- Kontrol parameter Alpha dan periode peramalan
- Statistik ringkasan dan akurasi
- Grafik interaktif data historis dan forecast
- Tabel data aktual dan hasil peramalan

### Fitur Interaktif
- Slider untuk mengatur Alpha (responsivitas terhadap perubahan)
- Pilihan jumlah periode peramalan
- Refresh data dan parameter adjustment dialog

## 🎯 Manfaat dan Kegunaan

1. **Perencanaan Inventory**: Membantu memprediksi kebutuhan stok kopi
2. **Analisis Trend**: Mengidentifikasi pola penjualan musiman
3. **Decision Making**: Mendukung pengambilan keputusan bisnis
4. **Educational**: Memahami konsep dan implementasi metode peramalan

## 🔮 Pengembangan Lanjutan

- [ ] Import data dari berbagai format (CSV, Excel)
- [ ] Implementasi metode peramalan lainnya (ARIMA, Seasonal DES)
- [ ] Export hasil peramalan
- [ ] Notifikasi dan reminder
- [ ] Dashboard analitik yang lebih komprehensif

## 📄 Lisensi

Proyek ini dibuat untuk keperluan edukasi dan pembelajaran implementasi algoritma peramalan dalam Flutter.

---

**Dikembangkan dengan ❤️ menggunakan Flutter**
