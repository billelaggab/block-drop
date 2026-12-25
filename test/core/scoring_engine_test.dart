import 'package:block_drop/core/scoring/scoring_engine.dart';
import 'package:test/test.dart';

void main() {
  group('ScoringEngine', () {
    test('initial state is clean', () {
      final scoring = ScoringEngine();

      expect(scoring.level, 1);
      expect(scoring.linesCleared, 0);
      expect(scoring.comboCount, 0);
      expect(scoring.softDrops, 0);
      expect(scoring.hardDrops, 0);
    });

    test('single line clear gives 100 points at level 1', () {
      final scoring = ScoringEngine();
      final score = scoring.onLinesCleared(1);

      expect(score, 100);
      expect(scoring.linesCleared, 1);
      expect(scoring.comboCount, 1);
    });

    test('double line clear gives 300 points at level 1', () {
      final scoring = ScoringEngine();
      final score = scoring.onLinesCleared(2);

      expect(score, 300);
    });

    test('triple line clear gives 500 points at level 1', () {
      final scoring = ScoringEngine();
      final score = scoring.onLinesCleared(3);

      expect(score, 500);
    });

    test('tetris (4 lines) gives 800 points at level 1', () {
      final scoring = ScoringEngine();
      final score = scoring.onLinesCleared(4);

      expect(score, 800);
    });

    test('level multiplier applies correctly', () {
      final scoring = ScoringEngine();

      // Advance level to 3
      scoring.onLevelUp();
      scoring.onLevelUp();
      expect(scoring.level, 3);

      final score = scoring.onLinesCleared(1);
      expect(score, 300); // 100 * level 3
    });

    test('combo multiplier adds points', () {
      final scoring = ScoringEngine();

      // First clear
      scoring.onLinesCleared(1); // score = 100 * 1 = 100, combo = 1

      // Second clear - combo = 2, so +50 bonus
      final score = scoring.onLinesCleared(1);

      // Base: 100 * 1 = 100, combo bonus: 50 * (2-1) = 50 => total 150
      expect(score, 150);
      expect(scoring.comboCount, 2);
    });

    test('soft drop scores 1 point per cell', () {
      final scoring = ScoringEngine();
      final score = scoring.onSoftDrop(5);

      expect(score, 5);
      expect(scoring.softDrops, 5);
    });

    test('hard drop scores 2 points per cell', () {
      final scoring = ScoringEngine();
      final score = scoring.onHardDrop(5);

      expect(score, 10);
      expect(scoring.hardDrops, 5);
    });

    test('reset clears all state', () {
      final scoring = ScoringEngine();

      scoring.onLinesCleared(4);
      scoring.onLevelUp();
      scoring.onSoftDrop(10);
      scoring.onHardDrop(10);

      scoring.reset();

      expect(scoring.level, 1);
      expect(scoring.linesCleared, 0);
      expect(scoring.comboCount, 0);
      expect(scoring.softDrops, 0);
      expect(scoring.hardDrops, 0);
    });
  });
}