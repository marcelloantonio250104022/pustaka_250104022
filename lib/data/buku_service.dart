import 'dart:async';

import '../models/buku.dart';

class BukuService {
  static final List<Buku> _daftarBuku = [
    Buku(
      id: 1,
      judul: 'Laskar Pelangi',
      penulis: 'Andrea Hirata',
      tahun: 2005,
      kategori: 'Novel',
      tersedia: true,
    ),
    Buku(
      id: 2,
      judul: 'Bumi Manusia',
      penulis: 'Pramoedya Ananta Toer',
      tahun: 1980,
      kategori: 'Novel',
      tersedia: false,
    ),
    Buku(
      id: 3,
      judul: 'Laut Bercerita',
      penulis: 'Leila S. Chudori',
      tahun: 2017,
      kategori: 'Novel',
      tersedia: true,
    ),
    Buku(
      id: 4,
      judul: 'Filosofi Teras',
      penulis: 'Henry Manampiring',
      tahun: 2018,
      kategori: 'Pengembangan Diri',
      tersedia: true,
    ),
    Buku(
      id: 5,
      judul: 'Atomic Habits',
      penulis: 'James Clear',
      tahun: 2018,
      kategori: 'Pengembangan Diri',
      tersedia: false,
    ),
    Buku(
      id: 6,
      judul: 'Clean Code',
      penulis: 'Robert C. Martin',
      tahun: 2008,
      kategori: 'Teknologi',
      tersedia: true,
    ),
    Buku(
      id: 7,
      judul: 'The Pragmatic Programmer',
      penulis: 'Andrew Hunt & David Thomas',
      tahun: 1999,
      kategori: 'Teknologi',
      tersedia: true,
    ),
    Buku(
      id: 8,
      judul: 'Negeri 5 Menara',
      penulis: 'Ahmad Fuadi',
      tahun: 2009,
      kategori: 'Novel',
      tersedia: false,
    ),
  ];

  static Future<List<Buku>> muatBuku() async {
    await Future.delayed(const Duration(seconds: 1));
    return List.unmodifiable(_daftarBuku);
  }

  static List<Buku> get semua {
    return List.unmodifiable(_daftarBuku);
  }

  static int get jumlahTersedia {
    return _daftarBuku.where((buku) => buku.tersedia).length;
  }

  static int get jumlahDipinjam {
    return _daftarBuku.where((buku) => !buku.tersedia).length;
  }

  static Buku? cariById(int id) {
    for (final buku in _daftarBuku) {
      if (buku.id == id) return buku;
    }
    return null;
  }

  static void tambah(Buku buku) {
    _daftarBuku.add(buku);
  }

  static int get idBaru {
    if (_daftarBuku.isEmpty) return 1;

    return _daftarBuku.map((buku) => buku.id).reduce((a, b) => a > b ? a : b) +
        1;
  }

  // Menjaga kompatibilitas dengan halaman lama.
  Future<List<Buku>> ambilSemuaBuku() {
    return muatBuku();
  }

  Future<void> tambahBuku(Buku buku) async {
    tambah(buku);
  }
}
