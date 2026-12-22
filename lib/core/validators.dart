class Validators {
  static String? wajibDiisi(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Bagian ini wajib diisi';
    }

    return null;
  }

  static String? angka(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Bagian ini wajib diisi';
    }

    if (int.tryParse(value) == null) {
      return 'Masukkan angka yang valid';
    }

    return null;
  }

  static String? tahunTerbit(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Tahun terbit wajib diisi';
    }

    final tahun = int.tryParse(value);

    if (tahun == null) {
      return 'Tahun harus berupa angka';
    }

    if (tahun < 0 || tahun > 9999) {
      return 'Tahun tidak valid';
    }

    return null;
  }
}
