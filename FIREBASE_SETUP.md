# Firebase Setup

Panduan ini dipakai untuk mengaktifkan Firebase Analytics dan Crashlytics pada project ini.

## App ID Saat Ini

Android:

- `applicationId`: `com.example.submission_flutter_expert`

iOS:

- `PRODUCT_BUNDLE_IDENTIFIER`: `com.example.submissionFlutterExpert`

Kalau kamu mau pakai app id lain yang lebih rapi, ganti dulu app id Android dan iOS sebelum mendaftarkan app ke Firebase.

## 1. Buat Project Firebase

1. Buka Firebase Console.
2. Klik `Add project`.
3. Buat project baru, misalnya `submission-expert`.
4. Aktifkan Google Analytics saat diminta.

Referensi:

- https://firebase.google.com/docs/flutter/setup

## 2. Daftarkan Android App

1. Di Firebase Console, pilih `Add app` lalu pilih Android.
2. Isi Android package name:
   `com.example.submission_flutter_expert`
3. Download file `google-services.json`.
4. Simpan file ke:
   `android/app/google-services.json`

## 3. Daftarkan iOS App

1. Di Firebase Console, pilih `Add app` lalu pilih iOS.
2. Isi iOS bundle ID:
   `com.example.submissionFlutterExpert`
3. Download file `GoogleService-Info.plist`.
4. Simpan file ke:
   `ios/Runner/GoogleService-Info.plist`
5. Tambahkan file itu ke target `Runner` di Xcode jika belum otomatis terbaca.

## 4. Jalankan App

Setelah dua file config sudah masuk:

```bash
flutter clean
flutter pub get
flutter run
```

## 5. Test Firebase Analytics

Yang sudah terpasang di project:

- screen tracking via `FirebaseAnalyticsObserver`
- event pencarian movie
- event pencarian TV series

Cara ngetes:

1. Jalankan app.
2. Buka halaman search movie.
3. Cari judul film, misalnya `spiderman`.
4. Buka halaman search TV.
5. Cari judul TV series.
6. Cek Firebase Console:
   `Analytics > DebugView` atau `Analytics > Events`

Screenshot yang disarankan:

- halaman `Analytics`
- event `search`

Referensi:

- https://firebase.google.com/docs/analytics/get-started?platform=flutter

## 6. Test Firebase Crashlytics

Yang sudah terpasang di project:

- fatal error handler
- non-fatal error logger
- tombol test di halaman `About`

Cara ngetes:

1. Jalankan app di device/emulator.
2. Masuk ke halaman `About`.
3. Tekan `Send Test Non-Fatal`.
4. Tunggu beberapa saat, lalu cek Firebase Console pada `Crashlytics`.
5. Tekan `Send Test Crash` untuk memicu crash sengaja.
6. Buka lagi app setelah crash agar report terkirim penuh.

Screenshot yang disarankan:

- halaman `Crashlytics`
- issue non-fatal
- issue fatal/test crash

Referensi:

- https://firebase.google.com/docs/crashlytics/flutter/get-started

## 7. Checklist Submission

- `google-services.json` sudah ada di `android/app/`
- `GoogleService-Info.plist` sudah ada di `ios/Runner/`
- app berhasil jalan
- event search muncul di Analytics
- non-fatal error muncul di Crashlytics
- test crash muncul di Crashlytics
- screenshot Analytics sudah diambil
- screenshot Crashlytics sudah diambil

## Catatan

Implementasi di code dibuat aman:

- kalau file config Firebase belum ada, app tetap bisa jalan
- Analytics dan Crashlytics baru aktif penuh setelah file config dimasukkan
