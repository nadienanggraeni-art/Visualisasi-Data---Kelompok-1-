# Analisis Kesenjangan Pendidikan Antarprovinsi di Indonesia Tahun 2025

Repositori ini berisi kode sumber (R), dataset, laporan akhir, dan infografis untuk proyek akhir mata kuliah **Visualisasi Data dan Informasi**, Program Studi Statistika, Fakultas Matematika dan Ilmu Pengetahuan Alam, Universitas Jenderal Soedirman (2026).

---

#Deskripsi Singkat Proyek

Proyek ini bertujuan untuk mengeksplorasi, memetakan, dan menganalisis kesenjangan pembangunan pendidikan di **38 provinsi di Indonesia pada tahun 2025** berdasarkan data Badan Pusat Statistik (BPS). Analisis difokuskan pada tiga indikator utama:
1. **Harapan Lama Sekolah (HLS):** Perkiraan lamanya pendidikan formal (dalam tahun) yang diharapkan dapat ditempuh oleh anak usia 7 tahun ke atas di masa mendatang.
2. **Rata-rata Lama Sekolah (RLS):** Rata-rata jumlah tahun pendidikan formal yang telah ditempuh oleh penduduk berusia 25 tahun ke atas.
3. **Angka Partisipasi Sekolah (APS) Usia 16–18 Tahun:** Proporsi penduduk kelompok usia sekolah menengah atas (SMA/SMK/MA) yang masih bersekolah (dalam persen).

Melalui pemrograman R (`ggplot2`, `sf`, `geodata`) dan analisis statistik (statistika deskriptif serta uji korelasi Spearman), proyek ini menghasilkan tiga visualisasi utama—**Peta Choropleth** persebaran APS, **Scatterplot** hubungan HLS dan RLS, serta **Horizontal Bar Chart** perbandingan 5 provinsi dengan RLS tertinggi dan terendah—yang dirangkum ke dalam poster infografis berbasis bukti (*evidence-based*).

---

#Tujuan SDGs yang Dipilih

Penelitian ini merujuk pada **Tujuan 4 Sustainable Development Goals (SDGs 4): Pendidikan Berkualitas (*Quality Education*)**, yaitu menjamin kualitas pendidikan yang inklusif dan merata serta mempromosikan kesempatan belajar sepanjang hayat bagi semua pada tahun 2030. Keterkaitan indikator proyek dengan target spesifik SDGs 4 meliputi:

* **Target 4.1 (Penyelesaian Pendidikan Dasar dan Menengah yang Setara dan Berkualitas):** Diukur menggunakan **APS usia 16–18 tahun** dan **HLS** untuk memotret tingkat partisipasi serta peluang keberlanjutan jenjang pendidikan menengah di setiap provinsi.
* **Target 4.5 (Menghilangkan Disparitas Akses Pendidikan Antarwilayah):** Dikaji dengan membandingkan capaian HLS, RLS, dan APS di 38 provinsi guna mengidentifikasi daerah tertinggal yang memerlukan prioritas pemerataan akses pendidikan.
* **Target 4.6 (Meningkatkan Capaian Pendidikan dan Literasi Penduduk Dewasa):** Direpresentasikan oleh **RLS** untuk melihat akumulasi capaian pendidikan formal penduduk dewasa sekaligus menganalisis korelasinya dengan harapan pendidikan generasi muda.

---

#Anggota Kelompok (Kelompok A / Kelompok 1)
Dosen Pengampu: Lutfiah Maharani Siniwi, S.Stat., M.Stat.

| No. | Nama Anggota | NIM | Peran & Kontribusi |

| 1 | Muhammad Nizar Aflah | `K1D025007` | Menyusun kesimpulan & saran, membuat slide presentasi dan infografis, serta mengunggah file infografis. |

| 2 | Rosa Alifah | `K1D025028` | Menyusun tinjauan pustaka, menyusun kode R, serta mengunggah file laporan akhir. |

| 3 | Akhdan Zaky Aqilla | `K1D025034` | Menyusun bab pendahuluan, menyusun kode R, serta mengunggah file `README.md`. |

| 4 | Naila Putri Ardianti | `K1D025089` | Menyusun metodologi, hasil & pembahasan, serta mengunggah dataset. |

| 5 | Nadien Dwi Anggraeni | `K1D025098` | Menyusun dan mengunggah file kode R. |

*(Catatan: Sesuaikan penamaan file di bawah ini dengan nama file aktual di repositori GitHub).*

---

#Struktur Repositori

Visualisasi-Data---Kelompok-1-/
├── data/
│   └── Dataset_Pendidikan_Provinsi_2025.xlsx   # Dataset indikator HLS, RLS, dan APS 38 provinsi (BPS 2025)
├── script/
│   └── analisis_visualisasi_pendidikan.R       # Kode R pembersihan data, uji statistik, dan visualisasi
├── output/
│   ├── Laporan_Akhir_Project_Visdat.pdf        # Dokumen laporan lengkap proyek
│   └── Infografis_Kesenjangan_Pendidikan.png   # Poster infografis hasil visualisasi
└── README.md                                   # Dokumentasi utama repositori
