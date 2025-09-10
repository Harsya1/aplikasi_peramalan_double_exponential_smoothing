# Panduan Konversi Mata Uang

## 💱 Sistem Konversi USD ke IDR

### Latar Belakang
Dataset coffee sales menggunakan mata uang USD, namun untuk keperluan analisis di Indonesia, aplikasi secara otomatis mengkonversi semua nilai ke dalam Rupiah (IDR).

### Konfigurasi Kurs

#### Lokasi File Konfigurasi
```
lib/utils/app_utils.dart
```

#### Nilai Kurs Saat Ini
```dart
// Currency Exchange Rate (USD to IDR)
// Kurs September 2025 - sekitar 15,300 IDR per 1 USD
static const double usdToIdrRate = 15300.0;
```

### Cara Memperbarui Kurs

#### 1. **Manual Update**
Edit file `lib/utils/app_utils.dart`:
```dart
class AppConstants {
  // ... kode lainnya ...
  
  // Update nilai kurs di sini
  static const double usdToIdrRate = 15500.0; // Contoh kurs baru
}
```

#### 2. **Restart Aplikasi**
Setelah mengubah nilai kurs:
```bash
flutter hot restart
```

### Contoh Perhitungan

#### Data Asli (USD)
```json
{
  "money": 38.7,
  "Date": "2024-03-01"
}
```

#### Hasil Konversi (IDR)
```
USD $38.70 × 15,300 = IDR Rp 592,110
```

### Implementasi Teknis

#### Model Data
```dart
factory SalesData.fromJson(Map<String, dynamic> json) {
  // Konversi dari USD ke IDR
  double usdValue = json['money'].toDouble();
  double idrValue = CurrencyHelper.convertUsdToIdr(usdValue);
  
  return SalesData(
    date: DateTime.parse(json['Date']),
    value: idrValue, // Simpan dalam Rupiah
  );
}
```

#### Helper Functions
```dart
class CurrencyHelper {
  /// Konversi dari USD ke IDR
  static double convertUsdToIdr(double usdAmount) {
    return usdAmount * AppConstants.usdToIdrRate;
  }
  
  /// Format currency dalam Rupiah
  static String formatToRupiah(double amount) {
    return AppConstants.currencyFormatter.format(amount);
  }
}
```

### Dampak Konversi

#### Pada Data Historical
- Semua data penjualan historis ditampilkan dalam IDR
- Agregasi bulanan menggunakan nilai IDR
- Grafik menampilkan skala dalam jutaan/miliar Rupiah

#### Pada Forecast
- Hasil peramalan dalam IDR
- Trend analysis berdasarkan nilai IDR
- Metrik akurasi (MAE, MSE) dalam IDR

### Tips dan Rekomendasi

#### 1. **Sumber Kurs Terpercaya**
- Bank Indonesia (BI)
- Bank Central lainnya
- Platform keuangan terpercaya

#### 2. **Update Berkala**
- Review kurs setiap bulan
- Sesuaikan dengan kondisi ekonomi terkini
- Dokumentasikan perubahan kurs

#### 3. **Backup Data**
- Simpan nilai kurs lama untuk referensi
- Catat tanggal perubahan kurs
- Buat log perubahan

### Troubleshooting

#### Q: Nilai forecast terlalu tinggi/rendah?
**A:** Periksa kurs mata uang, mungkin perlu disesuaikan dengan kondisi terkini.

#### Q: Format mata uang tidak sesuai?
**A:** Periksa setting locale di `AppConstants.currencyFormatter`.

#### Q: Error saat konversi?
**A:** Pastikan data input berupa angka valid dan kurs > 0.

### Future Enhancement

#### Fitur yang Bisa Ditambahkan
1. **API Kurs Real-time**: Integrasi dengan API kurs mata uang
2. **Multi-Currency Support**: Dukungan berbagai mata uang
3. **Historical Exchange Rates**: Kurs berdasarkan tanggal historis
4. **Currency Selection**: Pilihan mata uang tampilan

#### Contoh Implementasi API Kurs
```dart
class CurrencyService {
  static Future<double> getCurrentExchangeRate() async {
    // Panggil API kurs mata uang
    // return current rate
  }
}
```

---
**Catatan**: Kurs mata uang dapat berubah sewaktu-waktu. Pastikan untuk memperbarui nilai kurs secara berkala untuk akurasi yang optimal.
