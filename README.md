# Amsterdam Store

Petunjuk untuk menjalankan toko, memakai panel admin, membuat akun karyawan, dan menyiapkan folder untuk demo ada di [`tatacara/`](./tatacara/).

## Menjalankan proyek di Windows

1. Pasang **XAMPP** dan **Node.js 22** pada komputer yang akan menjalankan proyek.
2. Ekstrak folder `amsterdam` ke `C:\xampp\htdocs\amsterdam`.
3. Klik dua kali `JALANKAN_AMSTERDAM.bat`. Pertama kali dijalankan, skrip akan menyalakan MySQL dan Apache, menyiapkan database dari `amsterdam.sql`, menerapkan migrasi yang diperlukan, memasang paket Node.js, lalu membuka toko di `http://localhost:8443`.
4. Setelah setup pertama, klik file `.bat` yang sama untuk menjalankan aplikasi lagi. Jangan tutup jendela server Vite selama aplikasi digunakan.

Akun admin lokal awal: `admin@amsterdam.com` / `adminamsterdam`. Ganti password setelah login pertama. Database disimpan di MySQL XAMPP lokal; membuat salinan folder di komputer lain tidak menyalin perubahan data dari komputer pertama.

Skrip tidak menghapus atau mengimpor ulang database `amsterdam` yang sudah berisi data. Ia menambahkan migrasi absensi, pengembalian, dan reset password yang belum ada. Untuk database kosong, gunakan `amsterdam.sql` yang disertakan. Database lama dengan skema berbeda harus dicadangkan dan dimigrasikan sesuai petunjuk di [`api/README.md`](./api/README.md).

## Yang perlu diketahui

Folder proyek tetap memerlukan XAMPP (PHP, Apache, MySQL) dan Node.js 22. Paket frontend diunduh otomatis ketika pertama kali dijalankan, sehingga setup pertama memerlukan internet. Pembayaran yang memerlukan konfirmasi transfer dikelola lewat panel admin; pengiriman dan metode pembayaran eksternal tidak terhubung ke penyedia pihak ketiga secara otomatis.

Email/SMS untuk OTP reset password dan login Google memerlukan kredensial penyedia masing-masing. Fitur yang memerlukan kredensial eksternal tidak dapat mengirim pesan atau memverifikasi login Google sebelum pengaturan tersebut dipasang.
