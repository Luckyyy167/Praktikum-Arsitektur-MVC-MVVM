
import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/tugas.dart';
import '../model/filter_tugas.dart';

class TugasViewModel extends ChangeNotifier {
  TugasViewModel(this._repo);

  final RepositoriTugas _repo;

  String? _galat;

  FilterTugas _filterAktif = FilterTugas.semua;

  // Mengambil seluruh daftar tugas
  List<Tugas> get daftar => _repo.daftar;

  // Mengambil pesan kesalahan
  String? get galat => _galat;

  // Mengambil filter yang sedang aktif
  FilterTugas get filterAktif => _filterAktif;

  // Menghitung jumlah tugas yang selesai
  int get jumlahSelesai =>
      daftar.where((tugas) => tugas.selesai).length;

  // Mengambil daftar tugas sesuai filter
  List<Tugas> get daftarTerfilter {
    switch (_filterAktif) {
      case FilterTugas.semua:
        return daftar;

      case FilterTugas.belumSelesai:
        return daftar
            .where((tugas) => !tugas.selesai)
            .toList();

      case FilterTugas.selesai:
        return daftar
            .where((tugas) => tugas.selesai)
            .toList();
    }
  }

  // Mengubah filter tugas
  void ubahFilter(FilterTugas filter) {
    if (_filterAktif == filter) return;

    _filterAktif = filter;
    notifyListeners();
  }

  // Menambahkan tugas baru
  bool tambah(String input) {
    _galat = validasiJudul(input);

    if (_galat != null) {
      notifyListeners();
      return false;
    }

    _repo.tambah(input.trim());

    _galat = null;
    notifyListeners();

    return true;
  }

  // Mengubah status tugas
  void ubahStatus(int id) {
    _repo.ubahStatus(id);
    notifyListeners();
  }
}
