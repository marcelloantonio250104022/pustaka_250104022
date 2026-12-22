import 'package:flutter/material.dart';

class KartuStatistik extends StatelessWidget {
  final String judul;
  final String jumlah;
  final IconData ikon;
  final Color warna;

  const KartuStatistik({
    super.key,
    required this.judul,
    required this.jumlah,
    required this.ikon,
    this.warna = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 32, color: warna),
            const SizedBox(height: 8),
            Text(
              jumlah,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(judul),
          ],
        ),
      ),
    );
  }
}
