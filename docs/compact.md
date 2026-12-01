# Context Handoff: Mobile App Portofolio — Gym & Studio Class Membership (QR Check-In Focus)

## 1. Tujuan & Positioning
- **Target:** Membuat portofolio mobile app yang **UI/UX-first** (tampilan & interaksi matang dulu, kompleksitas backend belakangan), non-generic (bukan AI slop), dan punya potensi *buyer* nyata.
- **Target Buyer:** Pemilik gym butik, studio kelas (Pilates, yoga, bela diri), atau *personal trainer*.
- **Core Value Prop:** **"Anti-Screenshot Membership Pass"** — mencegah penyalahgunaan kartu member via *screenshot* dengan QR Check-in dinamis berdurasi **3 menit**.

## 2. Scope MVP (4 Layar Utama)
1. **Home (Status & Akses Cepat):** Kartu status paket aktif (mis. sisa sesi / tanggal kedaluwarsa), jadwal kelas terdekat hari ini, dan 1 tombol utama di area jempol untuk langsung membuka QR Check-in.
2. **Layar QR Check-In (Hero Screen):**
   - QR dinamis dengan rotasi tiap **180 detik (3 menit)**.
   - Hitung mundur (`03:00` → `00:00`) berupa *progress bar* atau cincin animasi.
   - Indikator **"Live"** bergerak (jam detik berjalan / efek kilau tipis) sebagai bukti visual bukan *screenshot*.
   - **Expired State:** Saat `00:00`, QR menjadi buram + tombol *"Buat Kode Baru"* (atau opsi *auto-refresh*).
   - Menampilkan label kelas & jam di bawah QR jika member sudah *booking* kelas.
3. **Jadwal & Booking Kelas:** Daftar kelas harian lengkap dengan sisa kuota kursi (*"Pilates Reformer — 2 slot tersisa"*), simulasi *booking* secara lokal.
4. **Riwayat Kunjungan & Konsistensi:** Kalender bulanan dengan penanda tanggal check-in, total kunjungan bulan ini, dan *streak* mingguan.

## 3. Detail UX Wajib (Pembeda Kualitas)
- **QR Quiet Zone:** Kontainer QR selalu putih bersih dengan *padding* cukup (meski app memakai *dark mode*) agar mudah dipindai di ruangan redup.
- **Auto-Brightness:** Naikkan kecerahan layar ke maksimal saat layar QR dibuka, kembalikan ke semula saat ditutup.
- **Mode Demo ("Simulasikan Scan"):** Tombol kecil / gestur tahan lama di layar QR untuk memicu simulasi scan berhasil (animasi sukses, getaran *haptic*, kuota sesi berkurang, otomatis tercatat di Riwayat) agar calon *buyer* bisa mengetes alur penuh dari 1 perangkat.
- **Data Realistis & Edge Cases:** Tanpa Lorem Ipsum; sertakan *empty state*, *loading/skeleton*, dan *expired/error state*.

## 4. Arsitektur Teknis
- **Versi Portofolio (Saat ini — Local / Offline-First):**
  - Generate QR sungguhan pakai algoritma **TOTP (interval 180 detik)** dengan *secret key* lokal. Payload: `memberId + token + classId`.
  - Seluruh data member, jadwal, *booking*, dan riwayat disimpan lokal (JSON / SQLite / local storage).
  - Nilai jual tambahan: jalan **100% offline** (aman untuk gym di *basement* / minim sinyal).
- **Roadmap Produksi (Untuk Pitch Buyer):** Verifikasi token di perangkat resepsionis, *device binding* (1 akun = 1 HP), integrasi backend & pembayaran paket.

## 5. Status & Next Step
- **Belum diputuskan:** Pilihan framework mobile (mis. Flutter / React Native / Expo) dan arah desain/tema UI.
- **Next step:** Tentukan tech stack, desain skema data lokal & wireframe, lalu mulai implementasi UI-first.