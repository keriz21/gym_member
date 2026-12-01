# Product Requirements Document (PRD)
## Mobile App: Kinetik Studio — Gym & Studio Class Membership (QR & NFC Check-In Focus)

| Atribut | Detail |
| :--- | :--- |
| **Versi Dokumen** | 1.1 (Diselaraskan dengan [DESIGN.md](./DESIGN.md) & hasil Stitch di `DESIGN/`) |
| **Status** | Design System & Layar Terkunci — Menunggu Keputusan Tech Stack |
| **Sumber Referensi** | [compact.md](./compact.md), [DESIGN.md](./DESIGN.md), folder `DESIGN/` |
| **Platform Target** | Mobile (iOS & Android, viewport acuan `390px`–`430px`) |
| **Mode Operasi (MVP)** | 100% Local / Offline-First |

---

## 1. Ringkasan Eksekutif & Positioning

**Kinetik Studio** (contoh cabang: *Kinetik Senopati*) adalah aplikasi mobile keanggotaan (*membership*) untuk **gym butik, studio kelas (Pilates, yoga, bela diri, strength), dan area Open Gym**, yang dirancang dengan pendekatan **UI/UX-first** (tampilan, sistem desain, dan interaksi matang lebih dulu sebelum kompleksitas backend).

- **Core Value Proposition:** **"Anti-Screenshot Membership Pass"** — sistem akses masuk berbasis **QR Check-in dinamis berdurasi 3 menit (180 detik)** dengan indikator visual *Live* (serta opsi mode **NFC Tap**) untuk mencegah penyalahgunaan kartu melalui *screenshot* atau titip absen.
- **Dual-Mode Experience:** Mendukung dua pola kunjungan utama gym butik modern dalam satu aplikasi — **Class Mode** (paket sesi kelas studio) dan **Fitness / Open Gym Mode** (akses lantai gym, panduan latihan, dan katalog alat).
- **Positioning Portofolio:** Terasa matang, *non-generic* (Dark Boutique Fitness yang disiplin dan arsitektural), serta dapat didemokan secara menyeluruh dari **satu perangkat** kepada calon *buyer*.

---

## 2. Latar Belakang & Masalah (Problem Statement)

### Masalah yang Dihadapi Pemilik Gym & Studio (Buyer)
1. **Penyalahgunaan Kartu Member:** Member sering membagikan *screenshot* kartu atau QR statis ke orang lain, menyebabkan kebocoran pendapatan (*revenue leakage*).
2. **Antrean Check-In Lambat:** Kartu fisik mudah hilang dan verifikasi manual memperlambat pintu masuk saat jam sibuk.
3. **Kendala Sinyal di Lokasi:** Banyak gym butik atau studio berlokasi di *basement* / gedung minim sinyal sehingga aplikasi yang bergantung penuh pada internet sering gagal membuka kartu akses.
4. **Pengalaman Terpecah antara Kelas & Open Gym:** Member yang memakai paket kelas sekaligus lantai *open gym* sering bingung melihat status akses, kepadatan lantai gym, atau daftar alat yang tersedia.
5. **Aplikasi Generik & Kaku:** Banyak aplikasi *white-label* terlihat seperti *template* kaku dan tidak mencerminkan citra premium studio butik.

### Solusi yang Ditawarkan
Aplikasi mobile **100% offline-first** dengan sistem desain **Dark Boutique Fitness**, navigasi universal dengan tombol **QR di tengah *bottom bar***, dukungan dual-mode **Class & Fitness (Open Gym)**, QR TOTP 180 detik anti-*screenshot* + opsi **NFC Tap**, jadwal kelas harian, direktori latihan & katalog alat, serta riwayat konsistensi latihan.

---

## 3. Target Pengguna & Persona

