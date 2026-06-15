# MIDNIGHT CHANNEL
### A Persona 4 custom watch face for Apple Watch Series 11

---

## What it is

A fullscreen watchOS app that turns your Apple Watch into a Persona 4 UI panel.

- **Midnight Channel TV static** — canvas-rendered yellow-tinted noise that "tunes in" every wrist raise
- **Yu Narukami pixel sprite** — hand-coded 16×24px, idle breath animation, glasses glint every 28s, summon pose on hour change
- **P4 battle UI layout** — yellow header bar with arcana, massive time display, HP/SP stat bars at the bottom
- **HKWorkoutSession foreground lock** — stays on screen like Clockology does, using a silent workout session
- **Always-On Display** — dims to a ghost image when wrist is down, no battery waste

---

## Prerequisites

Same stack as boahaus-ios:

- Xcode 26+ installed
- XcodeGen: `brew install xcodegen`
- xcbeautify (optional, for clean build logs): `brew install xcbeautify`
- iPhone 17 Pro Max connected via USB, unlocked, Developer Mode on
- Apple Watch Series 11 paired to the iPhone

---

## Setup

```bash
# 1. Generate the Xcode project
xcodegen generate --spec project.yml

# 2. Open in Xcode to verify / preview
open MidnightChannel.xcodeproj

# 3. Deploy to your iPhone (watch app syncs automatically via Bluetooth)
./scripts/deploy.sh
```

---

## One-time watch setup (do this after first install)

On your Apple Watch:
**Settings → General → Return to Clock → Midnight Channel**

This makes the watch always return to the app on wrist raise instead of the stock watch face.

---

## Persona 4 Assets (add these to upgrade the font)

The default build uses SF Rounded (system font) which is close to P4's style. To use the actual P4-style font:

1. Download **"Skip"** (Fontworks) — P4's dialogue font
2. Or use **"Rajdhani Bold"** (free Google Fonts) — very close to the P4 UI numbers
3. Drop the `.ttf`/`.otf` into `MidnightChannelWatch/Resources/`
4. Add the filename to `INFOPLIST_KEY_UIAppFonts` in `project.yml`
5. Update `P4Font` in `DesignSystem.swift` to use the custom font name

### Yu Narukami pixel art upgrade

The sprite is currently hand-coded pixel-by-pixel in `YuSprite.swift`.
To replace it with real pixel art:

1. Export a **16×24px** or **32×48px** PNG sprite sheet (4 frames: idleA, idleB, summon, glint)
2. Add it to `MidnightChannelWatch/Resources/Assets.xcassets/`
3. Replace the `Canvas` drawing in `YuSpriteView` with `Image("yu_sprite")` + frame offset logic

---

## File Map

```
apple-watch-custom-face/
├── project.yml                          — XcodeGen config (source of truth)
├── MidnightChannel/                     — iOS companion app (minimal shell)
│   ├── MidnightChannelApp.swift
│   └── CompanionView.swift
├── MidnightChannelWatch/
│   ├── MidnightChannelWatch.entitlements
│   ├── Sources/
│   │   ├── MidnightChannelApp.swift     — @main entry, starts workout session
│   │   ├── WatchFaceView.swift          — main UI: header, time, Yu, footer
│   │   ├── DesignSystem.swift           — P4 colors, fonts, layout constants
│   │   ├── StaticNoiseView.swift        — Midnight Channel TV static + tune-in
│   │   ├── YuSprite.swift               — pixel sprite engine + animations
│   │   └── WorkoutManager.swift         — HKWorkoutSession foreground lock
│   └── Resources/
│       └── Assets.xcassets/
└── scripts/
    └── deploy.sh                        — build + install to Osmar's iPhone
```

---

## Known limitations (same as Clockology)

- Pressing the Digital Crown exits the app — tap to reopen
- Notifications may briefly interrupt — dismiss fast and it returns
- App re-signs every 7 days (free dev account) — rerun `./scripts/deploy.sh`

---

## Design credits

Persona 4 / Persona 4 Golden © Atlus / SEGA. This is a fan project, not affiliated with Atlus.
