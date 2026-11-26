
import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/tugas.dart';
import '../model/filter_tugas.dart';

class PengendaliTugas extends ChangeNotifier {
  PengendaliTugas(this._repo);

  final RepositoriTugas _repo;

  String? _galat;

  FilterTugas _filterAktif = FilterTugas.semua;

  List<Tugas> get daftar => _repo.daftar;

  String? get galat => _galat;

  FilterTugas get filterAktif => _filterAktif;

  int get jumlahSelesai =>
      daftar.where((tugas) => tugas.selesai).length;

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

  void ubahFilter(FilterTugas filter) {
    if (_filterAktif == filter) return;

    _filterAktif = filter;
    notifyListeners();
  }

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

  void ubahStatus(int id) {
    _repo.ubahStatus(id);
    notifyListeners();
  }
}
