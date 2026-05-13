import '../models/task_model.dart';

class DummyTaskData {
  static final List<TaskModel> _tasks = [
    TaskModel(
      id: '1',
      judul: 'Membuat Laporan Praktikum Dokumen Analisis Kebutuhan',
      mataKuliah: 'Arsitektur Enterprise',
      deadline: '2026-05-17',
      jam: '12:00',
      deskripsi: 'jangan sampai telat',
      isDone: true,
    ),
    TaskModel(
      id: '2',
      judul: 'Membuat Laporan Praktikum ke-3 Jaringan Komputer',
      mataKuliah: 'Jaringan Komputer',
      deadline: '2026-05-09',
      jam: '23:59',
      deskripsi: 'Jangan sampai telat!',
      isDone: true,
    ),
    TaskModel(
      id: '3',
      judul:
          'Membuat Laporan Praktikum Ke-4 Navigasi, Input Pengguna & API Consumption',
      mataKuliah: 'Teknologi Mobile',
      deadline: '2026-05-10',
      jam: '12:00',
      deskripsi: 'Pastikan semua fitur berjalan dengan baik',
      isDone: false,
    ),
    TaskModel(
      id: '4',
      judul: 'Pembuatan Use Case',
      mataKuliah: 'DPSI',
      deadline: '2026-05-14',
      jam: '12:57',
      deskripsi:
          'Lengkapi diagram dan penjelasan use case. Sesuaikan dengan format yang ada',
      isDone: true,
    ),
    TaskModel(
      id: '5',
      judul: 'Pembuatan Worksheet 3 Wawancara dan Survei',
      mataKuliah: 'RDPP',
      deadline: '2026-05-15',
      jam: '19:30',
      deskripsi: 'Periksa kembali hasil survei sebelum dikumpulkan',
      isDone: false,
    ),
    TaskModel(
      id: '6',
      judul: 'Membuat Kalimat Efektif',
      mataKuliah: 'Bahasa Indonesia',
      deadline: '2026-05-15',
      jam: '00:00',
      deskripsi: 'Setiap perbaikan 1 soal boleh 2 kalimat',
      isDone: false,
    ),
    TaskModel(
      id: '7',
      judul: 'Navigasi di Flutter',
      mataKuliah: 'Teknologi Mobile',
      deadline: '2026-05-13',
      jam: '23:59',
      deskripsi:
          'Kelas: B\n'
          'Jadwal: Senin 14:15–16:05\n'
          'Ruang: 4.1.5.61\n'
          'Dosen: Dr. Arif Rahman, S.Kom., M.T.\n'
          'Jadwal tambahan: Selasa 08:45–10:25\n'
          'Ruang: 4.1.5.61',
      isDone: false,
    ),
    TaskModel(
      id: '8',
      judul: 'Tugas Membuat Paragraf',
      mataKuliah: 'Bahasa Indonesia',
      deadline: '2026-05-15',
      jam: '23:59',
      deskripsi:
          'Kelas: B\n'
          'Mengerjakan tugas membuat paragraf Bahasa Indonesia.',
      isDone: false,
    ),
    TaskModel(
      id: '9',
      judul: 'Membuat Matriks CUR dan Relasi Antar Data',
      mataKuliah: 'Arsitektur Enterprise (Praktikum)',
      deadline: '2026-05-17',
      jam: '23:59',
      deskripsi:
          'Kelas: D\n'
          'Praktikum Arsitektur Enterprise.\n'
          'Membuat Matriks CUR dan relasi antar data.',
      isDone: false,
    ),
    TaskModel(
      id: '10',
      judul: 'Pertemuan 5: Routing Static dengan Dua Router',
      mataKuliah: 'Jaringan Komputer (Praktikum)',
      deadline: '2026-05-15',
      jam: '23:59',
      deskripsi:
          'Kelas: B\n'
          'Praktikum Jaringan Komputer.\n'
          'Pertemuan 5: Routing Static dengan Dua Router.',
      isDone: false,
    ),
    TaskModel(
      id: '11',
      judul: 'Survei dan Wawancara Ulang',
      mataKuliah: 'RDPP (Praktikum)',
      deadline: '2026-05-20',
      jam: '23:59',
      deskripsi:
          'Kelas: C\n'
          'Melakukan survei dan wawancara ulang untuk kebutuhan praktikum RDPP.',
      isDone: false,
    ),
    TaskModel(
      id: '12',
      judul: 'Command Injection Praktikum ke-5',
      mataKuliah: 'Keamanan Informasi (Praktikum)',
      deadline: '2026-05-16',
      jam: '00:00',
      deskripsi:
          'Kelas: B\n'
          'Lab: PSI\n'
          'Mengerjakan tugas Command Injection praktikum ke-5.',
      isDone: false,
    ),
  ];

  static Future<List<TaskModel>> getTasks() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_tasks);
  }

  static Future<bool> addTask(TaskModel task) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      judul: task.judul,
      mataKuliah: task.mataKuliah,
      deadline: task.deadline,
      jam: task.jam,
      deskripsi: task.deskripsi,
      isDone: task.isDone,
    );

    _tasks.add(newTask);
    return true;
  }

  static Future<bool> updateTask(TaskModel task) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final index = _tasks.indexWhere((item) => item.id == task.id);

    if (index == -1) {
      return false;
    }

    _tasks[index] = task;
    return true;
  }

  static Future<bool> deleteTask(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));

    _tasks.removeWhere((task) => task.id == id);
    return true;
  }
}