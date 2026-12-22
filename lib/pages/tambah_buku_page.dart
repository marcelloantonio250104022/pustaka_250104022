import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/buku.dart';
import '../data/buku_service.dart';
import '../widgets/konten_terpusat.dart';
import '../core/validators.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final _formKey = GlobalKey<FormState>();

  final judulController = TextEditingController();
  final penulisController = TextEditingController();
  final tahunController = TextEditingController();

  String? kategori;
  bool tersedia = true;

  @override
  void dispose() {
    judulController.dispose();
    penulisController.dispose();
    tahunController.dispose();
    super.dispose();
  }

  void resetForm() {
    _formKey.currentState?.reset();

    judulController.clear();
    penulisController.clear();
    tahunController.clear();

    setState(() {
      kategori = null;
      tersedia = true;
    });
  }

  void simpanBuku() {
    if (!_formKey.currentState!.validate()) return;

    final buku = Buku(
      id: BukuService.idBaru,
      judul: judulController.text.trim(),
      penulis: penulisController.text.trim(),
      tahun: int.parse(tahunController.text),
      kategori: kategori!,
      tersedia: tersedia,
    );

    BukuService.tambah(buku);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Buku ${buku.judul} berhasil ditambahkan')),
    );

    context.go('/buku');
  }

  @override
  Widget build(BuildContext context) {
    return KontenTerpusat(
      maxWidth: 480,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Buku',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final hasil = Validators.wajibDiisi(value);

                  if (hasil != null) {
                    return 'Judul wajib diisi';
                  }

                  if (value!.trim().length < 3) {
                    return 'Judul minimal 3 karakter';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: penulisController,
                decoration: const InputDecoration(
                  labelText: 'Nama Penulis',
                  border: OutlineInputBorder(),
                ),
                validator: Validators.wajibDiisi,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: tahunController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tahun Terbit',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final tahun = int.tryParse(value ?? '');

                  if (tahun == null) {
                    return 'Tahun harus berupa angka';
                  }

                  if (tahun < 1900 || tahun > DateTime.now().year) {
                    return 'Tahun harus antara 1900 dan tahun sekarang';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: kategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori Buku',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Novel', child: Text('Novel')),
                  DropdownMenuItem(
                    value: 'Pengembangan Diri',
                    child: Text('Pengembangan Diri'),
                  ),
                  DropdownMenuItem(
                    value: 'Teknologi',
                    child: Text('Teknologi'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    kategori = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Kategori wajib dipilih';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              SwitchListTile(
                title: const Text('Buku tersedia'),
                value: tersedia,
                onChanged: (value) {
                  setState(() {
                    tersedia = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: simpanBuku,
                  child: const Text('Simpan'),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: resetForm,
                  child: const Text('Reset'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
