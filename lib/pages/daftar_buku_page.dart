import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/buku.dart';
import '../data/buku_service.dart';
import '../widgets/buku_card.dart';
import '../widgets/konten_terpusat.dart';

class DaftarBukuPage extends StatefulWidget {
  const DaftarBukuPage({super.key});

  @override
  State<DaftarBukuPage> createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  late Future<List<Buku>> daftarBuku;

  @override
  void initState() {
    super.initState();
    daftarBuku = BukuService.muatBuku();
  }

  @override
  Widget build(BuildContext context) {
    return KontenTerpusat(
      maxWidth: 1100,
      child: FutureBuilder<List<Buku>>(
        future: daftarBuku,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Terjadi kesalahan saat mengambil data'),
            );
          }

          final buku = snapshot.data ?? [];

          if (buku.isEmpty) {
            return const Center(child: Text('Belum ada buku'));
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Menampilkan ${buku.length} buku',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth < 600) {
                        return ListView.builder(
                          itemCount: buku.length,
                          itemBuilder: (context, index) {
                            final item = buku[index];

                            return BukuCard(
                              buku: item,
                              onTap: () {
                                context.push('/buku/${item.id}');
                              },
                            );
                          },
                        );
                      }

                      return GridView.builder(
                        itemCount: buku.length,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 400,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              mainAxisExtent: 110,
                            ),
                        itemBuilder: (context, index) {
                          final item = buku[index];

                          return BukuCard(
                            buku: item,
                            onTap: () {
                              context.push('/buku/${item.id}');
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
