import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/buku_service.dart';
import '../widgets/kartu_statistik.dart';
import '../widgets/buku_card.dart';
import '../widgets/konten_terpusat.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final buku = BukuService.semua;

    return SingleChildScrollView(
      child: KontenTerpusat(
        maxWidth: 1100,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      left: 20,
                      bottom: 25,
                      child: Text(
                        'Selamat datang di PustakaKu',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Positioned(
                      right: 25,
                      top: 45,
                      child: Icon(
                        Icons.menu_book,
                        color: Colors.white,
                        size: 100,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Statistik Perpustakaan',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: KartuStatistik(
                      judul: 'Total Buku',
                      jumlah: buku.length.toString(),
                      ikon: Icons.menu_book,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: KartuStatistik(
                      judul: 'Tersedia',
                      jumlah: BukuService.jumlahTersedia.toString(),
                      ikon: Icons.check_circle,
                      warna: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: KartuStatistik(
                      judul: 'Dipinjam',
                      jumlah: BukuService.jumlahDipinjam.toString(),
                      ikon: Icons.bookmark,
                      warna: Colors.orange,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Koleksi Terbaru',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      context.go('/buku');
                    },
                    child: const Text('Lihat semua buku'),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              ...buku
                  .take(3)
                  .map(
                    (item) => BukuCard(
                      buku: item,
                      onTap: () {
                        context.push('/buku/${item.id}');
                      },
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
