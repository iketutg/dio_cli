# Aplikasi Prediksi Zodiak (dio_cli)

Aplikasi Flutter yang menggunakan Dio untuk memanggil API prediksi berdasarkan tanggal lahir dan fokus (cinta, karir, atau keuangan). Hasil yang ditampilkan berupa zodiak dan teks prediksi.

## Ringkasan Fitur
- Form input: tanggal lahir dan pilihan fokus (cinta, karir, keuangan).
- Panggilan API menggunakan Dio dengan logging interceptor.
- Penanganan error terstruktur di ViewModel dan Usecase.
- Menampilkan hasil: zodiak dan isi prediksi.

## Arsitektur
Mengikuti pola Clean Architecture (lapisan `core`, `domain`, `data`, `presentation`):
- Core: konfigurasi Dio dan interceptor  
  - [dio_client.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/core/dio_client.dart)
  - [logging_interceptor.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/core/interceptors/logging_interceptor.dart)
- Domain: entitas, request, dan use case  
  - [prediction_entity.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/domain/entites/prediction_entity.dart)  
  - [prediction_request.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/domain/entites/prediction_request.dart)  
  - [prediction_usecase.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/domain/usecase/prediction_usecase.dart)
- Data: model dan service API  
  - [prediction_model.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/data/models/prediction_model.dart)  
  - [prediction_api_service.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/data/services/prediction_api_service.dart)  
  - [prediction_mapper.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/data/mapper/prediction_mapper.dart)
- Presentation: UI dan ViewModel  
  - [predection_form_page.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/presentation/pages/predection_form_page.dart)  
  - [prediction_view_model.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/presentation/viewmodel/prediction_view_model.dart)
- Entry point:  
  - [main.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/main.dart)

## Struktur Folder
```
lib/
 ├── main.dart
 ├── core/
 │   ├── dio_client.dart
 │   └── interceptors/
 │       └── logging_interceptor.dart
 ├── domain/
 │   ├── entites/
 │   │   ├── prediction_entity.dart
 │   │   └── prediction_request.dart
 │   └── usecase/
 │       └── prediction_usecase.dart
 ├── data/
 │   ├── mapper/
 │   │   └── prediction_mapper.dart
 │   ├── models/
 │   │   ├── prediction_model.dart
 │   │   └── prediction_request_dto.dart
 │   └── services/
 │       └── prediction_api_service.dart
 └── presentation/
     ├── pages/
     │   └── predection_form_page.dart
     └── viewmodel/
         └── prediction_view_model.dart
```

## Persyaratan
- Flutter SDK (versi stabil terbaru).
- Android Studio atau Xcode (untuk emulator/simulator).
- Chrome (untuk menjalankan di web).

## Menjalankan Aplikasi
- Android:
  ```
  flutter run -d emulator-5554
  ```
  atau hubungkan perangkat fisik dan jalankan:
  ```
  flutter run
  ```
  Catatan: Izin internet sudah diaktifkan di `android/app/src/main/AndroidManifest.xml`.

- Web (Chrome):
  ```
  flutter run -d chrome --web-browser-flag "--disable-web-security"
  ```
  Perintah ini diperlukan karena API eksternal tidak mengizinkan CORS untuk localhost.

- Test:
  ```
  flutter test
  ```

## Konfigurasi Jaringan
- Base URL: diatur pada [dio_client.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/core/dio_client.dart)  
  ```
  https://www.bayardong.id/globalinstitute/api
  ```
- Endpoint: `POST /predict`  
  Body (JSON) dikirim melalui DTO:
  ```json
  {
    "dob": "YYYY-MM-DD",
    "focus": "cinta|karir|keuangan"
  }
  ```
- Contoh respons yang digunakan oleh aplikasi:
  ```json
  {
    "zodiac": "Aquarius",
    "prediction": "Hari ini akan ada peluang baru dalam karier."
  }
  ```

## Hasil Aplikasi
Di halaman form, pengguna memilih tanggal lahir dan fokus, lalu menekan tombol Submit.  
Jika sukses, aplikasi menampilkan:
- Baris zodiak: mis. `Zodiac: Aquarius`
- Teks prediksi: mis. `Hari ini akan ada peluang baru dalam karier.`

Komponen UI: lihat [predection_form_page.dart](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/presentation/pages/predection_form_page.dart).  
Alur data: ViewModel → Usecase → ApiService → Model → UI.

## Screenshot Aplikasi
Berikut tampilan hasil dari menjalankan aplikasi (diambil dari folder `output`):

**Page-01 — form input**  
![Page 01 — form input](output/page-01.png)

**Page-02 — memilih tanggal lahir**  
![Page 02 — memilih tanggal lahir](output/page-02.png)

**Page-03 — memilih focus**  
![Page 03 — memilih focus](output/page-03.png)

**Page-04 — process loading setelah di tekan submit**  
![Page 04 — process loading setelah di tekan submit](output/page-04.png)

**Page-05 — hasil dari zodiact prediction**  
![Page 05 — hasil dari zodiact prediction](output/page-05.png)

## Profil
Silakan lengkapi data berikut sesuai identitas Anda:
- NIM: [isi di sini]
- Nama: [isi di sini]
- Jurusan: [isi di sini]
- Kelas: [isi di sini]

## Catatan Tambahan
- Token otentikasi pada [`dio_client.dart`](file:///Users/iketutgunawan/Learning/Kampus/temp/dio_cli/lib/core/dio_client.dart) saat ini berupa placeholder dan kemungkinan menyebabkan `401 Unauthorized` jika server memerlukan token valid.
- Di Android/iOS, CORS tidak menjadi masalah; isu CORS hanya berlaku saat menjalankan di web (browser).
