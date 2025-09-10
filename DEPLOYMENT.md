# Panduan Deployment dan Penggunaan

## 📱 Deployment Options

### 1. Build untuk Windows
```bash
flutter build windows
```

### 2. Build untuk Android
```bash
flutter build apk --release
# atau untuk AAB (Android App Bundle)
flutter build appbundle --release
```

### 3. Build untuk Web
```bash
flutter build web
```

### 4. Build untuk iOS (MacOS required)
```bash
flutter build ios
```

## 🚀 Cara Menjalankan Aplikasi

### Development Mode
```bash
# Untuk Windows
flutter run -d windows

# Untuk Android (dengan device/emulator terhubung)
flutter run -d android

# Untuk Web
flutter run -d chrome
```

### Production Build
```bash
# Windows executable
flutter build windows --release
# File akan tersedia di: build/windows/runner/Release/

# Android APK
flutter build apk --release
# File akan tersedia di: build/app/outputs/flutter-apk/
```

## 📊 Panduan Penggunaan Aplikasi

### 1. **Memuat Data**
- Aplikasi akan otomatis memuat dataset kopi saat pertama kali dibuka
- Data akan diagregasi berdasarkan bulan
- Jika terjadi error, gunakan tombol refresh untuk memuat ulang

### 2. **Menyesuaikan Parameter**
- **Alpha (α)**: Gunakan slider untuk mengatur nilai smoothing (0.1 - 1.0)
  - Nilai tinggi: Lebih responsif terhadap perubahan terbaru
  - Nilai rendah: Lebih stabil, kurang responsif
- **Forecast Periods**: Pilih jumlah bulan yang ingin diramalkan (1-12 bulan)

### 3. **Membaca Hasil**
- **Grafik**: Menampilkan data historis (garis biru) dan forecast (garis oranye putus-putus)
- **Tabel Data**: Menampilkan nilai aktual dan hasil peramalan dengan format mata uang
- **Statistik**: Menampilkan ringkasan data dan metrik akurasi (MAE, MSE)

### 4. **Interpretasi Metrik Akurasi**
- **MAE (Mean Absolute Error)**: Rata-rata kesalahan absolut
  - Nilai lebih kecil = prediksi lebih akurat
- **MSE (Mean Squared Error)**: Rata-rata kuadrat kesalahan
  - Memberikan penalti lebih besar untuk kesalahan yang besar

## 🔧 Troubleshooting

### Error Loading Data
- Pastikan file `coffe_sales_dataset.json` ada di folder `lib/dataset/`
- Periksa format JSON dalam dataset
- Restart aplikasi jika diperlukan

### Performance Issues
- Untuk dataset besar, pertimbangkan untuk mengurangi jumlah periode forecast
- Pastikan device memiliki RAM yang cukup

### Build Errors
- Jalankan `flutter clean` kemudian `flutter pub get`
- Pastikan Flutter SDK versi terbaru
- Periksa kompatibilitas dependensi

## 📈 Tips Optimisasi Parameter

### Pemilihan Alpha
- **α = 0.1-0.3**: Untuk data yang stabil dengan sedikit fluktuasi
- **α = 0.4-0.7**: Untuk data dengan tren yang moderat
- **α = 0.8-1.0**: Untuk data yang sangat dinamis dan berubah cepat

### Validasi Hasil
1. Perhatikan trend data historis
2. Bandingkan hasil forecast dengan ekspektasi bisnis
3. Gunakan metrik MAE dan MSE untuk evaluasi objektif
4. Test dengan berbagai nilai alpha untuk hasil optimal

## 🎯 Use Cases

### 1. **Perencanaan Inventory**
- Gunakan hasil forecast untuk menentukan kebutuhan stok
- Pertimbangkan safety stock berdasarkan variabilitas data

### 2. **Budgeting dan Planning**
- Estimasi revenue di periode mendatang
- Perencanaan resource dan staffing

### 3. **Analisis Trend**
- Identifikasi pola musiman dalam penjualan
- Evaluasi efektivitas strategi marketing

## 📝 Catatan Penting

- DES cocok untuk data dengan trend linear
- Untuk data musiman, pertimbangkan menggunakan metode Seasonal DES
- Selalu validasi hasil dengan data aktual saat tersedia
- Update parameter secara berkala sesuai perubahan pola bisnis
