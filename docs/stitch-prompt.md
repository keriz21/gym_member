# Stitch Design Prompts — Gym & Studio Class Membership App

Dokumen ini berisi *compact prompt* siap pakai untuk dimasukkan ke **Google Stitch** berdasarkan [PRD.md](./PRD.md) dan [TDD.md](./TDD.md).

---

## 1. Master Prompt (4 Layar Utama — Dark Boutique Style)

```text
Design a sleek, high-craft mobile app UI (iOS/Android) for a boutique gym & Pilates/yoga studio membership focused on an "Anti-Screenshot QR Check-In Pass".

Visual Style:
- Refined dark boutique fitness aesthetic: deep charcoal background (#0D0E11), elevated slate cards (#16181D) with subtle 1px borders (#262932), crisp off-white text (#F5F6F8), muted gray secondary text, and a single restrained accent color (warm electric lime #C8FF3D or muted gold).
- Editorial modern sans-serif typography, strict tabular numerals for timers and quotas, generous spacing, thumb-friendly touch targets, zero generic gradients, zero Lorem Ipsum.

Create 4 cohesive screens with a 3-tab bottom navigation bar (Home, Schedule, History):

1. Home (Status & Quick Access):
- Top greeting: "Hi, Raka" with avatar and subtle "Active" status pill.
- Active Membership Card: "10-Class Studio Pack", prominent "6 of 10 sessions left" with sleek progress bar, and "Valid until Dec 28, 2026".
- Today's Class Card: "Pilates Reformer • 18:00 WIB", "Coach Nadia • Studio B", "Booked" badge.
- Prominent full-width thumb-zone primary CTA button above the bottom bar: "Open QR Check-In" with QR icon.

2. QR Check-In (Hero Screen — Full-Screen Modal):
- Top bar with close button and title "Member Check-In".
- Live Anti-Screenshot Bar: pulsing green "LIVE" indicator dot + live ticking clock "17:58:42" (tabular numbers) + subtle shimmer pill.
- Center QR Card: STRICTLY pure white (#FFFFFF) card with generous quiet-zone padding (even in dark mode) containing a crisp high-contrast black QR code.
- Countdown indicator directly around or below the QR: sleek progress ring/bar showing "02:47" counting down from 03:00.
- Class context badge below QR: "Pilates Reformer • 18:00 WIB".
- Subtle secondary demo button at the very bottom: "Simulate Scan".

3. Class Schedule & Booking:
- Horizontal 7-day date strip with active day highlighted.
- Category filter pills: All, Pilates, Yoga, Strength, Martial Arts.
- Clean vertical list of realistic daily classes showing time & duration, class title, instructor, room, explicit seat availability ("2 spots left" highlighted in amber, "7 spots left", "Full"), and clear "Book" / "Booked" / disabled "Full" buttons.

4. Visit History & Consistency:
- Top 2 metric summary cards: "12 Visits" (This Month) and "4-Week Streak" with minimal icon.
- Interactive monthly calendar grid with accent dot markers on check-in dates and one selected date highlighted.
- Chronological visit log below: "Today • 18:00 — Pilates Reformer", "Nov 29 • 07:30 — Vinyasa Flow Yoga", "Nov 27 • 19:00 — Open Gym".
```

---

## 2. Follow-Up Prompt (Companion States: Expired & Check-In Success)

```text
Using the exact same design system and dark boutique style, create 2 companion states for the QR Check-In screen:
1. Expired QR State: Countdown at "00:00", the white QR code card is blurred with a dark translucent overlay, warning badge "Code Expired", and a prominent primary button "Generate New Code".
2. Check-In Success Overlay: Clean celebratory bottom sheet/modal after "Simulate Scan" showing an animated-style green check icon, "Check-In Verified", "Pilates Reformer • 18:00", and "5 of 10 sessions remaining" with a "Done" button.
```

---

## 3. Alternatif Visual Style (Light / Warm Minimalist Studio)

Jika ingin mencoba variasi tema terang ala studio Pilates/yoga, ganti bagian `Visual Style` pada Master Prompt di atas dengan blok berikut:

```text
Visual Style:
- Warm minimalist boutique studio aesthetic: soft warm off-white background (#F7F6F2), crisp pure white cards (#FFFFFF) with subtle warm borders (#E8E5DE), deep charcoal text (#141414), muted taupe secondary text, and a single refined accent color (sage green #4F6F52 or warm terracotta #C86D51).
- Editorial modern sans-serif typography, strict tabular numerals for timers and quotas, generous breathing room, thumb-friendly touch targets, zero generic gradients, zero Lorem Ipsum.
```
