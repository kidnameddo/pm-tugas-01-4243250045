# Hello UNIMED

Aplikasi Flutter sederhana untuk memenuhi tugas Pemrograman Mobile Modul 1, **Setup Environment & Aplikasi Hello World Flutter**. Aplikasi ini menampilkan pesan Hello World, identitas mahasiswa, ikon akademik, dan tombol interaktif yang menampilkan pesan menggunakan `SnackBar`.

## Identitas Mahasiswa

- **Nama:** Rodo Lemuel Nadeak
- **NIM:** 4243250045
- **Program Studi:** Ilmu Komputer
- **Kelas:** PSIK 24C
- **Universitas:** Universitas Negeri Medan

## Teknologi yang Digunakan

- **Flutter 3.50.1** — framework pengembangan aplikasi.
- **Dart 3.14.0** — bahasa pemrograman.
- **Material Design** — sistem desain antarmuka.
- **Visual Studio Code** — editor kode.
- **GitHub Actions** — layanan otomatisasi untuk membangun APK Android.

## Fitur Aplikasi

1. Menampilkan teks utama "Hello, World!".
2. Menampilkan identitas mahasiswa.
3. Menampilkan ikon akademik.
4. Menyediakan tombol interaktif yang memunculkan `SnackBar`.

## Cara Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang dan tersedia pada terminal.

1. Buka terminal pada direktori proyek.
2. Unduh dependency yang diperlukan:

   ```bash
   flutter pub get
   ```

3. Jalankan aplikasi pada perangkat atau emulator:

   ```bash
   flutter run
   ```

4. Untuk menjalankan aplikasi melalui browser Chrome:

   ```bash
   flutter run -d chrome
   ```

5. Untuk menjalankan pengujian widget:

   ```bash
   flutter test
   ```

6. Untuk memeriksa kualitas kode:

   ```bash
   flutter analyze
   ```

## Versi Flutter dan Dart

Berikut hasil pemeriksaan versi Flutter pada environment pengembangan:

```text
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (3 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (22 days ago)
• 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
```

## Screenshot Flutter Doctor

Berikut dokumentasi hasil pemeriksaan environment menggunakan perintah `flutter doctor`.

![Screenshot Flutter Doctor](screenshots/flutter-doctor.png)

## Screenshot Aplikasi

Berikut dokumentasi tampilan aplikasi Hello UNIMED ketika dijalankan pada perangkat Android setelah APK berhasil dibangun melalui GitHub Actions.

![Screenshot Aplikasi Hello World](screenshots/hello-world.jpeg)

## Proses Build APK Android

Karena Android SDK belum tersedia pada komputer pengembangan, proses build APK dilakukan menggunakan GitHub Actions.

Tahapan yang dilakukan:

1. Menambahkan konfigurasi platform Android ke proyek Flutter.
2. Membuat workflow GitHub Actions untuk membangun APK.
3. Menjalankan proses build menggunakan runner Ubuntu.
4. Mengunduh artifact `hello-unimed-apk` setelah proses build berhasil.
5. Memasang dan menguji APK pada perangkat Android.

Hasil build:
- **Status:** Berhasil.
- **Workflow:** Build Android APK.
- **Artifact:** `hello-unimed-apk`.
- **File APK:** `app-release.apk`.

## Hasil Pengujian

| Pemeriksaan | Hasil |
|---|---|
| `flutter pub get` | Berhasil |
| `flutter test` | Berhasil, 2 pengujian lulus |
| `flutter analyze` | 2 informasi deprecated, tanpa error |
| `flutter run -d chrome` | Berhasil |
| GitHub Actions APK Build | Berhasil |
| Instalasi dan pengujian APK Android | Berhasil |
| `flutter doctor` | Android SDK dan Visual Studio belum tersedia secara lokal |

## Kendala dan Solusi

### 1. Perintah Flutter tidak dikenali oleh PowerShell

