
import 'package:flutter/material.dart';
import 'package:prak_arsitektur_tugas/mvvm/tugas_model_view.dart';

import '../data/repositori_tugas.dart';
import '../ui/panel_tugas.dart';

class LayarMvvm extends StatefulWidget {
  const LayarMvvm({super.key});

  @override
  State<LayarMvvm> createState() => _LayarMvvmState();
}

class _LayarMvvmState extends State<LayarMvvm> {
  late final TugasViewModel _viewModel;

  @override
  void initState() {
    super.initState();

    _viewModel = TugasViewModel(
      RepositoriTugas(),
    );
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        return PanelTugas(
          _viewModel.filterAktif,
          _viewModel.ubahFilter,
          judul: 'Daftar Tugas · MVVM',
          daftar: _viewModel.daftarTerfilter,
          jumlahSelesai: _viewModel.jumlahSelesai,
          galat: _viewModel.galat,
          onTambah: _viewModel.tambah,
          onUbahStatus: _viewModel.ubahStatus,
        );
      },
    );
  }
}
