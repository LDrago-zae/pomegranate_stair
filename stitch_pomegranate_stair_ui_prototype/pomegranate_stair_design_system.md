---
name: "Pomegranate Stair"
description: "Sunlit toy underworld roguelike-platformer UI built from warm plaster, cracked clay tiles, and chunky ceramic knobs."
---

## Overview

Pomegranate Stair is a sunlit toy underworld: cracked clay, pomegranate seeds, laurel sprigs, and a warm hearth that is glad to see you. The interface feels like sculpted terracotta and painted plaster toys—tactile, grounded, and playful without ever tipping into grimdark iron, neon grids, or paper-and-ink stationery.

- **Audience:** Mobile action-roguelike players playing one-handed or two-thumb in 15–20 minute climbs on a 390×844 phone.
- **Design Style:** Tactile ceramic & plaster toycraft—roof-tile cards with a 22px radius and a soft clay bottom lip, chunky ceramic press-knobs that squish 2px on tap, and carved serif headings pressed into wet clay.
- **Theme Polarity:** Light mode only (warm plaster `#F6E7D4` ground with night clay `#2A211C` ink/outlines). Never use glassmorphism, backdrop blurs, purple gradients, dark metal frames, or torn paper.

## Colors

Every color comes directly from the sunlit underworld palette. Night clay (`#2A211C`) is used for primary text, Lumen's outline, and crisp tactile borders. Patron colors—Brand (`#E07A4C`), Gale (`#3EAEA0`), Grove (`#7BA85A`), and Dawn (`#C23B4A`)—identify boons, controls, and sockets at a glance.

```yaml
colors:
  plaster: "#F6E7D4"
  on-plaster: "#2A211C"
  plaster-warm: "#EFE0CE"
  on-plaster-warm: "#2A211C"
  plaster-bright: "#FEEFDB"
  on-plaster-bright: "#2A211C"
  plaster-lip: "#D2C4B2"
  terracotta: "#E07A4C"
  on-terracotta: "#2A211C"
  terracotta-deep: "#9A451B"
  on-terracotta-deep: "#FFFFFF"
  terracotta-tint: "#FFDBCD"
  pomegranate: "#C23B4A"
  on-pomegranate: "#FFFFFF"
  pomegranate-deep: "#8D1128"
  pomegranate-tint: "#FFDADA"
  sea-glass: "#3EAEA0"
  on-sea-glass: "#2A211C"
  sea-glass-deep: "#005048"
  on-sea-glass-deep: "#FFFFFF"
  sea-glass-tint: "#B4FFF2"
  laurel: "#7BA85A"
  on-laurel: "#2A211C"
  laurel-deep: "#3E6324"
  on-laurel-deep: "#FFFFFF"
  laurel-tint: "#E3F1D6"
  gold: "#E2B657"
  on-gold: "#2A211C"
  gold-deep: "#7A5908"
  gold-tint: "#FFF1CC"
  night-clay: "#2A211C"
  on-night-clay: "#F6E7D4"
  night-clay-muted: "#55433B"
  win-sky: "#F2C96B"
  on-win-sky: "#2A211C"
  surface: "#F6E7D4"
  on-surface: "#2A211C"
  primary: "#C23B4A"
  on-primary: "#FFFFFF"
  outline: "#B6A998"
```

## Typography

Titles use **Fraunces**, a friendly carved serif with soft, chubby letterforms like letters pressed into wet clay. UI copy and buttons use **Capriola**, a round grotesque with open counters for thumb-zone legibility. Tiny labels, room counters, and status tags use **Space Mono**, tracked and uppercase.

```yaml
typography:
  display-lg:
    fontFamily: "Fraunces"
    fontSize: 36px
    fontWeight: 700
    lineHeight: 40px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Fraunces"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Fraunces"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 30px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Fraunces"
    fontSize: 20px
    fontWeight: 700
    lineHeight: 26px
    letterSpacing: 0px
  title-md:
    fontFamily: "Capriola"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 22px
    letterSpacing: 0px
  body-md:
    fontFamily: "Capriola"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Capriola"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 18px
    letterSpacing: 0.2px
  label-mono:
    fontFamily: "Space Mono"
    fontSize: 12px
    fontWeight: 700
    lineHeight: 16px
    letterSpacing: 0.8px
  mono-sm:
    fontFamily: "Space Mono"
    fontSize: 12px
    fontWeight: 700
    lineHeight: 16px
    letterSpacing: 0.6px
```

## Layout & Spacing

Designed for a 390×844 phone viewport with a 9:41 status bar at top and clear home indicator clearance at bottom. All interactive tap targets are at least 48px (`48dp`) tall/wide. During a climb, the screen splits strictly into 12% top HUD, 56% side-view stage, and 32% bottom thumb-zone controls. Outside a climb, a bottom navigation bar (`House`, `Pegs`, `Almanac`) sits above the home indicator.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  page-margin: 16px
  tap-min: 48px
```

## Elevation & Depth

Depth is physical and ceramic, never blurred or neon. Cards and knobs sit on a solid **soft clay lip** (`box-shadow: 0 4px 0 #D2C4B2` or a darker shade of the button's own glaze) paired with a crisp `2px` Night Clay (`#2A211C`) outline on interactive toys and tablets. No drop-shadow blurs, no `backdrop-blur`, no glassmorphism.

## Shapes

Cards are roof-tile cards with a generous `22px` corner radius and a soft clay lip. Ceramic knobs use full pill (`9999px`) or `22px` squircle geometry so every control feels pleasant under a thumb.

```yaml
rounded:
  sm: 8px
  DEFAULT: 14px
  md: 18px
  tile: 22px
  lg: 22px
  full: 9999px
```

## Motion & Micro-interaction

Pressing any ceramic knob squishes it downward `2px` (`translateY(2px)`) while compressing its clay lip shadow, then bounces back in `140ms`. Boon tablets flip down like clay plaques. Door arches unseal with a playful vertical bounce.

```yaml
motion:
  knob-press:
    duration: 140ms
    delay: 0ms
    timingFunction: cubic-bezier(0.34, 1.56, 0.64, 1)
  tablet-flip:
    duration: 240ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0.8, 0.2, 1)
  arch-bounce:
    duration: 280ms
    delay: 0ms
    timingFunction: cubic-bezier(0.34, 1.56, 0.64, 1)
```

## Voice & Content Strategy

- **Tone:** Warm, plain-spoken, slightly cheeky toy-underworld hospitality. The hearth is glad to see you; even death feels like a tumble down a clay stair rather than a punishment.
- **Capitalisation:** Sentence case for headings, buttons, and boon descriptions. Uppercase tracked mono (`Space Mono`) for tiny labels, landing counters, and ash/spark tallies.
- **Forbidden Terms:** Never use "Darkness", "Pact of Punishment", "Level 1", "Zagreus", "Melinoë", "Godot", "Flutter", or any paper/ink/stamp/wax-seal metaphors.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Modal** → `@components/modal.html` — `modal-standard`, `modal-alert`, `modal-drawer`
- **Tabs** → `@components/tabs.html` — `tabs-horizontal`, `tabs-with-icon`
