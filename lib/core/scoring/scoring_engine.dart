// ScoringEngine handles all scoring for Block Drop
// Pure Dart - no Flutter dependencies

class ScoringEngine {
  int _level = 1;
  int _linesCleared = 0;
  int _comboCount = 0;
  int _softDrops = 0;
  int _hardDrops = 0;

  /// Call when lines are cleared (count = 1, 2, 3, or 4)
  int onLinesCleared(int count) {
    _linesCleared += count;
    _comboCount++;

    // Base score per line clear
    int baseScore;
    switch (count) {
      case 1:
        baseScore = 100;
        break;
      case 2:
        baseScore = 300;
        break;
      case 3:
        baseScore = 500;
        break;
      case 4:
        baseScore = 800; // Tetris
        break;
      default:
        baseScore = 0;
    }

    // Apply level multiplier
    final scored = baseScore * _level;

    // Apply combo multiplier: +50 per additional combo
    final withCombo = scored + (_comboCount > 1 ? 50 * (_comboCount - 1) : 0);

    return withCombo;
  }

  // Call for soft drop per cell moved
  int onSoftDrop(int cells) {
    _softDrops += cells;
    return cells; // 1 point per cell
  }

  // Call for hard drop per cell
  int onHardDrop(int cells) {
    _hardDrops += cells;
    return cells * 2; // 2 points per cell
  }

  // Call when level advances (every 10 lines)
  void onLevelUp() {
    _level++;
  }

  int get level => _level;
  int get linesCleared => _linesCleared;
  int get comboCount => _comboCount;
  int get softDrops => _softDrops;
  int get hardDrops => _hardDrops;

  void reset() {
    _level = 1;
    _linesCleared = 0;
    _comboCount = 0;
    _softDrops = 0;
    _hardDrops = 0;
  }
}