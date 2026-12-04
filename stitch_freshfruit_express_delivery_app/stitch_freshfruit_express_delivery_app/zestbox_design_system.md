---
name: "ZestBox"
description: "A fresh, vibrant, and clean design system for quick-commerce fruit box delivery, pairing crisp orchard whites with deep botanical greens and sun-ripened citrus accents."
---

## Overview

ZestBox is a mobile-first quick-commerce fruit box delivery service built around immediacy, freshness, and visual clarity. The design system balances a **Clean Minimalist** canvas—generous whitespace and crisp, sunlit photography—with **Vibrant Botanical** accents that evoke just-picked produce. Every screen prioritizes scannability and speed: shoppers can browse curated fruit box categories at a glance, inspect exact box contents and real-time delivery ETAs, and complete checkout in seconds.

## Colors

The palette is anchored in a deep **Orchard Green** primary for trust, freshness, and primary actions, paired with a sun-ripened **Tangerine Zest** secondary for express delivery badges, urgency cues, and promotional highlights. A **Dragonfruit Berry** tertiary accent adds vibrancy to exotic and vitamin-rich categories. Surfaces remain bright and airy in light mode (`#F6FBF2` and `#FFFFFF`) so colorful fruit photography pops naturally.

```yaml
colors:
  light:
    primary: "#00652C"
    on-primary: "#FFFFFF"
    primary-container: "#15803D"
    on-primary-container: "#D3FFD5"
    secondary: "#A73A00"
    on-secondary: "#FFFFFF"
    secondary-container: "#FD651E"
    on-secondary-container: "#571A00"
    tertiary: "#97344A"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#B64C62"
    on-tertiary-container: "#FFF1F1"
    error: "#BA1A1A"
    on-error: "#FFFFFF"
    error-container: "#FFDAD6"
    on-error-container: "#93000A"
    background: "#F6FBF2"
    on-background: "#181D17"
    surface: "#F6FBF2"
    surface-dim: "#D6DCD3"
    surface-bright: "#F6FBF2"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F0F5EC"
    surface-container: "#EAEFE6"
    surface-container-high: "#E4EAE1"
    surface-container-highest: "#DFE4DB"
    on-surface: "#181D17"
    surface-variant: "#DAE6D7"
    on-surface-variant: "#3F493F"
    outline: "#6F7A6E"
    outline-variant: "#BECABC"
    inverse-surface: "#2C322C"
    inverse-on-surface: "#EDF2E9"
    inverse-primary: "#79DB8D"
  dark:
    primary: "#79DB8D"
    on-primary: "#003916"
    primary-container: "#15803D"
    on-primary-container: "#D3FFD5"
    secondary: "#FFB599"
    on-secondary: "#5A1C00"
    secondary-container: "#F66018"
    on-secondary-container: "#320C00"
    tertiary: "#FFB2BD"
    on-tertiary: "#630A25"
    tertiary-container: "#B64C62"
    on-tertiary-container: "#FFF1F1"
    error: "#FFB4AB"
    on-error: "#690005"
    error-container: "#93000A"
    on-error-container: "#FFDAD6"
    background: "#0F1510"
    on-background: "#DFE4DB"
    surface: "#0F1510"
    surface-dim: "#0F1510"
    surface-bright: "#353B34"
    surface-container-lowest: "#0A0F0A"
    surface-container-low: "#181D17"
    surface-container: "#1B211B"
    surface-container-high: "#262B26"
    surface-container-highest: "#313630"
    on-surface: "#DFE4DB"
    surface-variant: "#3F493F"
    on-surface-variant: "#BECABC"
    outline: "#889487"
    outline-variant: "#3F493F"
    inverse-surface: "#DFE4DB"
    inverse-on-surface: "#2C322C"
    inverse-primary: "#006D30"
```

## Typography

ZestBox pairs **Instrument Serif** for expressive editorial display headings with **Instrument Sans** for clean, highly legible UI titles, product descriptions, and action labels. **Spline Sans Mono** is used for delivery countdowns, weights, and tabular pricing so numbers align effortlessly.

