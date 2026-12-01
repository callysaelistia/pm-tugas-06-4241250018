import 'package:material_ui/material_ui.dart';

class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Panduan')),
      body: ListView(
        children: [
          SizedBox(
            height: 180,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(color: skema.primaryContainer),
                ),
                Positioned(
                  right: -20,
                  bottom: -24,
                  child: Icon(
                    Icons.map_outlined,
                    size: 160,
                    color: skema.primary.withValues(alpha: 0.2),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 20,
                  child: Text(
                    'Jelajah Sumatera Utara',
                    style: teks.headlineSmall?.copyWith(
                      color: skema.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.explore),
            title: Text('Destinasi Pilihan'),
            subtitle: Text('Rekomendasi wisata alam, budaya, dan pesisir Sumut'),
          ),
          const ListTile(
            leading: Icon(Icons.devices),
            title: Text('Tata Letak Responsif'),
            subtitle: Text('Menyesuaikan tampilan dari layar 360 dp hingga 1280 dp'),
          ),
          const ListTile(
            leading: Icon(Icons.school_outlined),
            title: Text('Tugas Rutin 6 — Pemrograman Mobile'),
            subtitle: Text('Ilmu Komputer FMIPA UNIMED'),
          ),
        ],
      ),
    );
  }
}