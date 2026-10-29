---
name: Bank Provita Design System
colors:
  surface: '#faf8ff'
  surface-dim: '#d2d9f4'
  surface-bright: '#faf8ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f3ff'
  surface-container: '#eaedff'
  surface-container-high: '#e2e7ff'
  surface-container-highest: '#dae2fd'
  on-surface: '#131b2e'
  on-surface-variant: '#3e4947'
  inverse-surface: '#283044'
  inverse-on-surface: '#eef0ff'
  outline: '#6e7977'
  outline-variant: '#bdc9c6'
  surface-tint: '#006a63'
  primary: '#005c55'
  on-primary: '#ffffff'
  primary-container: '#0f766e'
  on-primary-container: '#a3faef'
  inverse-primary: '#80d5cb'
  secondary: '#006c49'
  on-secondary: '#ffffff'
  secondary-container: '#6cf8bb'
  on-secondary-container: '#00714d'
  tertiary: '#735c00'
  on-tertiary: '#ffffff'
  tertiary-container: '#cea700'
  on-tertiary-container: '#4e3e00'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#9cf2e8'
  primary-fixed-dim: '#80d5cb'
  on-primary-fixed: '#00201d'
  on-primary-fixed-variant: '#00504a'
  secondary-fixed: '#6ffbbe'
  secondary-fixed-dim: '#4edea3'
  on-secondary-fixed: '#002113'
  on-secondary-fixed-variant: '#005236'
  tertiary-fixed: '#ffe083'
  tertiary-fixed-dim: '#eec200'
  on-tertiary-fixed: '#231b00'
  on-tertiary-fixed-variant: '#574500'
  background: '#faf8ff'
  on-background: '#131b2e'
  surface-variant: '#dae2fd'
typography:
  display-balance:
    fontFamily: Plus Jakarta Sans
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.015em
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
    letterSpacing: -0.01em
  title-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 24px
    letterSpacing: 0em
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
    letterSpacing: 0em
  body-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
    letterSpacing: 0.01em
  label-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 13px
    fontWeight: '600'
    lineHeight: 18px
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 11px
    fontWeight: '600'
    lineHeight: 14px
    letterSpacing: 0.02em
  numeric-keypad:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: 0em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  gutter: 0.75rem
  margin: 1rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 1rem
  space-lg: 1.5rem
  space-xl: 2rem
---

## Brand & Style

This design system powers the mobile banking experience for SMK Negeri 2 Semarang, serving vocational high school students, teachers, and administrative staff. It balances institutional trust and financial discipline with a welcoming, energetic, and accessible interface tailored to young digital natives and educators.

The visual style blends **Modern FinTech Minimalism** with **Tactile Warmth**. It eschews sterile corporate banking patterns in favor of optimistic teal and emerald tones, soft rounded containers, tactile action triggers, and approachable micro-copy in natural, friendly Bahasa Indonesia. The user interface must instill confidence in first-time young savers while ensuring fast, frictionless routine operations (SPP payments, canteen QRIS scanning, allowance transfers, and academic savings tracking).

## Colors

The palette is engineered around clarity, vitality, and institutional security:

- **Primary (`#0F766E`)**: Deep Teal anchors core brand surfaces, top appraisal headers, primary call-to-action buttons, and active bottom navigation indicators. Paired with **Dark Teal (`#115E59`)** for pressed states and contrast gradients, and **Light Teal (`#CCFBF1`)** for soft container highlights and badge backgrounds.
- **Secondary (`#10B981`)**: Emerald Green signifies successful transactions, positive cashflow, and active balances. Backed by **Dark Emerald (`#047857`)** for readable text labels on tinted badges.
- **Accent (`#FACC15`)**: Warm Gold/Yellow paired with **Amber (`#F59E0B`)** for student achievements, point rewards, special campus notices, and promotional tags.
- **Surfaces**: Canvas relies on **Slate 50 (`#F8FAFC`)**, with elevated cards on **Pure White (`#FFFFFF`)** and secondary module wells on **Slate 100 (`#F1F5F9`)**.
- **Typography & Strokes**: High-contrast readability using **Slate 900 (`#0F172A`)** for titles and balances, **Slate 600 (`#475569`)** for body text and metadata, and **Slate 400 (`#94A3B8`)** for muted placeholders and inactive icons. Border rules utilize `rgba(15, 23, 42, 0.06)`.
- **System States**: Error and negative balance flows employ **Danger Red (`#EF4444`)**, while operational conformations use Secondary Emerald.

## Typography

The typography leverages **Plus Jakarta Sans** across all roles to ensure geometric balance, open letterforms, and high legibility on compact mobile screens.

Numeric figures displaying financial values, account balances, and keypad inputs must enforce CSS `font-variant-numeric: tabular-nums lining-nums` to guarantee aligned decimal scanning across transactions (e.g., `Rp 1.250.000`). Display titles use tighter negative tracking to maintain punchiness, while labels below 13px employ slight positive tracking for scannability under direct daylight conditions.

