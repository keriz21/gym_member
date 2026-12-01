# Technical Design Document (TDD)
## Mobile App: Kinetik Studio — Gym & Studio Class Membership (QR & NFC Check-In Focus)

| Atribut | Detail |
| :--- | :--- |
| **Versi Dokumen** | 1.1 (Diselaraskan dengan [DESIGN.md](./DESIGN.md) & 9 layar Stitch di `DESIGN/`) |
| **Referensi** | [PRD.md](./PRD.md), [DESIGN.md](./DESIGN.md), folder `DESIGN/` |
| **Platform Target** | Mobile (iOS & Android, viewport acuan `390px`–`430px`) |
| **Status Tech Stack** | Framework-agnostic (siap diimplementasikan di **Flutter** atau **React Native / Expo**) |

---

## 1. Ringkasan Arsitektur

Aplikasi MVP dibangun dengan arsitektur berlapis (**Offline-First & Reactive Local State**) agar seluruh logika bisnis (TOTP 180s, dual-mode pass, booking, katalog fitness, kalkulasi streak) terpisah dari layer UI dan langsung menerapkan *design tokens* dari [DESIGN.md](./DESIGN.md).

```mermaid
flowchart TD
    UI["Presentation Layer (5 Layar Utama + 2 Companion Overlays + Design Tokens)"] --> STATE["State Management Layer (Reactive Store)"]
    STATE --> DOMAIN["Domain / Services Layer (TOTP Engine, Booking Service, Fitness Catalog Service, Streak Calculator, Demo Scan/NFC Service)"]
    DOMAIN --> REPO["Data / Repository Layer (Local Storage / SQLite + Seed Data)"]
    UI --> DEVICE["Device Hardware Layer (Auto-Brightness, Haptic Feedback, App Lifecycle, NFC Ready Stub)"]
```

---

## 2. Daftar Halaman (Screens), State & Navigasi

### Struktur Navigasi Universal (5-Slot Bottom Bar)
Mengacu pada komponen `tabs-with-icon` di seluruh layar `DESIGN/`:
- **Tab 1:** `Home` (`HomeScreen`)
- **Tab 2:** `Classes` (`ClassScheduleScreen`)
- **Center Action (Slot 3):** `QR` (Tombol highlight `#C8FF3D`, membuka `QrAccessScreen` sebagai **Full-Screen Modal** dari layar mana pun)
- **Tab 4:** `Fitness` (`FitnessOpenGymScreen`)
- **Tab 5:** `History` (`VisitHistoryScreen`)

### Pemetaan Layar Teknis ke Hasil Desain Stitch (`DESIGN/`)

| No | Screen / Component ID | Tipe | Referensi Desain Stitch | Ringkasan Tanggung Jawab |
| :--- | :--- | :--- | :--- | :--- |
| **1** | `HomeScreen` | Tab 1 (Default) | `DESIGN/home/` & `DESIGN/home_fitness_mode/` | Header profil + switcher 2 mode (`Class` / `Fitness`), kartu paket aktif, kelas hari ini, akses Open Gym & quick links. |
| **2** | `ClassScheduleScreen` | Tab 2 | `DESIGN/class_schedule/` | Strip tanggal 7 hari, filter kategori kelas, daftar kelas harian dengan sisa slot & aksi `Book` / `Booked` / `Full`. |
| **3** | `QrAccessScreen` | Full-Screen Modal (Hero) | `DESIGN/qr_check_in/` & `DESIGN/qr_check_in_expired/` | Switcher `Fitness`/`Class`, toggle `QR Code`/`NFC Tap`, QR TOTP 180s + `LIVE` bar, *auto-brightness*, *Expired State*, & tombol demo. |
| **4** | `CheckInSuccessSheet` | Modal Bottom Sheet | `DESIGN/check_in_success/` | Sheet `Access Granted` di atas latar QR yang diredupkan setelah `Simulate Scan` / `Simulate NFC Tap`. |
| **5** | `FitnessOpenGymScreen` | Tab 4 | `DESIGN/fitness_open_gym/` & `DESIGN/fitness_equipment/` | Live floor status strip + sub-tab `Explore` (filter otot & exercise library) dan `Equipment` (katalog alat & status ketersediaan). |
| **6** | `VisitHistoryScreen` | Tab 5 | `DESIGN/visit_history/` | 2 kartu metrik (`This Month` & `Consistency`), kalender bulanan interaktif dengan dot `#C8FF3D`, dan daftar `Recent Check-Ins`. |

