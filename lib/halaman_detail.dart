import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';

class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});

  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    final item = destinasi;
    if (item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Destinasi Tidak Ditemukan')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.search_off, size: 64),
                const SizedBox(height: 12),
                const Text(
                  'Data destinasi tidak ditemukan atau ID tidak valid.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Kembali ke Daftar'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    final panelVisual = SizedBox(
      height: 240,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            item.gambarAset,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: item.warna.withValues(alpha: 0.16),
              alignment: Alignment.center,
              child: Icon(
                item.ikon,
                size: 112,
                color: item.warna,
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: 16,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: skema.surface.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(
                  item.kategori,
                  style: teks.labelMedium?.copyWith(
                    color: skema.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    final panelInfo = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.nama, style: teks.headlineSmall),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 18, color: skema.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  item.kabupatenKota,
                  style: teks.titleSmall?.copyWith(color: skema.onSurfaceVariant),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: skema.secondaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Harga Tiket: ${item.hargaTiket}',
              style: teks.titleSmall?.copyWith(
                color: skema.onSecondaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Deskripsi', style: teks.titleMedium),
          const SizedBox(height: 6),
          Text(item.deskripsi, style: teks.bodyLarge),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(item.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 700) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: SingleChildScrollView(child: panelVisual),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  flex: 6,
                  child: SingleChildScrollView(child: panelInfo),
                ),
              ],
            );
          }

          return ListView(
            children: [
              panelVisual,
              panelInfo,
            ],
          );
        },
      ),
    );
  }
}