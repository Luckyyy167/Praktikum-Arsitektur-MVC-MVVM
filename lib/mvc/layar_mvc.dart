
import 'package:flutter/material.dart';

import '../data/repositori_tugas.dart';
import '../ui/panel_tugas.dart';
import 'pengendali_tugas.dart';

class LayarMvc extends StatefulWidget {
  const LayarMvc({super.key});

  @override
  State<LayarMvc> createState() => _LayarMvcState();
}

class _LayarMvcState extends State<LayarMvc> {
  late final PengendaliTugas _pengendali;

  @override
  void initState() {
    super.initState();

    _pengendali = PengendaliTugas(
      RepositoriTugas(),
    );
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _pengendali,
      builder: (context, child) {
        return PanelTugas(
          _pengendali.filterAktif,
          _pengendali.ubahFilter,
          judul: 'Daftar Tugas · MVC',
          daftar: _pengendali.daftarTerfilter,
          jumlahSelesai: _pengendali.jumlahSelesai,
          galat: _pengendali.galat,
          onTambah: _pengendali.tambah,
          onUbahStatus: _pengendali.ubahStatus,
        );
      },
    );
  }
}
