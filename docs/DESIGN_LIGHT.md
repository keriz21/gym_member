---
name: "Kinetik Studio — Dark Boutique Fitness"
description: "Refined dark boutique gym, Pilates, and yoga membership system centered on a high-contrast Anti-Screenshot QR Check-In Pass."
---

## Overview

Kinetik Studio is a high-craft mobile membership experience for a boutique gym, Pilates, and yoga studio. The visual language is quiet, disciplined, and architectural—relying on deep charcoal surfaces, crisp 1px slate hairlines, editorial sans-serif typography, and a single restrained electric lime accent reserved for primary actions, active states, and live verification signals. Zero generic gradients, zero decorative clutter.

## Colors

The system defaults to **Dark Boutique** (`#0D0E11` charcoal canvas, `#16181D` elevated slate cards, `#262932` 1px borders, `#F5F6F8` off-white text, and `#C8FF3D` electric lime accent) and also supports **Light Mode** via `light-*` semantic tokens (`#F9F9FF` daylight surface, `#EDEDF4` elevated cards, `#C3C9AE` 1px borders, `#1A1B21` ink text, and `#4D6700` high-contrast olive-lime primary with `#C8FF3D` electric lime containers). The QR check-in card strictly uses pure white (`#FFFFFF`) with high-contrast black (`#0D0E11`) in both modes to guarantee optical scanner reliability.

- **Primary**: Warm electric lime (`#C8FF3D` on dark) / deep olive-lime (`#4D6700` on light, with `#C8FF3D` `light-primary-container`) for primary thumb-zone CTAs, active tab indicators, and membership progress.
- **Surface & Containers**: Deep charcoal (`#0D0E11` / `#16181D` in dark) or crisp studio daylight (`#F9F9FF` / `#EDEDF4` in light) separated by `1px` `outline-variant` borders.
- **QR Surface (`#FFFFFF`)**: Pure white quiet-zone container for crisp scannable QR codes.
- **Semantic States**: Green for live check-in & verified states, Amber for low-spot urgency ("2 spots left"), Red for expired/error states.

```yaml
colors:
  primary: "#C8FF3D"
  on-primary: "#0D0E11"
  primary-container: "#263500"
  on-primary-container: "#D8FF7E"
  surface: "#0D0E11"
  surface-container-low: "#121418"
  surface-container: "#16181D"
  surface-container-high: "#1D2027"
  on-surface: "#F5F6F8"
  on-surface-variant: "#9499A6"
  outline: "#464A57"
  outline-variant: "#262932"
  qr-surface: "#FFFFFF"
  on-qr-surface: "#0D0E11"
  success: "#22C55E"
  on-success: "#002109"
  success-container: "#003915"
  on-success-container: "#6BFF8F"
  warning: "#F59E0B"
  on-warning: "#2A1700"
  warning-container: "#472A00"
  on-warning-container: "#FFB95F"
  error: "#EF4444"
  on-error: "#1C1C1C"
  error-container: "#68000A"
  on-error-container: "#FFB3AD"
  light:
    primary: "#4D6700"
    on-primary: "#FFFFFF"
    primary-container: "#C8FF3D"
    on-primary-container: "#577400"
    surface: "#F9F9FF"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F3F3FA"
    surface-container: "#EDEDF4"
    surface-container-high: "#E8E7EF"
    on-surface: "#1A1B21"
    on-surface-variant: "#434934"
    outline: "#747A62"
    outline-variant: "#C3C9AE"
    qr-surface: "#FFFFFF"
    on-qr-surface: "#0D0E11"
    success: "#006E2F"
    on-success: "#FFFFFF"
    success-container: "#6BFF8F"
    on-success-container: "#002109"
    warning: "#855300"
    on-warning: "#FFFFFF"
    warning-container: "#FFDDB8"
    on-warning-container: "#2A1700"
    error: "#B91A24"
    on-error: "#FFFFFF"
    error-container: "#FFDAD7"
    on-error-container: "#930013"
```

## Typography

Editorial modern sans-serif pairing: **Wix Madefor Display** for sharp architectural headings, **Instrument Sans** for clean high-legibility UI copy, and **Spline Sans Mono** with strict `tabular-nums` for live ticking clocks, countdown timers, and session quotas.

```yaml
typography:
  display-lg:
    fontFamily: "Wix Madefor Display"
    fontSize: 40px
    fontWeight: 700
    lineHeight: 48px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Wix Madefor Display"
    fontSize: 32px
    fontWeight: 700
    lineHeight: 38px
    letterSpacing: -0.5px
  headline-lg:
    fontFamily: "Wix Madefor Display"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.3px
  headline-md:
    fontFamily: "Wix Madefor Display"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.2px
  headline-sm:
    fontFamily: "Wix Madefor Display"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: -0.1px
  title-lg:
    fontFamily: "Instrument Sans"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Instrument Sans"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  title-sm:
    fontFamily: "Instrument Sans"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Instrument Sans"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Instrument Sans"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Instrument Sans"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 16px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Instrument Sans"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 18px
    letterSpacing: 0.1px
  label-md:
    fontFamily: "Instrument Sans"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.2px
  label-sm:
    fontFamily: "Instrument Sans"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.3px
  mono-lg:
    fontFamily: "Spline Sans Mono"
    fontSize: 28px
    fontWeight: 600
    lineHeight: 34px
    letterSpacing: -0.5px
    fontFeature: "tnum"
  mono-md:
    fontFamily: "Spline Sans Mono"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
    fontFeature: "tnum"
  mono-sm:
    fontFamily: "Spline Sans Mono"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.2px
    fontFeature: "tnum"
```

## Layout & Spacing

Mobile-first single-column layout (`390px` viewport) with generous `20px` horizontal page margins and `16px` vertical rhythm between cards. All touch targets meet or exceed `44px` height, with primary actions anchored in the lower thumb zone.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 32px
  page-margin: 20px
```

## Elevation & Depth

Elevation is expressed through tonal surface stepping (`#0D0E11` → `#16181D` → `#1D2027`) paired with crisp `1px` `outline-variant` (`#262932`) hairline borders. Drop shadows and generic gradients are avoided so surfaces feel machined and architectural.

## Shapes

Controlled, modern corner radii: `16px` (`lg`) for primary cards and QR containers, `12px` (`md`) for buttons and inner tiles, `9999px` (`full`) for status pills, filter chips, and avatars.

```yaml
rounded:
  sm: 6px
  DEFAULT: 10px
  md: 12px
  lg: 16px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

Crisp, mechanical feedback. Interactive taps respond in `120ms`, modal sheets enter with a decelerating `240ms` curve, and only the live anti-screenshot indicator dot pulses continuously to signal real-time token validity.

```yaml
motion:
  state-change:
    duration: 120ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 240ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 160ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

Concise, direct, and grounded. Use realistic Indonesian/international studio names (e.g., Raka, Coach Nadia, Studio B, WIB timezone), sentence case for labels, verb-led CTAs ("Open QR Check-In", "Generate New Code", "Book"), and strict `tabular-nums` for all clocks, countdowns, and session counts.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Chip** → `@components/chip.html` — `chip-action`, `chip-input`, `chip-with-icon`
- **Tabs** → `@components/tabs.html` — `tabs-horizontal`, `tabs-with-icon`