### A. Pengguna Akhir (Member Gym / Studio)
- **Profil:** Member aktif berusia 22–45 tahun yang menghadiri kelas studio (Pilates, yoga, Muay Thai, strength) dan/atau latihan mandiri di area *Open Gym*.
- **Kebutuhan Utama:**
  - Membuka akses QR/NFC dalam 1 ketuk dari layar mana pun saat berdiri di depan meja resepsionis atau *turnstile*.
  - Memantau sisa sesi paket kelas dan status akses *Open Gym* dengan jelas.
  - Melihat sisa slot kelas, melakukan *booking*, mengecek kepadatan lantai gym, panduan latihan, serta ketersediaan alat.
  - Melacak konsistensi kunjungan (*monthly visits* & *weekly streak*).

### B. Calon Pembeli / Decision Maker (Buyer)
- **Profil:** Pemilik gym butik, pengelola studio kelas, atau *personal trainer* independen.
- **Kebutuhan Utama:**
  - Menguji langsung alur anti-*screenshot* dan demo check-in (`Simulate Scan` / `Simulate NFC Tap`) dari 1 perangkat tanpa butuh scanner tambahan.
  - Melihat kualitas UI/UX yang siap dipresentasikan ke klien/member.

---

## 4. Tujuan Produk & Kriteria Keberhasilan (Goals)

### Tujuan Fase MVP (Portofolio)
1. **Kualitas UI/UX Sesuai `DESIGN.md`:** Seluruh 5 layar utama + 2 *companion states* mengikuti token warna, tipografi, spacing, radius, dan motion dari [DESIGN.md](./DESIGN.md) tanpa *Lorem Ipsum*.
2. **Alur Demo Mandiri (1 Perangkat):** Calon *buyer* dapat mengetes alur lengkap — ganti mode `Class`/`Fitness`, booking kelas, buka QR/NFC dari tengah *bottom bar*, melihat hitung mundur & *expired state*, memicu `Simulate Scan` / `Simulate NFC Tap`, melihat overlay *Access Granted*, hingga melihat kuota berkurang dan tercatat di Riwayat.
3. **100% Offline-First:** Seluruh fitur berjalan tanpa koneksi internet.

### Metrik Target (Untuk Pitch Produksi)
- Akses ke layar QR/NFC dari layar mana pun: **1 ketuk (< 1 detik)** lewat tombol tengah *bottom bar*.
- Rotasi token QR TOTP: tepat **180 detik (3 menit)**.

---

## 5. Ruang Lingkup (Scope)

| Kategori | Fase 1: MVP Portofolio (In-Scope) | Fase 2: Roadmap Produksi (Out-of-Scope MVP) |
| :--- | :--- | :--- |
| **Autentikasi & Akun** | Profil member lokal (*seeded* realistis: Raka — Kinetik Senopati) | Login OTP/Email, *Device Binding* (1 akun = 1 HP) |
| **QR & NFC Access** | QR TOTP 180s lokal + UI toggle **NFC Tap** + Mode Demo (`Simulate Scan` / `Simulate NFC Tap`) + *Expired* & *Success* state | Verifikasi token di perangkat resepsionis / *turnstile*, integrasi HCE/NFC *hardware reader* |
| **Home Dual-Mode** | Switcher `Class` vs `Fitness` (paket kelas, kelas hari ini, akses Open Gym & pintasan Fitness) | Sinkronisasi multi-cabang & notifikasi *real-time* |
| **Jadwal & Booking** | Daftar kelas harian lokal, filter tanggal & kategori, sisa slot, *booking* & batal | Sinkronisasi kuota antar member & *waitlist* otomatis |
| **Fitness / Open Gym Hub** | Status lantai gym (lokal), sub-tab **Explore** (filter otot + daftar latihan) & **Equipment** (katalog alat & status ketersediaan) | Sensor okupansi *live* (IoT/gate counter), workout tracker & video demo |
| **Riwayat & Konsistensi** | Total kunjungan bulan ini, *streak* mingguan, kalender bulanan interaktif, daftar check-in | Sinkronisasi cloud & analitik retensi admin |
| **Infrastruktur** | 100% Local / Offline-First (JSON / SQLite / Local Storage) | Backend API, Admin Web Dashboard, Payment Gateway |

