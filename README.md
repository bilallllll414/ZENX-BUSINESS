# ZENX BUSINESS — Supabase Edition

## Isi project
- `index.html`: aplikasi ZENX BUSINESS yang memakai Supabase Auth dan menyimpan state akun ke database.
- `supabase/schema.sql`: tabel penyimpanan dan kebijakan Row Level Security (RLS).
- `vercel.json`: konfigurasi hosting statis Vercel.

## Setup Supabase
1. Buka project Supabase: https://supabase.com/dashboard/project/rxehehumqugbzfdhbthi
2. Buka **SQL Editor** → **New query**.
3. Salin seluruh isi `supabase/schema.sql`, lalu tekan **Run**.
4. Buka **Authentication → URL Configuration**. Atur Site URL ke domain Vercel setelah deploy. Tambahkan domain tersebut ke Redirect URLs. Untuk uji lokal, tambahkan `http://localhost:3000/**`.
5. Di **Authentication → Providers → Email**, aktifkan Email. Jika Confirm email aktif, pengguna harus menekan tautan konfirmasi dari email sebelum bisa masuk.

## Deploy ke Vercel
1. Upload folder project ini ke repository GitHub.
2. Di Vercel pilih **Add New → Project**, impor repository tersebut.
3. Framework Preset: **Other**; Build Command dan Output Directory kosong/default (root project).
4. Tekan Deploy. File `index.html` menjadi halaman utama.

## Catatan penting
- URL dan publishable key Supabase ada di `index.html`; publishable key memang boleh berada di frontend. Jangan pernah memasukkan database password atau `service_role` key ke HTML/GitHub.
- Penyimpanan pada versi ini memakai satu dokumen JSON per akun dengan RLS: setiap pengguna hanya dapat membaca/menulis dokumen miliknya. Ini membuat state akun tersimpan lintas perangkat, tetapi belum membangun chat realtime antar-akun atau tabel relasional untuk pesan/grup/saluran bersama.
- Pendaftaran/masuk menggunakan Supabase Auth. Login memakai Gmail; alur OTP simulasi lama tidak digunakan untuk autentikasi. Konfirmasi email bergantung pada pengaturan Supabase.
- Peran admin lama tidak otomatis diberikan kepada akun baru. Jangan mengandalkan role yang tersimpan di browser sebagai kontrol keamanan. Fitur admin lintas pengguna perlu dipindahkan ke Edge Functions/RPC dengan pemeriksaan role server-side sebelum dipakai publik.
