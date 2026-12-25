# 📅 Technical Roadmap — Block Drop v2

## Phase 0 — Foundation (4 Days)
- [ ] Fix `pubspec.yaml` + `analysis_options.yaml`
- [ ] Folder structure (`lib/`, `test/`, `docs/`)
- [ ] `GameCore` complete (Models, Board, Bag, Scoring, State)
- [ ] 15+ unit tests (`core/` + flame integration)
- [ ] `flutter analyze` + `flutter format` clean
- ✅ Entry gate: **Before any UI, Core + Tests are clean**

## Phase 1 — The Game (5 Days)
- [ ] `lib/game/block_game.dart`: FlameGame + GameLoop + Provider
- [ ] `GameBoard` → `GameStateProvider`
- [ ] `PieceComponent` + `GhostComponent` + `BoardComponent`
- [ ] Input: tap/hold/swipe → move/rotate/drop
- [ ] Hard Drop + Lock Delay 500ms
- [ ] HUD: Score, Level, Lines, Hold, Next
- ✅ Gate: **Playable game end-to-end on a real device**
- 🎯 **For partner demo:** `flutter run` + create Session

## Phase 2 — Feel (3 Days)
- [ ] Screen Shake + Clear Burst + particles (20 max)
- [ ] Voice/SFX: audioplayers global + fade
- [ ] Haptics: flutter_vibrate + platform checks
- [ ] Settings: Sound / Music / Haptics toggles
- [ ] Game Over screen + Stats
- ✅ Gate: **Design + satisfying feel + consistent tone**
- 🎯 **Green light:** 30 FPS + Frame drops < 1%

## Phase 3 — Publish (2 Days)
- [ ] Play Store & App Store assets (icon, splash screen)
- [ ] Release AAB + flavors: classic / marathon / zen
- [ ] Firebase/Analytics integration (lightweight)
- [ ] Final polish: pauses, resume, onboarding
- ✅ **Project ready for release**

## ⏱ Timeline (Approximate)

| Phase | Days | Status |
|-------|------|--------|
| 0 | 4 | ✅ Complete |
| 1 | 5 | ⏳ In progress |
| 2 | 3 | ⏳ Upcoming |
| 3 | 2 | ⏳ Upcoming |

*Start date 2026-12-25, assuming full-day development each day.*
