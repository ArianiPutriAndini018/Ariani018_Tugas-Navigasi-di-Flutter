import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../data/dummy_tasks.dart';

class EditTaskPage extends StatefulWidget {
  final TaskModel task;

  const EditTaskPage({super.key, required this.task});

  @override
  State<EditTaskPage> createState() => _EditTaskPageState();
}

class _EditTaskPageState extends State<EditTaskPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController judulController;
  late TextEditingController mataKuliahController;
  late TextEditingController deadlineController;
  late TextEditingController jamController;
  late TextEditingController deskripsiController;

  late bool isDone;

  @override
  void initState() {
    super.initState();

    judulController = TextEditingController(text: widget.task.judul);
    mataKuliahController = TextEditingController(text: widget.task.mataKuliah);
    deadlineController = TextEditingController(text: widget.task.deadline);
    jamController = TextEditingController(text: widget.task.jam);
    deskripsiController = TextEditingController(text: widget.task.deskripsi);

    isDone = widget.task.isDone;
  }

  @override
  void dispose() {
    judulController.dispose();
    mataKuliahController.dispose();
    deadlineController.dispose();
    jamController.dispose();
    deskripsiController.dispose();
    super.dispose();
  }

  Future<void> updateTask() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updatedTask = TaskModel(
      id: widget.task.id,
      judul: judulController.text.trim(),
      mataKuliah: mataKuliahController.text.trim(),
      deadline: deadlineController.text.trim(),
      jam: jamController.text.trim(),
      deskripsi: deskripsiController.text.trim(),
      isDone: isDone,
    );

    final success = await DummyTaskData.updateTask(updatedTask);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tugas berhasil diperbarui')),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Gagal memperbarui tugas')));
    }
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label tidak boleh kosong';
          }
          return null;
        },
        style: const TextStyle(
          color: Color(0xFF633A2C),
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Color(0xFF800000)),
          labelStyle: const TextStyle(color: Color(0xFFB8860B)),
          filled: true,
          fillColor: const Color(0xFFF8F4E9),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Color(0xFFE0D6B8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Color(0xFF800000), width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0D6B8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF800000),
        title: const Text(
          'Edit Tugas',
          style: TextStyle(
            color: Color(0xFFF8F4E9),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFFF8F4E9)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF800000), Color(0xFF633A2C)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.edit_note_rounded,
                      color: Color(0xFFF8F4E9),
                      size: 64,
                    ),
                    SizedBox(height: 14),
                    Text(
                      'Ubah Data Tugas',
                      style: TextStyle(
                        color: Color(0xFFF8F4E9),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Perbarui informasi tugas kamu di sini',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFFE0D6B8), fontSize: 14),
                    ),
                  ],
                ),
              ),

              buildTextField(
                controller: judulController,
                label: 'Judul Tugas',
                icon: Icons.assignment_rounded,
              ),

              buildTextField(
                controller: mataKuliahController,
                label: 'Mata Kuliah',
                icon: Icons.book_rounded,
              ),

              buildTextField(
                controller: deadlineController,
                label: 'Deadline',
                icon: Icons.calendar_month_rounded,
              ),

              buildTextField(
                controller: jamController,
                label: 'Jam',
                icon: Icons.access_time_rounded,
              ),

              buildTextField(
                controller: deskripsiController,
                label: 'Deskripsi',
                icon: Icons.description_rounded,
                maxLines: 4,
              ),

              Container(
                margin: const EdgeInsets.only(bottom: 22),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F4E9),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: SwitchListTile(
                  activeColor: const Color(0xFF800000),
                  title: const Text(
                    'Status Tugas',
                    style: TextStyle(
                      color: Color(0xFF633A2C),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    isDone ? 'Selesai' : 'Belum selesai',
                    style: const TextStyle(color: Color(0xFFB8860B)),
                  ),
                  value: isDone,
                  onChanged: (value) {
                    setState(() {
                      isDone = value;
                    });
                  },
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton.icon(
                  onPressed: updateTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF800000),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  icon: const Icon(
                    Icons.save_rounded,
                    color: Color(0xFFF8F4E9),
                  ),
                  label: const Text(
                    'Simpan Perubahan',
                    style: TextStyle(
                      color: Color(0xFFF8F4E9),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}