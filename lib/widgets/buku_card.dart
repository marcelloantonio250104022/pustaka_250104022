import 'package:flutter/material.dart';

import '../models/buku.dart';
import 'tombol_favorit.dart';

class BukuCard extends StatelessWidget {
  final Buku buku;
  final VoidCallback? onTap;

  const BukuCard({super.key, required this.buku, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.menu_book, color: Colors.blue, size: 32),
        title: Text(
          buku.judul,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${buku.penulis} • ${buku.tahunTerbit}\n${buku.kategori}',
        ),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TombolFavorit(),
            Icon(
              buku.tersedia ? Icons.check_circle : Icons.cancel,
              color: buku.tersedia ? Colors.green : Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}
