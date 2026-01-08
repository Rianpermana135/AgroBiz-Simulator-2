# AgroBiz Simulator - Roastery Kopi Feasibility Calculator

**Nama:** Rian Permana  
**NIM:** [Masukkan NIM Anda]  
**Topik:** Roastery Kopi & Kopi Bubuk

## Deskripsi Kasus
Aplikasi ini dirancang untuk mensimulasikan kelayakan bisnis pabrik penyangraian kopi (Roastery). Pengguna dapat memasukkan parameter biaya investasi (CAPEX) seperti mesin roasting dan perizinan, biaya operasional (OPEX) seperti harga green bean dan gas, serta target produksi bulanan. Aplikasi kemudian menghitung apakah bisnis tersebut layak berdasarkan BEP, Profit Margin, dan ROI.

### Nilai Default (Simulasi Roastery Skala Kecil)
Aplikasi ini sudah diisi dengan nilai awal (default) untuk memudahkan simulasi:
- **CAPEX:** Mesin Roasting (+Grinder) Rp 25jt, Renovasi Rp 10jt, Izin P-IRT Rp 2jt.
- **OPEX:** Green Bean Rp 60rb/kg, Kemasan Rp 3rb/pcs.
- **Biaya Tetap:** Gaji Pegawai (1 orang) Rp 3.5jt/bulan, Listrik/Gas Rp 1jt/bulan.
- **Target:** Produksi 100 kg/bulan dengan Harga Jual Rata-rata Rp 120rb/kg.

Pengguna dapat mengubah angka-angka ini atau menggunakan **Slider** untuk melihat perubahan profit secara real-time saat kapasitas produksi dinaikkan/diturunkan.

## Rumus yang Digunakan

### 1. Total CAPEX (Modal Awal)
$$
CAPEX = \text{Harga Mesin} + \text{Renovasi} + \text{Perizinan}
$$

### 2. OPEX (Biaya Operasional Bulanan)
$$
VariableCostPerUnit = \text{Harga Bahan Baku (per kg)} + \text{Biaya Kemasan (per unit)}
$$
$$
TotalOPEX = (\text{VariableCostPerUnit} \times \text{Target Produksi}) + \text{Upah Tenaga Kerja} + \text{Biaya Energi}
$$

### 3. Estimasi Laba Bersih (Net Profit)
$$
Revenue = \text{Harga Jual} \times \text{Target Produksi}
$$
$$
Profit = Revenue - TotalOPEX
$$

### 4. Break Even Point (BEP)
$$
BEP (Unit) = \frac{\text{Fixed Costs (Upah + Energi)}}{\text{Harga Jual} - \text{Variable Cost per Unit}}
$$
$$
BEP (Rupiah) = BEP (Unit) \times \text{Harga Jual}
$$

### 5. Return on Investment (ROI)
Perhitungan ROI disetahunkan (Annualized ROI):
$$
ROI = \frac{\text{Profit Bulanan} \times 12}{\text{Total CAPEX}} \times 100\%
$$

### 6. Payback Period
$$
PaybackPeriod (Bulan) = \frac{\text{Total CAPEX}}{\text{Profit Bulanan}}
$$

## Identitas Aplikasi
- **Framework:** Flutter (Dart)
- **Platform:** Android & Web
- **State Management:** `setState` (Stateless Data)
- **Chart Library:** `fl_chart`

## Link Demo & Download
- **Web Demo:** [Masukkan Link Vercel Anda di Sini]
- **Download APK:** [Link ke Halaman Releases GitHub]

## Cara Menjalankan Project (Local)
1. Pastikan Flutter SDK sudah terinstal.
2. Clone repository ini.
3. Jalankan `flutter pub get`.
4. Run aplikasi:
   - Android: `flutter run`
   - Web: `flutter run -d chrome`

## Build Release
**Android APK:**
```bash
flutter build apk --release
```
File output: `build/app/outputs/flutter-apk/app-release.apk`

**Web:**
```bash
flutter build web --release
```
File output: folder `build/web` (untuk di-upload ke Vercel).

## Screenshots
*(Tambahkan screenshot aplikasi di sini)*
