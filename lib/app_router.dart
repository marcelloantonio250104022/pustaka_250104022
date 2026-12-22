import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'data/buku_service.dart';
import 'pages/beranda_page.dart';
import 'pages/daftar_buku_page.dart';
import 'pages/tambah_buku_page.dart';
import 'pages/detail_buku_page.dart';
import 'widgets/main_layout.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(path: '/', builder: (context, state) => const BerandaPage()),
        GoRoute(
          path: '/buku',
          builder: (context, state) => const DaftarBukuPage(),
        ),
        GoRoute(
          path: '/buku/:id',
          builder: (context, state) {
            final id = int.tryParse(state.pathParameters['id'] ?? '');
            final buku = id == null ? null : BukuService.cariById(id);

            if (buku == null) {
              return const Scaffold(
                body: Center(child: Text('Buku tidak ditemukan')),
              );
            }

            return DetailBukuPage(buku: buku);
          },
        ),
        GoRoute(
          path: '/tambah',
          builder: (context, state) => const TambahBukuPage(),
        ),
      ],
    ),

    // Halaman untuk alamat yang tidak dikenal
    GoRoute(
      path: '/:unknown(.*)',
      builder: (context, state) {
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Halaman tidak ditemukan (404)',
                  style: TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Kembali ke Beranda'),
                ),
              ],
            ),
          ),
        );
      },
    ),
  ],
);