---

## 6. Navigasi & Alur Pengguna Utama (User Flows)

### Universal Bottom Navigation (5 Slot — Center QR Access)
Tersedia konsisten di seluruh layar utama (kecuali modal full-screen QR/NFC):
1. **Home** — Ringkasan dual-mode (`Class` / `Fitness`)
2. **Classes** — Jadwal & booking kelas studio
3. **QR** *(Tombol Utama Tengah — aksen Electric Lime `#C8FF3D`)* — Membuka layar `QR & NFC Access`
4. **Fitness** — Hub Open Gym (`Explore` latihan & `Equipment` katalog alat)
5. **History** — Riwayat kunjungan & konsistensi

```mermaid
flowchart LR
    NAV["Universal Bottom Bar (Home / Classes / Fitness / History)"] -->|"Tap tombol tengah QR"| QR["QR & NFC Access"]
    QR -->|"Pilih Mode: Fitness / Class & Metode: QR / NFC"| STATE{"Status Akses"}
    STATE -->|"QR Aktif (03:00 -> 00:01) / NFC Active"| SIM["Simulate Scan / Simulate NFC Tap"]
    SIM -->|"Haptic + Transaksi Lokal"| OK["Access Granted (Bottom Sheet)"]
    OK -->|"Tap Done"| HOME["Home & History Ter-update"]
    STATE -->|"Waktu Habis (00:00)"| EXP["Expired State (QR Buram + Locked)"]
    EXP -->|"Tap Generate New Code"| QR

    HOME -->|"Toggle Class / Fitness"| MODE["Panel Class Pack / Open Gym Access"]
    MODE -->|"Tap Explore / Equipment"| FIT["Fitness Hub (Explore & Equipment)"]
    NAV -->|"Tab Classes"| SCH["Class Schedule & Booking"]
    SCH -->|"Book / Cancel"| HOME
```

---

## 7. Spesifikasi Fitur & Halaman (5 Layar Utama + 2 Companion States)

Berdasarkan hasil desain di folder `DESIGN/`, total terdapat **9 tampilan layar/state**:

| No | Layar / State | Folder Referensi Stitch | Peran |
| :--- | :--- | :--- | :--- |
| **1a** | **Home — Class Mode** | `DESIGN/home/` | Layar default: status paket kelas & jadwal hari ini |
| **1b** | **Home — Fitness Mode** | `DESIGN/home_fitness_mode/` | Mode Open Gym: status All-Access, okupansi lantai, pintasan Explore & Equipment |
| **2a** | **QR & NFC Access (Active)** | `DESIGN/qr_check_in/` | Hero Screen: TOTP 180s + toggle mode Fitness/Class & metode QR/NFC + Mode Demo |
| **2b** | **QR Access (Expired)** | `DESIGN/qr_check_in_expired/` | State saat timer `00:00`: QR buram, status `EXPIRED / Locked`, tombol `Generate New Code` |
| **2c** | **Check-In Success** | `DESIGN/check_in_success/` | Bottom sheet `Access Granted` setelah simulasi scan / tap berhasil |
| **3** | **Class Schedule** | `DESIGN/class_schedule/` | Jadwal harian, strip 7 hari, filter disiplin, sisa slot, booking lokal |
| **4a** | **Fitness — Open Gym (Explore)** | `DESIGN/fitness_open_gym/` | Status lantai gym + filter kelompok otot + daftar panduan latihan |
| **4b** | **Fitness — Equipment Catalog** | `DESIGN/fitness_equipment/` | Sub-tab Equipment: katalog alat gym per zona & status ketersediaan |
| **5** | **Visit History** | `DESIGN/visit_history/` | Ringkasan kunjungan bulanan, *streak* mingguan, kalender bulanan, log check-in |

---