## Layout & Spacing

The interface is structured for a 390x844 mobile viewport using an 8pt spatial grid rhythm (with 4pt micro-steps for tight component padding).

- **Screen Margins**: Uniform 16px (`1rem`) outer lateral margins preserve thumb reach while maximizing content density.
- **Section Rhythm**: A 24px (`1.5rem`) vertical separation divides logical modules (e.g., Saldo Card, Quick Actions Menu, Mutasi Rekening list).
- **Safe Areas**: Strict observance of iOS home indicators (34px bottom padding inset) and status bars (47px top padding inset). The bottom bar floats or anchors with sufficient elevation to avoid edge clipping.

## Elevation & Depth

Visual hierarchy uses **Tinted Ambient Shadows** combined with crisp hairline borders, avoiding heavy opaque drop shadows:

- **Level 0 (Flat)**: Background canvas (`#F8FAFC`) and input text wells (`#F1F5F9`) sit flush without drop shadows.
- **Level 1 (Card & List Item)**: Surface cards (`#FFFFFF`) carry `box-shadow: 0 4px 16px -2px rgba(15, 23, 42, 0.05), 0 2px 6px -1px rgba(15, 23, 42, 0.03)` with a hairline boundary `1px solid rgba(15, 23, 42, 0.05)`.
- **Level 2 (Floating Action & QRIS Trigger)**: The central raised QRIS button and active floating action controls carry an enriched teal shadow: `box-shadow: 0 8px 20px -4px rgba(15, 118, 110, 0.35)`.
- **Level 3 (Modal Bottom Sheets)**: Overlaid bottom sheets utilize an ambient scrim `rgba(15, 23, 42, 0.45)` paired with a soft upper shadow: `box-shadow: 0 -8px 24px -4px rgba(15, 23, 42, 0.12)`.

## Shapes

The interface embraces organic, accessible rounded forms:

- **Main Balance & Content Cards**: 16px radius (`rounded-2xl`) creates friendly, structured surfaces.
- **Buttons & Input Fields**: 12px to 14px radius (`rounded-xl`) provides confident touch targets.
- **Badges, Tags, & Avatar Insets**: Full pill radius (`rounded-full`) for status indicators and micro-tags.
- **Bottom Navigation Center QRIS**: 56px circular action trigger (`rounded-full`) floating above the bar cradle.

## Components

### 1. Saldo & Account Hero Card
- Gradient fill running from Deep Teal (`#0F766E`) to Dark Teal (`#115E59`) at 135 degrees.
- Balance displayed using `display-balance` in Pure White, accompanied by an toggle eye icon ("Lihat Saldo") and SMKN 2 Semarang student/teacher identifier badge.
- Secondary balance split: "Tabungan Utama" and "Simpanan Siswa/SPP" chips with semi-transparent white fills (`rgba(255, 255, 255, 0.15)`).

### 2. Buttons & Actions
- **Primary Button**: Solid Deep Teal background, white label, 48px height, 12px border radius. Pressed state shifts to Dark Teal (`#115E59`).
- **Secondary Button**: Light Teal (`#CCFBF1`) background with Deep Teal text.
- **Quick Action Grid**: 4-column round icon containers (48x48px) with subtle tinted backgrounds (e.g., Transfer, Bayar SPP, Top Up Kantin, Riwayat).

### 3. Bottom Navigation Bar
- 5-slot persistent navigation: **Beranda**, **Mutasi**, **QRIS (Center Prominent)**, **Tabungan**, and **Akun**.
- The center QRIS trigger is a raised 56x56px circular button floating -18px above the nav bar edge, tinted in Deep Teal with an emerald ring and white icon.
- Inactive items use Slate 400; active tab utilizes Deep Teal with a 4px dot below the label.

### 4. PIN Dots & Virtual Keypad
- **PIN Indicator**: 6 circular dots (14px diameter). Unfilled uses Slate 200; filled smoothly transitions to Deep Teal with a spring scale pulse. Error transitions to Danger Red with lateral haptic shake.
- **Virtual Numeric Keypad**: 3x4 grid with tactile 64px rounded cells, displaying large digits and subtle sub-alphabetic hints. Haptic feedback on tap with rapid Slate 100 active state feedback.

### 5. Transaction List (Mutasi Rekening)
- Grouped by date ("Hari ini", "Kemarin", "12 Okt 2024").
- Leading circular transaction category icon (Green arrow pointing down-left for income/allowance, red arrow pointing up-right for canteen/payment).
- Primary title in Slate 900 (`title-sm`), subtitle timestamp and transaction reference in Slate 400 (`body-sm`).
- Right-aligned amount formatted with tabular lining: incoming `+Rp 50.000` (Emerald Green) or outgoing `-Rp 15.000` (Slate 900).

### 6. Bottom Sheet Dialogs
- Top dragged handle pill (36x4px, Slate 300) centered at 8px from sheet top.
- 24px top border radius with White background. Used for payment confirmations, receipt details, and quick filter selectors.