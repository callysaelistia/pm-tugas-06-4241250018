import 'package:material_ui/material_ui.dart';

class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.kabupatenKota,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
    required this.gambarAset,
  });

  final int id;
  final String nama;
  final String kabupatenKota;
  final String kategori;
  final String deskripsi;
  final String hargaTiket;
  final IconData ikon;
  final Color warna;
  final String gambarAset;
}

const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba & Pulau Samosir',
    kabupatenKota: 'Kab. Samosir / Toba',
    kategori: 'Danau & Alam',
    deskripsi:
        'Danau vulkanik terbesar di Asia Tenggara dengan panorama perbukitan hijau, budaya Batak, dan suasana sejuk.',
    hargaTiket: 'Gratis',
    ikon: Icons.water,
    warna: Color(0xFF0277BD),
    gambarAset: 'assets/danau_toba.jpg',
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    kabupatenKota: 'Kab. Langkat',
    kategori: 'Ekowisata Hutan',
    deskripsi:
        'Kawasan konservasi di tepi Taman Nasional Gunung Leuser yang terkenal sebagai pusat rehabilitasi orangutan Sumatra.',
    hargaTiket: 'Rp20.000',
    ikon: Icons.forest,
    warna: Color(0xFF2E7D32),
    gambarAset: 'assets/bukit_lawang.jpg',
  ),
  Destinasi(
    id: 3,
    nama: 'Berastagi & Gundaling',
    kabupatenKota: 'Kab. Karo',
    kategori: 'Dataran Tinggi',
    deskripsi:
        'Kota wisata dataran tinggi dengan udara sejuk, pasar buah segar, serta latar Gunung Sinabung dan Sibayak.',
    hargaTiket: 'Rp15.000',
    ikon: Icons.landscape,
    warna: Color(0xFF558B2F),
    gambarAset: 'assets/berastagi.jpg',
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    kabupatenKota: 'Kota Medan',
    kategori: 'Sejarah & Budaya',
    deskripsi:
        'Istana bersejarah Kesultanan Deli yang memadukan arsitektur Melayu, Islam, Spanyol, dan India di pusat Kota Medan.',
    hargaTiket: 'Rp15.000',
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
    gambarAset: 'assets/istana_maimun.jpg',
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    kabupatenKota: 'Kab. Karo',
    kategori: 'Alam',
    deskripsi:
        'Air terjun tinggi yang mengalir dari tepi kaldera Danau Toba ke jurang di bawahnya dengan pemandangan menawan.',
    hargaTiket: 'Rp10.000',
    ikon: Icons.waves,
    warna: Color(0xFF00838F),
    gambarAset: 'assets/sipiso-piso.jpg',
  ),
  Destinasi(
    id: 6,
    nama: 'Pantai Pandan',
    kabupatenKota: 'Kab. Tapanuli Tengah',
    kategori: 'Pantai',
    deskripsi:
        'Pantai berpasir putih dengan ombak relatif tenang dan pohon kelapa rindang di kawasan pesisir barat Sumatra.',
    hargaTiket: 'Rp15.000',
    ikon: Icons.beach_access,
    warna: Color(0xFFEF6C00),
    gambarAset: 'assets/pantai_pandan.jpg',
  ),
];

Destinasi? cariDestinasi(int id) {
  for (final item in daftarDestinasi) {
    if (item.id == id) return item;
  }
  return null;
}