### Layar 1: Home (`Class` & `Fitness` Mode)
- **Header:** Avatar member, sapaan (`Hi, Raka`), nama cabang (`Kinetik Senopati`), dan badge status `Active`.
- **Two-Mode Gym Switcher:** Segmented control 2 tombol (`Class` | `Fitness`) untuk beralih cepat tanpa meninggalkan Home:
  - **Class Mode (`DESIGN/home/`):**
    - **Kartu `Class Pack`:** Nama paket (`10-Class Studio Pack`), masa berlaku (`Valid until Dec 28, 2026`), sisa sesi (`6 of 10 sessions left`), persentase (`60%`), dan *progress bar* aksen `#C8FF3D`.
    - **Kartu `Today's Class`:** Kelas ter-booking hari ini (`Pilates Reformer • 18:00 WIB`, `Coach Nadia • Studio B`, badge `Booked`), tautan `View Schedule`, dan petunjuk *"Use center QR Access to enter studio"* yang dapat diketuk langsung ke layar QR.
  - **Fitness Mode (`DESIGN/home_fitness_mode/`):**
    - **Kartu `Open Gym Access`:** Nama akses (`All-Access Fitness`), masa berlaku, badge `Unlimited`, status lantai (`Senopati Floor • 24/60 active`), dan jam operasional (`06:00–22:00`).
    - **Quick Links (2 Kolom):** Kartu `Explore Exercises` (*Form & muscle guides*) dan `Equipment Catalog` (*Racks, cables & cardio*) yang langsung menuju sub-tab terkait di layar `Fitness`.
- **Edge Cases:** Paket hampir habis (≤ 2 sesi / ≤ 5 hari → badge amber), paket habis/kedaluwarsa, atau belum ada kelas ter-booking hari ini.

---

### Layar 2: QR & NFC Access (Hero Screen + Expired & Success States)
- **Header:** Tombol tutup (`close`), judul `QR & NFC Access`.
- **Kontrol Mode & Metode:**
  1. **Entry Mode Switcher (`Fitness` | `Class`):** Menentukan konteks akses yang tampil di badge bawah (`Open Gym Entry • Free Access` vs `Pilates Reformer • 18:00 WIB`) dan payload TOTP.
  2. **Access Method Toggle (`QR Code` | `NFC Tap`):**
     - **Mode QR Code:**
       - **Live Anti-Screenshot Bar:** Titik pulsa hijau (`LIVE`), jam detik berjalan (`17:58:42` dengan `tabular-nums`), dan pill `Dynamic` beranimasi *shimmer*.
       - **Pure White QR Card (`#FFFFFF`):** Kontainer QR wajib putih bersih dengan *quiet-zone padding* besar (`24px`) dan modul QR hitam (`#0D0E11`) agar mudah dipindai di ruangan redup.
       - **Countdown (`03:00` → `00:00`):** Label `Code refreshes in`, angka mono `02:47`, dan *linear progress bar* yang menyusut real-time.
       - **Tombol Mode Demo:** `Simulate Scan` di bagian bawah layar.
     - **Mode NFC Tap:**
       - Panel `Ready for NFC Tap` dengan ikon *contactless*, instruksi *"Hold the top of your phone near the studio turnstile reader"*, dan badge `NFC Active`.
       - Tombol Mode Demo otomatis menyesuaikan menjadi `Simulate NFC Tap`.
- **Expired State (`DESIGN/qr_check_in_expired/`):**
  - Saat timer mencapai `00:00`: bar status berubah merah (`EXPIRED` + `Locked`), QR menjadi buram dengan overlay gelap (`Code Expired` — *"For studio security, entry passes expire every 3 minutes."*), timer berhenti di `00:00` (`Pass timed out`), dan tombol bawah berubah menjadi CTA utama **`Generate New Code`**.
- **Check-In Success Overlay (`DESIGN/check_in_success/`):**
  - Dipicu saat `Simulate Scan` atau `Simulate NFC Tap` ditekan: tampil sebagai **Bottom Sheet** di atas layar QR yang diredupkan, menampilkan ikon centang hijau, judul **`Access Granted`**, konteks sesi (`Open Gym & Studio Entry • 18:00` atau nama kelas), ringkasan status paket (`All-Access Pass • Verified Entry` atau sisa sesi terbaru), *haptic feedback*, dan tombol **`Done`**.