---

### Detail Teknis per Halaman

#### 1. `HomeScreen`
- **State Internal:** `activeMode: "class" | "fitness"` (default `"class"`).
- **Data yang Dibaca:** `MemberProfile`, `ClassPackMembership`, `FitnessPassMembership`, `Booking` aktif terdekat hari ini, `GymFloorStatus`.
- **Komponen UI:**
  - `TopGreetingHeader`: Avatar, `Hi, Raka`, cabang `Kinetik Senopati`, badge `Active` (`#003915` / `#6BFF8F`).
  - `GymModeSwitcher`: Segmented control 2 kolom (`Class` | `Fitness`).
  - **Saat `activeMode == "class"`:** `ClassPackCard` (`10-Class Studio Pack`, `6 of 10 sessions left`, `60%`, progress bar `#C8FF3D`) + `TodayClassCard` (`Pilates Reformer • 18:00 WIB`, `Coach Nadia • Studio B`, badge `Booked`, tap → buka `QrAccessScreen` dengan `initialMode: "class"`).
  - **Saat `activeMode == "fitness"`:** `OpenGymPassCard` (`All-Access Fitness`, badge `Unlimited`, `Senopati Floor • 24/60 active`, `06:00–22:00`) + `TrainingResourcesGrid` (2 kartu: `Explore Exercises` → Tab Fitness `explore`, `Equipment Catalog` → Tab Fitness `equipment`).

#### 2. `QrAccessScreen` (Hero Screen — Active & Expired State)
- **Parameter Masuk Opsional:** `initialEntryMode?: "fitness" | "class"` (default mengikuti konteks asal pemanggilan, mis. `"fitness"` dari Open Gym atau `"class"` dari kartu kelas).
- **State Internal:**
  - `entryMode: "fitness" | "class"`
  - `accessMethod: "qr" | "nfc"`
  - `qrStatus: "active" | "expired"`
  - `remainingSeconds: number` (`180` → `0`)
  - `currentTime: string` (`HH:MM:SS`)
- **Lifecycle Wajib:**
  - `onMount` / saat `accessMethod == "qr"`: Simpan brightness perangkat → naikkan ke `1.0` → generate token TOTP → jalankan ticker 1 detik tersinkron `DateTime.now()`.
  - `onAppBackground` / `onAppInactive` / `onUnmount`: Hentikan ticker dan **pulihkan brightness** ke nilai semula.
  - `onAppResume`: Sinkronkan ulang `remainingSeconds`; jika sudah lewat batas 180 detik langsung transisi ke `qrStatus = "expired"`, jika masih aktif naikkan brightness kembali ke `1.0`.