**Kendala:**

Ketika menjalankan perintah `flutter`, PowerShell menampilkan pesan bahwa perintah tersebut tidak dikenali. Hal ini terjadi karena direktori Flutter SDK belum terdaftar pada environment variable `PATH`.

**Solusi:**

Saya menjalankan Flutter menggunakan lokasi lengkap `C:\src\flutter\bin\flutter.bat`. Selanjutnya, saya menambahkan direktori `C:\src\flutter\bin` ke PATH pada sesi PowerShell agar perintah Flutter dapat digunakan secara langsung.

### 2. Android SDK tidak ditemukan

**Kendala:**

Hasil pemeriksaan `flutter doctor` menunjukkan bahwa Android SDK belum ditemukan. Akibatnya, Flutter belum dapat membangun APK Android secara langsung dari komputer pengembangan.

**Solusi:**

Saya menggunakan GitHub Actions untuk membangun APK secara online. Setelah proses build berhasil, saya mengunduh artifact APK, memindahkannya ke perangkat Android, kemudian memasang dan menguji aplikasi secara langsung.

### 3. Visual Studio belum terpasang

**Kendala:**

Flutter Doctor memberikan peringatan bahwa Visual Studio belum terpasang untuk pengembangan aplikasi Windows desktop.

**Solusi:**

Saya menggunakan Chrome sebagai target pengujian Flutter Web dan GitHub Actions untuk membangun aplikasi Android. Visual Studio dengan workload Desktop development with C++ diperlukan apabila ingin membangun aplikasi Windows desktop.

## Pernyataan Penggunaan AI

Saya menggunakan AI sebagai alat bantu dalam memahami menyusun dokumentasi proyek. Saya juga menjalankan perintah pengujian dan memeriksa hasil implementasi secara langsung. Saya bertanggung jawab untuk memahami serta memastikan hasil akhir sesuai dengan kebutuhan tugas.

## Esai: Native, Hybrid, dan Cross-platform

Dalam pengembangan aplikasi mobile, terdapat beberapa pendekatan yang dapat digunakan, yaitu Native, Hybrid, dan Cross-platform. Ketiganya memiliki karakteristik serta kebutuhan pengembangan yang berbeda.

Native merupakan pendekatan yang menggunakan bahasa dan teknologi khusus untuk sistem operasi tertentu, seperti Kotlin pada Android dan Swift pada iOS. Pendekatan ini cocok untuk aplikasi yang membutuhkan performa tinggi dan akses mendalam terhadap fitur perangkat, misalnya aplikasi kamera profesional.

Hybrid menggunakan teknologi web seperti HTML, CSS, dan JavaScript yang dijalankan melalui WebView dalam sebuah aplikasi mobile. Pendekatan ini dapat menghemat waktu dan biaya karena sebagian besar kode dapat digunakan kembali. Contoh penggunaannya adalah aplikasi katalog produk sederhana yang lebih mengutamakan penyajian informasi.

Sementara itu, Cross-platform memungkinkan pengembang membuat aplikasi untuk beberapa sistem operasi menggunakan satu basis kode dengan framework seperti Flutter atau React Native. Pendekatan ini membantu mengurangi duplikasi pekerjaan dan mempermudah pemeliharaan aplikasi. Contohnya adalah aplikasi pemesanan makanan yang tersedia di Android dan iOS.

Menurut saya, pemilihan pendekatan harus disesuaikan dengan kebutuhan proyek. Native lebih tepat ketika performa dan integrasi perangkat menjadi prioritas utama, Hybrid sesuai untuk aplikasi berbasis web sederhana, sedangkan Cross-platform cocok ketika efisiensi pengembangan dan dukungan beberapa platform dibutuhkan.

---

**Pengembang:** Rodo Lemuel Nadeak  
**Tugas:** Pemrograman Mobile, Pertemuan 1  
**Universitas:** Universitas Negeri Medan