- **Persyaratan UX Wajib:**
  - **Auto-Brightness:** Kecerahan layar otomatis naik ke 100% saat mode QR aktif, dan kembali ke semula saat layar ditutup atau aplikasi masuk *background*.
  - **QR Quiet Zone:** Kontainer QR selalu `#FFFFFF` di segala kondisi.

---

### Layar 3: Class Schedule (`DESIGN/class_schedule/`)
- **Header:** Judul `Class Schedule`, subtitle `November 2026 • Senopati`, dan indikator kuota tersisa (`6 left`).
- **Navigasi & Filter:**
  - **7-Day Date Strip:** Grid 7 hari (mis. `Mon 30` s.d. `Sun 06`) dengan highlight `#C8FF3D` pada tanggal terpilih.
  - **Category Filter Pills:** `All`, `Pilates`, `Yoga`, `Strength`, `Martial Arts`.
- **Daftar Kelas Harian:** Kartu berisi jam & durasi (`18:00 WIB • 50 min`), judul kelas, instruktur & ruangan, catatan perlengkapan/level (`Mat & Reformer`, `All levels`, `Kettlebell & Sled`, `Wraps required`), indikator sisa kuota (`2 spots left` dengan warna warning amber, `7 spots left`, atau `Full`), serta tombol aksi **`Book`** / **`Booked`** / disabled **`Full`**.
- **Simulasi Booking Lokal:** Menekan `Book` mengubah status menjadi `Booked`, mengurangi sisa slot sebesar 1, dan langsung menyinkronkan kelas tersebut ke layar `Home` (Class Mode) dan konteks `Class` pada layar `QR & NFC Access`.

---

### Layar 4: Fitness / Open Gym Hub (`DESIGN/fitness_open_gym/` & `DESIGN/fitness_equipment/`)
Layar khusus untuk member yang berlatih mandiri di area *Open Gym*.

- **Header:** Judul `Open Gym`, subtitle `Senopati Floor • Free Entry`, dan badge status `Open Now`.
- **Compact Live Floor Status Strip:** Menampilkan kepadatan lantai (`24 / 60 active`), kategori keramaian & jam buka (`Moderate • 06:00–22:00 WIB`), serta tautan cepat `Tap QR` menuju layar QR Check-In (mode Fitness).
- **Sub-Tabs (`Explore` | `Equipment`):**
  1. **Explore (`DESIGN/fitness_open_gym/`):**
     - Filter kelompok otot horizontal: `All`, `Chest`, `Back`, `Legs`, `Shoulders`.
     - Daftar **Exercise Library** lokal berisi nama gerakan, target otot & alat (`Incline Dumbbell Press — Upper Chest • Free Weights`), serta tag mekanika gerakan (`Compound`, `Isolation`, `Unilateral`).
  2. **Equipment (`DESIGN/fitness_equipment/`):**
     - Daftar **Equipment Catalog** lokal berisi nama alat & jumlah unit (`Eleiko Half Racks (×6)`, `Technogym Dual Pulley`, `Dumbbells (2kg – 45kg)`, `Concept2 RowErg & SkiErg`, `25m Functional Turf & Sleds`), zona lantai, serta badge ketersediaan (`3 free`, `Available`, `4 free`, `Open`).
- **Edge Cases:** Filter otot tanpa hasil (*empty state* dengan reset filter).

---

### Layar 5: Visit History (`DESIGN/visit_history/`)
- **Header:** Judul `Visit History`, subtitle `Consistency & studio check-ins`.
- **Metric Summary Cards (2 Kolom):**
  - `This Month`: total kunjungan bulan berjalan (mis. `12 Visits`).
  - `Consistency`: *streak* mingguan (mis. `4-Week Streak`).
