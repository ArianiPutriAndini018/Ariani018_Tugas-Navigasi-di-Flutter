# Reminder Tugas App
Reminder Tugas App adalah aplikasi mobile berbasis Flutter yang digunakan untuk mencatat dan mengelola tugas kuliah. Aplikasi ini membantu pengguna melihat daftar tugas, deadline, detail tugas, serta status penyelesaian tugas.

Aplikasi ini menggunakan data dummy lokal sebagai sumber data, sehingga dapat dijalankan tanpa koneksi API atau backend.

## Fitur Aplikasi
- Menampilkan daftar tugas kuliah
- Melihat detail tugas
- Menambahkan tugas baru
- Mengedit tugas
- Menghapus tugas
- Menandai tugas selesai atau belum selesai
- Memfilter tugas berdasarkan status
- Menggunakan data dummy lokal

## Tampilan Halaman
Aplikasi ini terdiri dari beberapa halaman utama:

- `home_page.dart`  
  Menampilkan daftar tugas dan filter tugas.

- `add_task_page.dart`  
  Halaman untuk menambahkan tugas baru.

- `edit_task_page.dart`  
  Halaman untuk mengubah data tugas.

- `detail_page.dart`  
  Halaman untuk melihat detail lengkap tugas.

## Struktur Project
```txt
lib/
├── data/
│   └── dummy_tasks.dart
├── models/
│   └── task_model.dart
├── pages/
│   ├── add_task_page.dart
│   ├── detail_page.dart
│   ├── edit_task_page.dart
│   └── home_page.dart
├── widgets/
│   ├── filter_chip_widget.dart
│   └── task_card.dart
└── main.dart
Model Data

Data pada aplikasi ini belum tersimpan secara permanen. Jika aplikasi dijalankan ulang, data akan kembali seperti data awal yang ada di file dummy_tasks.dart.