- **Komponen UI:**
  - `EntryModeSwitcher`: `Fitness` vs `Class` (memperbarui `AccessContextBadge` antara `Open Gym Entry • Free Access` dan `Pilates Reformer • 18:00 WIB` serta memperbarui payload QR).
  - `AccessMethodToggle`: Pill toggle `QR Code` vs `NFC Tap`.
  - **Panel QR (`accessMethod == "qr"`):**
    - `LiveStatusBar`: Pulsing dot `#22C55E` + `LIVE`, jam `Spline Sans Mono` (`tnum`), pill `Dynamic` beranimasi *shimmer* (`2.4s`).
    - `QrQuietZoneCard`: Kontainer wajib `#FFFFFF` (`rounded-xl`, padding `24px`), QR `#0D0E11`.
    - `CountdownBar`: Label `Code refreshes in`, angka `02:47` (`mono-md`), linear bar menyusut proporsional `remainingSeconds / 180`.
    - **Saat `qrStatus == "expired"`:** Bar status berubah merah (`EXPIRED` + `Locked`), QR diberi blur + dark overlay (`#0D0E11` 90% opacity) dengan badge `Code Expired`, timer `00:00` merah, dan tombol footer berubah menjadi primary CTA **`Generate New Code`**.
  - **Panel NFC (`accessMethod == "nfc"`):**
    - Kartu `Ready for NFC Tap` (ikon `contactless`, instruksi tap *turnstile*, badge `NFC Active`).
    - Tombol demo footer berubah ikon & label menjadi **`Simulate NFC Tap`**.
  - `DemoActionFooter`: Tombol `Simulate Scan` (atau `Simulate NFC Tap`) untuk memicu `DemoCheckInService` dan membuka `CheckInSuccessSheet`.

#### 3. `CheckInSuccessSheet` (Overlay)
- **Trigger:** Sukses transaksi dari `DemoCheckInService`.
- **Komponen UI:** Bottom sheet (`rounded-t-xl`, `#16181D`, border top `#262932`) di atas background QR yang diredupkan (`opacity: 0.25`):
  - Handle bar, ikon centang hijau (`#22C55E` dalam container `#003915`), judul `Access Granted`.
  - Subtitle dinamis: `Open Gym & Studio Entry • HH:mm` (jika mode Fitness) atau `{ClassTitle} • HH:mm` (jika mode Class).
  - Summary pill: `All-Access Pass — Verified Entry` (Fitness) atau `{remainingSessions} of {totalSessions} sessions left` (Class).
  - Primary CTA `Done` → tutup sheet & kembali ke layar asal.

#### 4. `ClassScheduleScreen`
- **State Internal:** `selectedDate: string`, `selectedCategory: "all" | "pilates" | "yoga" | "strength" | "martial-arts"`.
- **Komponen UI:**
  - Header `Class Schedule`, `November 2026 • Senopati`, kuota tersisa (`6 left`).
  - `SevenDayDateStrip`: Grid 7 kolom (`Mon 30`–`Sun 06`).
  - `CategoryFilterChips`: Horizontal scroll chips (`All`, `Pilates`, `Yoga`, `Strength`, `Martial Arts`).
  - `ClassCardList`: Jam & durasi (`mono-sm`), judul, instruktur & studio, note alat/level, badge slot (`2 spots left` warna `#F59E0B` / `#472A00`, `7 spots left`, `Full`), tombol `Book` / `Booked` / disabled `Full`.

#### 5. `FitnessOpenGymScreen`
- **State Internal:** `activeSubTab: "explore" | "equipment"`, `selectedMuscle: "all" | "chest" | "back" | "legs" | "shoulders"`.
- **Data yang Dibaca:** `GymFloorStatus`, `ExerciseItem[]`, `EquipmentItem[]`.
- **Komponen UI:**
  - Header `Open Gym`, `Senopati Floor • Free Entry`, badge `Open Now`.
  - `LiveFloorStatusStrip`: `24 / 60 active`, `Moderate • 06:00–22:00 WIB`, link `Tap QR` → buka `QrAccessScreen(initialEntryMode: "fitness")`.
  - `FitnessSubTabSwitcher`: `Explore` | `Equipment`.
  - **Sub-tab `Explore`:** `MuscleGroupFilterChips` (`All`, `Chest`, `Back`, `Legs`, `Shoulders`) + `ExerciseList` (nama latihan, target otot & alat, pill kategori `Compound` / `Isolation` / `Unilateral`).
  - **Sub-tab `Equipment`:** `EquipmentCatalogList` (nama alat & jumlah unit, zona lantai, badge status `3 free`, `Available`, `4 free`, `Open`).

