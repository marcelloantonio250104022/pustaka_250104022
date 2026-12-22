import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/buku.dart';
import '../widgets/konten_terpusat.dart';

class DetailBukuPage extends StatelessWidget {
  final Buku buku;

  const DetailBukuPage({super.key, required this.buku});

  @override
  Widget build(BuildContext context) {
    return KontenTerpusat(
      maxWidth: 700,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Icon(Icons.menu_book, size: 100, color: Colors.blue),
                ),
                const SizedBox(height: 24),

                Center(
                  child: Text(
                    buku.judul,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const Divider(height: 30),

                Text('ID Buku: ${buku.id}'),
                const SizedBox(height: 16),

                Text('Penulis: ${buku.penulis}'),
                const SizedBox(height: 16),

                Text('Tahun Terbit: ${buku.tahunTerbit}'),
                const SizedBox(height: 16),

                Text('Kategori: ${buku.kategori}'),
                const SizedBox(height: 16),

                const Text(
                  'Status Buku:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Chip(
                  label: Text(buku.status),
                  backgroundColor: buku.tersedia
                      ? Colors.green.shade100
                      : Colors.orange.shade100,
                  avatar: Icon(
                    buku.tersedia ? Icons.check_circle : Icons.bookmark,
                    color: buku.tersedia ? Colors.green : Colors.orange,
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      context.go('/buku');
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali ke daftar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