```yaml
typography:
  display-lg:
    fontFamily: "Instrument Serif"
    fontSize: 40px
    fontWeight: 400
    lineHeight: 44px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Instrument Serif"
    fontSize: 32px
    fontWeight: 400
    lineHeight: 36px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Instrument Serif"
    fontSize: 34px
    fontWeight: 400
    lineHeight: 40px
    letterSpacing: -0.25px
  headline-lg-mobile:
    fontFamily: "Instrument Serif"
    fontSize: 28px
    fontWeight: 400
    lineHeight: 32px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Instrument Sans"
    fontSize: 22px
    fontWeight: 700
    lineHeight: 28px
    letterSpacing: -0.2px
  title-lg:
    fontFamily: "Instrument Sans"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: -0.1px
  title-md:
    fontFamily: "Instrument Sans"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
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
  label-lg:
    fontFamily: "Instrument Sans"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-md:
    fontFamily: "Instrument Sans"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.2px
  label-sm:
    fontFamily: "Instrument Sans"
    fontSize: 11px
    fontWeight: 600
    lineHeight: 14px
    letterSpacing: 0.3px
  mono-md:
    fontFamily: "Spline Sans Mono"
    fontSize: 13px
    fontWeight: 600
    lineHeight: 18px
    letterSpacing: 0px
```

## Layout & Spacing

Mobile screens use a **Fluid Grid** within a 390px-wide mobile canvas with `16px` horizontal page margins and `12px`–`16px` grid gutters. A strict `4px` / `8px` spacing scale keeps cards, category chips, and sticky checkout bars aligned. Content is grouped with generous whitespace and clear vertical rhythm (`24px` between major sections) rather than heavy dividers.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 28px
  page-margin: 16px
```

## Elevation & Depth

Hierarchy relies on **Tonal Layers** paired with **Subtle Low-Contrast Outlines** (`outline-variant` at low opacity) rather than heavy drop shadows. Product cards sit on `surface-container-lowest` (`#FFFFFF`) against a `surface` (`#F6FBF2`) canvas, creating a crisp, sunlit lift. Sticky bottom action bars and floating cart pills use soft, diffused ambient shadows (`0 8px 24px rgba(0, 101, 44, 0.10)`) to separate cleanly from scrolling content.

## Shapes

Shapes are friendly, organic, and tactile. Cards and image containers use generous rounded corners (`16px`–`24px`), while interactive buttons, category pills, and search bars use full pill radii (`9999px`) for an approachable, modern mobile feel. Nested badges inside cards step down in radius (`8px`–`12px`) to stay visually concentric.

```yaml
rounded:
  sm: 8px
  DEFAULT: 12px
  md: 16px
  lg: 20px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

Motion is crisp, snappy, and responsive to reinforce quick-commerce speed. Tap feedback on buttons, category chips, and quantity steppers resolves in `100ms` (`ease-out`), while bottom sheets and cart drawers enter smoothly in `240ms`. Nothing loops or bounces unnecessarily.

```yaml
motion:
  state-change:
    duration: 100ms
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

- **Tone of voice:** Crisp, appetizing, and upbeat—never wordy. Focus on freshness, origin, and delivery speed ("Picked at dawn. At your door in 12 mins.").
- **Capitalisation:** Sentence case for product descriptions, helper text, and badges; Title Case for fruit box names and category titles.
- **Button and action labels:** Action-oriented verb phrases with clear outcomes ("Add to Box", "Pay $24.50 Now", "12 min Express").
- **Numbers & units:** Always include exact weights (`1.2 kg`, `450 g`), piece counts (`6 pieces`), and tabular-aligned prices (`$18.00`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Chip** → `@components/chip.html` — `chip-action`, `chip-input`, `chip-with-icon`
- **Stepper** → `@components/stepper.html` — `stepper-standard`, `stepper-invalid`
