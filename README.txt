# NurseCare — Aplikasi Asuhan Keperawatan

## Isi paket
- `index.html`: aplikasi web responsif, form 6 tahap, dashboard, daftar data, edit/hapus, cetak laporan lengkap.
- `supabase_setup.sql`: tabel dan kebijakan database untuk demo bersama.

## Jalankan lokal
Buka `index.html` di browser. Tanpa database, data hanya tersimpan di browser/perangkat yang digunakan.

## Agar online dan dapat dilihat bersama
1. Buat project di https://supabase.com.
2. Buka SQL Editor, tempel dan jalankan seluruh isi `supabase_setup.sql`.
3. Buka Project Settings → API, salin Project URL dan anon/public key.
4. Buka aplikasi → Pengaturan Database, tempel URL dan key → Simpan & Hubungkan.
5. Deploy `index.html` ke GitHub Pages atau Netlify. Pastikan menggunakan HTTPS.
6. Bagikan URL website hasil deploy. Semua pengunjung aplikasi yang memakai konfigurasi database sama akan melihat data bersama.

## Keamanan penting
Paket ini adalah DEMO pendidikan dengan akses publik baca/tulis/hapus. Jangan memasukkan nama lengkap, nomor rekam medis, alamat, foto, atau data kesehatan pasien nyata. Untuk penggunaan klinis, kebijakan akses harus diganti dengan autentikasi, otorisasi per peran, audit log, dan perlindungan data yang sesuai. Jangan publikasikan anon key dengan kebijakan data sensitif.
