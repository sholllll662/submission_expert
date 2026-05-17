# Submission Flutter Expert

[![CI](https://github.com/sholllll662/submission_expert/actions/workflows/ci.yml/badge.svg)](https://github.com/sholllll662/submission_expert/actions/workflows/ci.yml)

Submission final untuk kelas Dicoding **Menjadi Flutter Developer Expert**.

## Fitur Utama

- Menampilkan daftar film: now playing, popular, dan top rated.
- Menampilkan daftar TV series: on the air, popular, dan top rated.
- Menampilkan detail movie dan TV series beserta recommendation.
- Mendukung pencarian movie dan TV series.
- Menyimpan watchlist movie dan TV series.
- Menggunakan state management `flutter_bloc`.
- Menjalankan pengujian otomatis dengan GitHub Actions.

## Tech Stack

- Flutter
- `flutter_bloc`
- `get_it`
- `http`
- `sqflite`
- `cached_network_image`

## Continuous Integration

Project ini memakai **GitHub Actions** untuk menjalankan pipeline berikut:

- `flutter pub get`
- `flutter analyze`
- `flutter test`

Workflow akan berjalan otomatis setiap ada `push` dan `pull_request` ke branch `main` atau `master`.

## Firebase

Project ini sudah disiapkan untuk integrasi:

- Firebase Analytics
- Firebase Crashlytics

Panduan pemasangan file konfigurasi Firebase ada di:

- [FIREBASE_SETUP.md](./FIREBASE_SETUP.md)

## Repository

Repository publik:

- https://github.com/sholllll662/submission_expert

## Menjalankan Project

```bash
flutter pub get
flutter run
```

## Menjalankan Test

```bash
flutter test
```