- **Interactive Monthly Calendar Grid:** Kalender bulanan (`M T W T F S S`) dengan penanda titik `#C8FF3D` pada setiap tanggal check-in, highlight penuh pada tanggal terpilih, dan ringkasan jumlah check-in bulanan (`12 check-ins`).
- **Chronological Visit Log (`Recent Check-Ins`):** Daftar kronologis terbaru di atas (`Today • 18:00 — Pilates Reformer`, `Nov 29 • 07:30 — Vinyasa Flow Yoga`, `Nov 27 • 19:00 — Open Gym`) dengan ikon centang terverifikasi. Entri baru dari `Simulate Scan` / `Simulate NFC Tap` langsung masuk paling atas dan menandai tanggal hari ini di kalender.

---

## 8. Standar Kualitas Desain & UX (Terkunci di `DESIGN.md`)

Seluruh implementasi visual mengacu langsung pada [DESIGN.md](./DESIGN.md):
- **Palet Warna:** Canvas `#0D0E11`, Surface Container `#16181D`, Elevated `#1D2027`, Border 1px `#262932`, Primary Accent `#C8FF3D`, Text `#F5F6F8` / `#9499A6`, QR Surface `#FFFFFF`, Success `#22C55E`, Warning `#F59E0B`, Error `#EF4444`.
- **Tipografi:** `Wix Madefor Display` (Heading), `Instrument Sans` (UI/Body/Label), `Spline Sans Mono` (`tabular-nums` untuk jam, countdown, kuota, tanggal).
- **Spacing & Shapes:** Margin halaman `20px`, jarak antar kartu `12px`–`16px`, *corner radius* kartu `16px` (`lg`), tombol `12px` (`md`), pill `9999px` (`full`), minimal area sentuh `44px`.
- **Motion:** State change `120ms ease-out`, modal/sheet enter `240ms cubic-bezier(0.2, 0, 0, 1)`, exit `160ms`. Tanpa *drop shadow* berlebihan atau gradien generik.
- **State Lengkap:** Wajib menyediakan *loading/skeleton*, *empty state*, *expired state*, dan data realistis tanpa *Lorem Ipsum*.

---

## 9. Arsitektur Teknis & Skema Data Lokal (Ringkasan)

- **QR TOTP 180 Detik:** RFC 6238 lokal dengan `secret key` per member; payload ringkas `GYM|{memberId}|{token}|{mode}|{classId_or_OPEN}`.
- **Penyimpanan Lokal (100% Offline):** Seluruh data `MemberProfile`, `MembershipPackage` (Class Pack & All-Access Fitness), `ClassSchedule`, `Booking`, `GymFloorStatus`, `ExerciseItem`, `EquipmentItem`, dan `CheckInHistory` disimpan lokal.
- Detail lengkap struktur data, state management, dan pemetaan tech stack ada di [TDD.md](./TDD.md).

---

## 10. Roadmap Produksi (Materi Pitch Buyer)

1. **Verifikasi Resepsionis & Turnstile:** Scanner app / reader untuk validasi token TOTP & NFC HCE secara *real-time*.
2. **Device Binding:** 1 akun = 1 perangkat terdaftar.
3. **Live Floor Occupancy:** Integrasi sensor pintu / counter check-in untuk angka okupansi lantai (`24/60 active`) dan status alat secara *real-time*.
4. **Backend, Admin Dashboard & Pembayaran:** Manajemen member, jadwal kelas, dan pembelian paket (QRIS / VA / Kartu).

---

## 11. Status Keputusan & Langkah Selanjutnya

- **Sudah Terkunci:** Brand & desain visual (**Kinetik Studio — Dark Boutique Fitness** di [DESIGN.md](./DESIGN.md)), struktur navigasi 5-slot, dan 9 tampilan layar di folder `DESIGN/`.
- **Belum Diputuskan:** Pilihan framework mobile (**Flutter** vs **React Native / Expo**).
- **Next Step:** Kunci pilihan framework mobile, inisialisasi project + setup design tokens (`DESIGN.md`), lalu implementasi UI-first dari 5 layar utama beserta logika offline-first.
