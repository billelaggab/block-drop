# 🗒️ Design Decisions (ADRs) — Block Drop v2

## ADR-001: Go Dark-Only

**Decision:** The app runs in Dark Mode only. No Light Mode.

**Rationale:**
- Lock-focus nights playstyle → dark is natural.
- Flutter dark theme is Native + Easy; light adds dev cost.
- Battery slightly better on AMOLED/OLED.
- Game identity stronger when it’s moody.

**Reversal:** If Light Mode is requested later — add it as a Feature Flag, not a full theme.

---

## ADR-002: Pure Dart Core + Riverpod + Flame Rendering

**Decision:** `core/` is written 100% pure Dart. UI (Riverpod + Flame) on top of it.

**Rationale:**
- Easy testing without Flutter.
- Separation of logic from rendering (reason most games "stutter").
- Flame = Rendering only (Canvas). Our logic doesn't need Flame API.

**Reversal:** We'd regret separating logic later.

---

## ADR-003: Flame = Rendering Only

**Decision:** Flame is responsible for `Canvas` + `GameLoop` + `Components` (rendering). It does not touch `GameBoard` or `Scoring`.

**Rationale:**
- Flame game loop we trust + gestures.
- Riverpod handles state transitions.
- Core methods pure → testable instantly.

**Reversal:** N/A (decision locked).

---

## ADR-004: Three Modes from Day 1

**Decision:** Classic + Marathon + Zen (3 Modes). Classic = default mode, Marathon = "Clear 150 lines" goal, Zen = Play Forever (no Game Over).

**Rationale:**
- Marathon adds depth (long-term sessions).
- Zen broadens audience (Casual + relaxed).
- Classic is the foundation (easy to evaluate).

**Reversal:** Single mode (Classic only). We'd regret it when Marathon features are requested.

---

## ADR-005: No Web Platform

**Decision:** `pubspec.yaml` does not include `web`. `flutter create` chose `android,ios` only.

**Rationale:**
- 100% focus on mobile.
- Fewer implementation concerns.
- No WebKit weirdness + canvas limitations.

**Reversal:** If we regret it — add `--platforms=android,ios,web` later.

---

## ADR-006: 7-Bag Seeded Randomizer

**Decision:** `SevenBag(seed)` for reproducibility + fairness. seed = Fixed int for test seeding.

**Rationale:**
- Against cheating + predictability.
- Tests validate piece distribution.
- Player feels fairness.

**Reversal:** `Random.randomInt`. We'd regret difficulty debugging distributions.

---

## ADR-007: 500ms Lock Delay + Reset on Move/Rotate

**Decision:** 500ms lock delay reset on every successful move. Hard Drop cancels delay immediately.

**Rationale:**
- Prevents "piece locks instantly while sliding".
- Feels fair for beginners + veterans.
- Togglable from settings.

**Reversal:** 700ms lock. Felt too slow in alpha.

---

## ADR-008: Particle Effects ≤ 20 per Clear

**Decision:** `ScreenClearBurst` maximum 20 particles. `ScreenShake` 4× in 4ms intervals.

**Rationale:**
- Performance guard (older iOS devices).
- Visible but not heavy.
- Aesthetic hook.

**Reversal:** Unlimited particles. Causing FPS drops on low-end Android.

---

## ADR-009: Haptics Default-On + Off Toggle

**Decision:** Haptics Default-On (enabled) for: Move / Rotate / Lock / Clear / Hard Drop / Combo. Toggle in settings.

**Rationale:**
- Tactile interaction doubles "game feel".
- Players who hate vibration → toggle.
- Haptic feedback per event type strengthens feedback loop.

**Reversal:** Default-Off. Users miss the "weight" of moves.

---

## ADR-010: Rubik Font (Arabic + Latin)

**Decision:** `Rubik` (Bold + Regular) for titles and text. `GoogleSans` / Noto Naskh Arabic optional if needed later.

**Rationale:**
- Arabic + Latin support included.
- Distinct letter shapes.
- Good size/weight hierarchy.

**Reversal:** Helvetica / system font. Weak Arabic rendering.

---

## ADR-011: SharedPreferences for State (No SQLite/Hive)

**Decision:** `shared_preferences` for GameSettings, High Scores. SQLite/Hive = Overkill for session-only data.

**Rationale:**
- Size + Complexity: ~0.5MB vs 5–10MB.
- Session data = Volatile + lost-on-clear OK.
- Simpler API = fewer bugs.

**Reversal:** Hive or SQLite. Init cost = Too much for 1 app.

---

## ADR-012: Audio via audioplayers, Single Global Instance

**Decision:** `audioplayers` global singleton (`AudioService`). 8–10 SFX OGG files. Music loop = background.

**Rationale:**
- No Flame audio (too heavy + hard to control globally).
- AppLifecycleState aware → pause music on background.
- Volume control independent from game.

**Reversal:** `Flame audio`. Heard issues with layering + lock delays.

---

## ADR-013: Input — Tap = Rotate, Swipe = Move, Down = Soft Drop, Double Tap = Hard Drop

**Decision:** Unified input mapping. Tap rotates clockwise. Swipe right/left moves. Swipe down accelerates. Double-tap = Hard Drop instant.

**Rationale:**
- Discoverable + intuitive.
- Double-tap hard drop provides "surprise factor".
- Works single-handed.

**Reversal:** Tap+hold = rotate after delay. Confusing in alpha tests.

---

## ADR-014: Arabic RTL Support from Layer 0

**Decision:** `MaterialApp` enforces `localizationsDelegates` RTL enabled. Arabic text directed from right ← left.

**Rationale:**
- Target audience expects Arabic.
- No extra lib needed — Flutter core.
- Font Rubik supports Arabic (Google Naskh optional later).

**Reversal:** English-only. Narrow market.

---

## ADR-015: Build AAB + 3 Flavors (Classic / Marathon / Zen)

**Decision:** `build.gradle.kts` defines 3 flavors + AAB generation. One APK flavor each.

**Rationale:**
- Store separation clean.
- Each flavor has minor UI diff (no score for Zen).
- Automatic version codes.

**Reversal:** Single release build. Harder to distinguish stats per mode.
