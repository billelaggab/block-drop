# 📐 Project Architecture — Block Drop v2

## 1) Core Principle

**4 independent layers, one-way dependency:**

```
Flutter UI Widgets → Riverpod (State) → GameCore (Pure Dart)
                                           ↓
                                    Flame Components (Canvas rendering)
```

Each layer can be tested independently. Core = 100% pure Dart. Flame = renderer only.

## 2) File Structure

```
lib/
├── main.dart                    # Bootstrap: providers + DI
├── app/                         # MaterialApp, theme tokens, RTL setup
│   ├── app.dart                 # App definition + routes
│   └── app_theme.dart           # ThemeData dark-first
├── core/                        # ✅ does not import flutter or flame
│   ├── models/
│   │   ├── cell.dart            # class Cell { row, col, color }
│   │   ├── piece_type.dart      # enum Tetromino: I, J, L, O, S, T, Z
│   │   └── rotation_state.dart  # Rotation enum: HORIZONTAL, VERTICAL...
│   ├── board/
│   │   ├── game_board.dart      # ← heart of game logic
│   │   └── board_grid.dart      # Grid helper (size, bounds)
│   ├── bag/
│   │   └── seven_bag.dart       # Random Bag seeded for testing
│   ├── scoring/
│   │   └── scoring_engine.dart  # Lines → score with multipliers & combos
│   └── state/
│       └── game_state_machine.dart # Playing | Cleared | GameOver | Paused
├── game/                        # 🎮 Flame layer
│   ├── block_game.dart          # FlameGame → provides root
│   ├── components/
│   │   ├── board_component.dart    # FlameComponent – grid background
│   │   ├── piece_component.dart    # FlameComponent – current falling piece
│   │   ├── ghost_component.dart    # Ghost line preview
│   │   ├── cleared_line_burst.dart # Particle effect on clear
│   │   └── next_piece_view.dart    # Mini preview in HUD
│   ├── effects/
│   │   └── screen_shake_effect.dart # Lightweight shake
│   └── input/
│       └── touch_input.dart         # Tap/swipe/double-tap processor
├── ui/
│   ├── screens/
│   │   ├── home_screen.dart         # Main menu + quick-play + settings
│   │   ├── game_over_screen.dart    # Score + stats + replay buttons
│   │   └── settings_screen.dart     # Sound/music/haptics toggles
│   ├── widgets/                     # Shared UI components
│   │   ├── stat_card.dart
│   │   ├── hold_slot.dart
│   │   ├── difficulty_pills.dart
│   │   └── haptic_feedback_hint.dart
│   └── design/
│       ├── tokens.dart              # Colors, typography, spacing
│       └── motion.dart              # Curves + durations
├── services/                      # Persistent state + external deps
│   ├── settings_repo.dart         # shared_preferences → GameSettings
│   ├── score_repo.dart            # shared_preferences → High scores per mode
│   ├── audio_service.dart         # audioplayers wrapper
│   ├── haptics_service.dart       # flutter_vibrate + device_info_plus platform checks
│   └── session_tracker.dart       # Lightweight metrics
└── widgets/preview/               # Standalone mini-board for non-game contexts
    └── mini_board_preview.dart

test/
├── core/                          # Pure tests: no flutter import
│   ├── game_board_test.dart       # Movement, collision, placement
│   ├── seven_bag_test.dart        # Distribution + seed reproducibility
│   ├── scoring_engine_test.dart   # Line clears, combos, level multipliers
│   └── game_state_machine_test.dart # Transitions, boundaries
├── game/                          # Flame integration tests
│   └── touch_input_test.dart      # Tap=rotate, swipe=move, double tap=hard drop
├── ui/                            # Widget tests (not full e2e yet)
│   └── home_screen_test.dart
└── services/
    └── settings_repo_test.dart
```

## 3) Import Rules (Dependency Inversion)

| Layer | May Import | Must Not Import |
|-------|-----------|-----------------|
| `core/` | nothing else | **Nothing else** — pure Dart only |
| `game/` | `core/*` | Do not import `ui/`, `app/`, or `services/` |
| `ui/` | `core/*`, `game/*`, `services/*` | Do not modify `core/` directly |
| `services/` | nothing from app | Do not depend on `game/` or `ui/` |

**Verification:** `flutter analyze` must return no errors (warnings allowed but minimal).

## 4) Data Flow

```
[User Touch]
    → TouchInput.tap/swipe()
    → BlockGame.handleTouch()
    → GameBoard.tryMove() / tryRotate() [Pure]
    → Board changes
    → emit(new GameState) [Riverpod]
    → Flame components render new state
    → AudioService.play('rotate') [optional]
    → Haptics.trigger(type) [optional]
```

- State is immutable via Riverpod Provider
- Core methods take `GameState` and return `new GameState` — side-effect free
- Flame does not modify game logic; it only renders

## 5) Testing

- **Unit Tests:** Every function in `core/` without any mocks
- **Flame Integration:** `touch_input` tests with `flame_test`
- **CI:** GitHub Actions (`analyze` + `test`) on every push/PR
