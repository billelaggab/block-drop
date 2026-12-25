import 'package:block_drop/core/board/game_board.dart';
import 'package:block_drop/core/state/game_state.dart';
import 'package:block_drop/core/models/piece_type.dart';
import 'package:test/test.dart';

void main() {
  group('GameState', () {
    test('initial state is playing', () {
      final state = GameState.initial();

      expect(state.status, GameStatus.playing);
      expect(state.isGameOver, isFalse);
    });

    test('newGame resets to clean state', () {
      final state = GameState.initial();
      final newState = state.newGame();

      expect(newState.status, GameStatus.playing);
      expect(newState.isGameOver, isFalse);
      expect(newState.currentRow, -1);
      expect(newState.currentCol, 3);
    });

    test('tryMove returns same state when game not playing', () {
      final state = GameState.initial()
          .copyWith(status: GameStatus.paused);
      final result = state.tryMove(1, 0);

      expect(result.status, GameStatus.paused);
    });

    test('tryMove moves piece down', () {
      final state = GameState.initial();
      // Spawn an O piece first
      final spawned = state.copyWith(
        currentPiece: Tetromino.O,
        currentPieceShape: [[true, true], [true, true]],
      );

      final moved = spawned.tryMove(1, 0);

      expect(moved.currentRow, 0);
      expect(moved.currentCol, 3);
    });

    test('tryMove prevents moving out of bounds', () {
      final state = GameState.initial();
      // Create a piece near bottom
      final oShape = [[true, true], [true, true]];

      final placed = state.copyWith(
        currentPiece: Tetromino.O,
        currentPieceShape: oShape,
        pieceRow: GameBoard.rows - 2, // Row 18, piece occupies 18-19
        pieceCol: 0,
      );

      // Try to move down - should fail (collision at bottom)
      final moved = placed.tryMove(1, 0);

      expect(moved.currentRow, GameBoard.rows - 2); // Unchanged
    });

    test('togglePause switches between playing and paused', () {
      final state = GameState.initial();
      final paused = state.togglePause();
      final playing = paused.togglePause();

      expect(paused.status, GameStatus.paused);
      expect(playing.status, GameStatus.playing);
    });

    test('isGameOver getter works', () {
      final state = GameState.initial();
      expect(state.isGameOver, isFalse);

      final over = state.copyWith(status: GameStatus.gameOver);
      expect(over.isGameOver, isTrue);
    });

    test('copyWith produces independent state', () {
      final state = GameState.initial();
      final modified = state.copyWith(pieceRow: 5, pieceCol: 7);

      expect(modified.currentRow, 5);
      expect(modified.currentCol, 7);
      expect(state.currentRow, -1);
      expect(state.currentCol, 3);
    });
  });
}