#### 6. `VisitHistoryScreen`
- **State Internal:** `selectedMonth: YearMonth`, `selectedDate: string | null`.
- **Data yang Dibaca:** `CheckInHistory[]`, hasil `ConsistencyService` (`monthlyVisitCount`, `weeklyStreak`, `checkedInDates`).
- **Komponen UI:**
  - Header `Visit History`, `Consistency & studio check-ins`.
  - `SummaryMetricRow`: 2 kartu sejajar (`This Month: 12 Visits`, `Consistency: 4-Week Streak`).
  - `MonthlyCalendarCard`: Grid `M T W T F S S`, dot `#C8FF3D` pada tanggal yang ada kunjungan, highlight solid `#C8FF3D` pada tanggal terpilih (tap untuk filter daftar di bawahnya).
  - `RecentCheckInsList`: Daftar kronologis (`Today • 18:00 — Pilates Reformer`, `Nov 29 • 07:30 — Vinyasa Flow Yoga`, `Nov 27 • 19:00 — Open Gym`) + ikon `check_circle`.

---

## 3. Daftar Fitur & Spesifikasi Teknis (F1–F12)

| Kode | Nama Fitur | Spesifikasi Teknis |
| :--- | :--- | :--- |
| **F1** | **Dynamic QR (TOTP 180s)** | RFC 6238 (`HMAC-SHA1`, `period = 180s`, `digits = 6`) offline lokal. Payload: `GYM\|{memberId}\|{token}\|{mode}\|{classId_or_OPEN}`. |
| **F2** | **Anti-Screenshot Live Cue** | Jam detik real-time (`Spline Sans Mono` `tnum`) + pulsing dot `#22C55E` + animasi *shimmer* `2.4s`. |
| **F3** | **Expired State & Regenerate** | Otomatis masuk `expired` di `00:00` (QR buram + overlay `Code Expired` + status `Locked`); `Generate New Code` regenerasi token & reset timer 180s. |
| **F4** | **Dual Access Method (QR & NFC)** | Toggle antara `QR Code` dan `NFC Tap` pada layar akses; untuk MVP, `NFC Tap` menampilkan state *Ready for NFC Tap* + simulasi tap lokal (siap disambung HCE/NFC native di Fase 2). |
| **F5** | **Dual Entry Mode (`Fitness` & `Class`)** | Switcher mode di `HomeScreen` dan `QrAccessScreen` yang menyesuaikan kartu paket, context badge, payload QR, dan aturan pengurangan kuota saat check-in. |
| **F6** | **QR Quiet Zone & Auto-Brightness** | Kontainer QR wajib `#FFFFFF` (padding `24px`); brightness naik ke `1.0` saat panel QR aktif & pulih saat keluar/background. |
| **F7** | **Mode Demo (`Simulate Scan` / `NFC Tap`)** | Transaksi lokal atomik: validasi pass → kurangi kuota (khusus mode `Class` berbasis sesi) → update `Booking` ke `checked_in` → insert `CheckInHistory` → haptic + buka `CheckInSuccessSheet`. |
| **F8** | **Class Schedule & Local Booking** | Filter tanggal 7 hari & disiplin kelas, validasi slot & sisa kuota, toggle `Book` / `Booked` tersinkron ke `HomeScreen` dan `QrAccessScreen`. |
| **F9** | **Fitness Hub: Live Floor & Explore** | Menampilkan status lantai gym lokal (`24/60 active`) + Exercise Library dengan filter kelompok otot (`All`, `Chest`, `Back`, `Legs`, `Shoulders`). |
| **F10** | **Fitness Hub: Equipment Catalog** | Menampilkan daftar alat gym per zona lengkap dengan unit & status ketersediaan (`3 free`, `Available`, `Open`). |
| **F11** | **Visit History, Calendar & Streak** | Kalender bulanan interaktif (filter per tanggal), total kunjungan bulan ini, dan kalkulasi *weekly streak*. |
| **F12** | **Offline-First & Design System Tokens** | 100% lokal dengan seed data realistis Kinetik Senopati dan token warna/tipografi/spacing/motion terkunci dari [DESIGN.md](./DESIGN.md). |

