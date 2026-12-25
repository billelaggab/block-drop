# 🎮 Game Design — Block Drop v2

## 1) Grid

- **Dimensions:** 10 columns × 20 visible rows + 2 hidden top rows (for spawning)
- **Cells:** `Cell(row: int, col: int, color: Color?)`
- **Bounds:** `0 ≤ col < 10`, `0 ≤ row < 20` — any piece touching `row >= 20` = Game Over

## 2) Pieces (Tetrominoes)

| Name | Shape | Color |
|------|-------|-------|
| I | Straight line | Cyan (#00BCD4) |
| J | Inverted L | Blue (#2196F3) |
| L | Normal L | Orange (#FF9800) |
| O | Square | Yellow (#FFEB3B) |
| S | Green zigzag | Green (#4CAF50) |
| T | T-shape | Purple (#9C27B0) |
| Z | Red zigzag | Red (#F44336) |

**Rotation:** Simplified SRS — 4 directions per piece (except O = 1). Wall kick: attempt ±1 cell left/right shift if rotation collides.

## 3) Distribution — 7-Bag Randomizer

```dart
class SevenBag {
  final Random _rng;
  List<Tetromino> _bag = [];

  Tetromino next() {
    if (_bag.isEmpty) _refill();
    return _bag.removeLast();
  }

  void _refill() {
    _bag = Tetromino.values.toList()..shuffle(_rng);
  }

  // For seeding (testing):
  SevenBag.seed(int seed) : _rng = Random(seed);
}
```

**Rationale:** Ensures all seven pieces appear before repeating — fair and player-friendly.

## 4) Lock Delay

- **Delay:** 500ms from ground contact
- **Reset:** Every successful move (move/rotate) resets the delay
- **Hard Drop:** Cancels delay — locks immediately
- **Max attempts:** 10 moves before forced lock (anti-infinite-lock)

## 5) Gravity Table (Speed by Level)

| Level | Delay (ms) |
|-------|------------|
| 1 | 800 |
| 2 | 750 |
| 3 | 700 |
| 4 | 650 |
| 5 | 600 |
| 6 | 550 |
| 7 | 500 |
| 8 | 450 |
| 9 | 400 |
| 10 | 350 |
| 11 | 300 |
| 12 | 250 |
| 13 | 200 |
| 14 | 150 |
| 15+ | 100 (cap) |

**Progression:** Every 10 lines cleared → level increases by 1.

## 6) Scoring

| Event | Base Points |
|-------|-------------|
| 1 line | 100 |
| 2 lines | 300 |
| 3 lines | 500 |
| 4 lines (Tetris) | 800 |
| Soft Drop (per cell) | 1 |
| Hard Drop (per cell) | 2 |

**Multiplier:** `finalScore = base × level`  
**Combo:** Each consecutive clear adds `+50 × comboCount × level`

## 7) Game Over Detection

```dart
bool isGameOver() {
  // When spawning a new piece: if it collides immediately = loss
  return !_board.canPlace(_currentPiece, spawnPosition);
}
```

**Experience:** Immediate overlay + save score + Game Over screen.

## 8) Game Modes

### Classic
- Speed increases with level
- Game Over when board is full
- Goal: Highest score

### Marathon
- Goal: Clear 150 lines as fast as possible
- Same rules as Classic
- Score: time + points

### Zen (No Loss)
- No Game Over
- Can manually clear bottom rows if board fills up
- Goal: Relaxation

## 9) Ghost Piece

- Drawn at the final landing position
- 40% transparent
- Updated on every horizontal move/rotation
- **Toggleable:** from settings (for beginners)

## 10) Hold Mechanic

- Hold button ← swap current piece with held piece
- **Limit:** Once per piece (cannot swap twice in a row)
- Swapping resets the lock delay

## 11) Input Mapping (Touch)

| Gesture | Effect |
|---------|--------|
| Single tap | Rotate (CW) |
| Horizontal swipe | Move right/left (repeat) |
| Short downward swipe | Soft Drop (temporary speed) |
| Strong downward swipe | Hard Drop instant |
| Continuous press on UI button | Repeat every 100ms |

## 12) Audio & Haptics

| Event | Sound | Haptics |
|-------|-------|---------|
| Move | Soft blip | No |
| Rotate | Higher blip | No |
| Lock | Thud | Impact light |
| Clear (1-3 lines) | Chime | Medium |
| Tetris (4 lines) | Fanfare | Heavy |
| Game Over | Low tone | Long buzz |
| Combo | Rising ping | Light per combo |

**Note:** User can disable sound/haptics from settings.

---

*This document is a developer reference — any mechanic change must be updated here first.*
