# Aplikasi Wisata Sumatera Utara (Tugas Rutin 6)

## Identitas
- Nama: Callysa Elistia
- NIM: 4241250018
- Kelas / Semester: PSIK 24C / Semester 5
- Program Studi: Ilmu Komputer, FMIPA Universitas Negeri Medan
- Mata Kuliah: Pemrograman Mobile

## Tangkapan Layar
1. Halaman Daftar — Ponsel (`< 600 dp`)
   ![Daftar Ponsel](screenshots/daftar_ponsel.png)
2. Halaman Detail — Ponsel (`< 700 dp`)
   ![Detail Ponsel](screenshots/detail_ponsel.png)
3. Halaman Daftar — Tablet / Layar Lebar (`>= 600 dp` / `>= 840 dp`)
   ![Daftar Tablet](screenshots/daftar_tablet.png)
4. Halaman Detail — Layar Lebar (`>= 700 dp`)
   ![Detail Tablet](screenshots/detail_tablet.png)

## Keputusan Desain Responsif
Pada aplikasi Wisata Sumatera Utara, keputusan tata letak responsif dibagi menjadi dua tingkat: tingkat kerangka navigasi aplikasi dan tingkat tata letak lokal konten. Pada `KerangkaNavigasi`, saya menggunakan `MediaQuery.of(context).size.width` dengan batas `840 dp` sesuai kelas ukuran layar Material Design 3 untuk berpindah dari `NavigationBar` di bagian bawah pada layar sempit menjadi `NavigationRail` di sisi kiri pada layar lebar karena navigasi utama berlaku untuk seluruh jendela. Sementara itu, pada `HalamanDaftar` dan `HalamanDetail`, saya memilih `LayoutBuilder` agar tata letak menyesuaikan lebar ruang (`constraints.maxWidth`) yang diberikan parent widget secara langsung. Di `HalamanDaftar`, jumlah kolom grid diatur menjadi 2 kolom untuk lebar `< 600 dp`, 3 kolom untuk `< 900 dp`, dan 4 kolom untuk `>= 900 dp`. Di `HalamanDetail`, susunan berubah dari tumpukan vertikal (`ListView`) menjadi susunan berdampingan (`Row`) mulai lebar `700 dp`, dengan label kategori di atas visual menggunakan `Stack`. Seluruh teks panjang dilindungi `Expanded` dan `TextOverflow.ellipsis` agar bebas overflow dari `360 dp` hingga `1280 dp`.

## Pernyataan Penggunaan AI
Sebagian kode awal, struktur berkas, dan draf dokumentasi disusun dengan bantuan asisten AI, lalu diperiksa, disesuaikan, dan diuji langsung di lingkungan pengembangan lokal.