---

## 4. Model Data & Skema Penyimpanan Lokal

```ts
// 1. Profil Member
interface MemberProfile {
  id: string;                 // "M-1042"
  name: string;               // "Raka Pratama"
  branchName: string;         // "Kinetik Senopati"
  avatarUrl?: string;
  totpSecret: string;         // Base32 secret lokal
  status: "active" | "inactive";
}

// 2. Paket Keanggotaan (mendukung Class Pack & All-Access Fitness)
interface MembershipPass {
  id: string;
  category: "class_pack" | "open_gym";
  name: string;               // "10-Class Studio Pack" | "All-Access Fitness"
  type: "session_based" | "unlimited";
  totalSessions: number | null;
  remainingSessions: number | null;
  expiresAt: string;          // ISO-8601 date ("2026-12-28")
  status: "active" | "expiring_soon" | "expired";
}

// 3. Jadwal Kelas Studio
interface ClassSchedule {
  id: string;                 // "CLS-20261130-1800"
  title: string;              // "Pilates Reformer"
  category: "pilates" | "yoga" | "strength" | "martial-arts";
  instructor: string;         // "Coach Nadia"
  room: string;               // "Studio B"
  equipmentNote: string;      // "Mat & Reformer" | "All levels" | "Wraps required"
  startTime: string;          // ISO-8601 datetime
  durationMinutes: number;    // 50
  capacity: number;           // 10
  bookedCount: number;        // 8 (2 spots left)
}

// 4. Booking Member
interface Booking {
  id: string;
  classId: string;
  memberId: string;
  bookedAt: string;
  status: "booked" | "checked_in" | "cancelled";
}

// 5. Status Lantai Open Gym (Lokal / Seeded)
interface GymFloorStatus {
  floorName: string;          // "Senopati Floor"
  isOpen: boolean;            // true ("Open Now")
  activeMembers: number;      // 24
  maxCapacity: number;        // 60
  crowdLevel: "Quiet" | "Moderate" | "Busy";
  operatingHours: string;     // "06:00–22:00 WIB"
}

// 6. Exercise Library (Tab Fitness -> Explore)
interface ExerciseItem {
  id: string;
  name: string;               // "Incline Dumbbell Press"
  muscleGroup: "chest" | "back" | "legs" | "shoulders";
  targetDetail: string;       // "Upper Chest • Free Weights"
  mechanics: "Compound" | "Isolation" | "Unilateral";
}

// 7. Equipment Catalog (Tab Fitness -> Equipment)
interface EquipmentItem {
  id: string;
  name: string;               // "Eleiko Half Racks (×6)"
  zoneDetail: string;         // "Free Weights Zone • Olympic plates"
  availabilityLabel: string;  // "3 free" | "Available" | "4 free" | "Open"
  availabilityTone: "success" | "primary" | "warning";
}

// 8. Riwayat Kunjungan
interface CheckInHistory {
  id: string;
  memberId: string;
  checkedInAt: string;        // ISO-8601 datetime
  entryMode: "class" | "fitness";
  accessMethod: "qr" | "nfc";
  classId: string | null;
  label: string;              // "Pilates Reformer" | "Open Gym"
  tokenUsed: string | null;   // TOTP 6 digit (untuk QR) atau "NFC-LOCAL"
}
```

---

## 5. Implementasi Design Tokens (`DESIGN.md`)

Semua nilai visual diambil dari satu file token terpusat (`theme/tokens`) sesuai [DESIGN.md](./DESIGN.md):
- **Colors:** `surface (#0D0E11)`, `surfaceContainerLow (#121418)`, `surfaceContainer (#16181D)`, `surfaceContainerHigh (#1D2027)`, `outlineVariant (#262932)`, `primary (#C8FF3D)`, `onPrimary (#0D0E11)`, `qrSurface (#FFFFFF)`, `success (#22C55E)`, `warning (#F59E0B)`, `error (#EF4444)`.
- **Fonts:** Bundled/loaded lokal agar tetap tampil tajam secara **offline**: `Wix Madefor Display`, `Instrument Sans`, dan `Spline Sans Mono` (`fontFeatureSettings: 'tnum'`).
- **Motion:** `stateChange = 120ms (ease-out)`, `surfaceEnter = 240ms (cubic-bezier(0.2, 0, 0, 1))`, `surfaceExit = 160ms`.

---

## 6. Pemetaan Tech Stack (Referensi Keputusan)

| Kebutuhan Teknis | Opsi A: Flutter | Opsi B: React Native (Expo) |
| :--- | :--- | :--- |
| **Rendering QR** | `qr_flutter` | `react-native-qrcode-svg` |
| **TOTP (180s)** | `otp` (Dart) | `otpauth` / `jsSHA` |
| **Auto-Brightness** | `screen_brightness` | `expo-brightness` |
| **Haptic Feedback** | `HapticFeedback` (built-in) | `expo-haptics` |
| **NFC (Fase 2 / Opsional)** | `nfc_manager` | `react-native-nfc-manager` |
| **Local Storage / DB** | `shared_preferences` / `drift` (SQLite) | `expo-sqlite` / `@react-native-async-storage/async-storage` |
| **State Management** | `Riverpod` | `Zustand` |
| **Animasi 60fps** | `AnimationController` / `flutter_animate` | `react-native-reanimated` |
| **Icons** | Material Symbols / `material_symbols_icons` | `@expo/vector-icons` / `lucide-react-native` |

---

## 7. Rencana Pengujian & Verifikasi (Testing Checklist)

### Unit Test (Logika Inti)
- [ ] **TOTP Engine:** Token konsisten di window 180 detik yang sama dan berubah saat pindah window; payload memuat `memberId`, `token`, `mode`, dan `classId`.
- [ ] **Dual-Mode Demo Check-In:**
  - Mode `Class`: mengurangi `remainingSessions` sebesar 1, menandai `Booking` menjadi `checked_in`, menambah `CheckInHistory`.
  - Mode `Fitness`: tidak mengurangi kuota `Class Pack`, mencatat `Open Gym` ke `CheckInHistory`.
- [ ] **Booking & Fitness Filter:** Filter kelas per hari/disiplin dan filter latihan per otot (`Chest`, `Back`, `Legs`, `Shoulders`) bekerja akurat.
- [ ] **Streak Calculator:** Akurat menghitung `monthlyVisitCount` dan `weeklyStreak` serta menandai tanggal di kalender.

### Device & UX Test (Perangkat Fisik)
- [ ] **Universal Center QR Access:** Tombol tengah `QR` di bottom bar dapat membuka `QrAccessScreen` dari semua 4 tab (`Home`, `Classes`, `Fitness`, `History`).
- [ ] **QR Quiet Zone & Readability:** Kontainer QR tetap `#FFFFFF` dengan padding `24px` di Dark Mode dan terbaca kamera di ruangan redup.
- [ ] **Auto-Brightness Lifecycle:** Brightness naik ke 100% di panel QR dan otomatis kembali saat ditutup, pindah ke panel NFC, atau app masuk *background*.
- [ ] **Expired State (`00:00`):** QR otomatis buram + overlay `Code Expired`, dan `Generate New Code` mereset timer ke `03:00`.
- [ ] **100% Offline:** Seluruh 9 tampilan/state dan transaksi demo berjalan mulus dalam Airplane Mode.
