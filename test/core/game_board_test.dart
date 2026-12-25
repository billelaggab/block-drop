import 'package:block_drop/core/board/game_board.dart';
import 'package:block_drop/core/models/piece_type.dart';
import 'package:test/test.dart';

void main() {
  group('GameBoard', () {
    test('initial grid is empty', () {
      final board = GameBoard();
      expect(board.grid.length, GameBoard.rows);
      expect(board.grid[0].length, GameBoard.columns);

      for (final row in board.grid) {
        for (final cell in row) {
          expect(cell, isNull);
        }
      }
    });

    test('canPlace returns true for empty grid at valid position', () {
      final board = GameBoard();
      final shape = getTetrominoShape(Tetromino.O, 0);

      expect(board.canPlace(shape, 0, 0), isTrue);
    });

    test('canPlace returns false for out-of-bounds', () {
      final board = GameBoard();
      final shape = getTetrominoShape(Tetromino.O, 0);

      // Column -1 is out of bounds
      expect(board.canPlace(shape, 0, -1), isFalse);
      // Column 10 is out of bounds (0-indexed, width 10)
      expect(board.canPlace(shape, 0, 10), isFalse);
      // Row 20 is out of bounds
      expect(board.canPlace(shape, 20, 0), isFalse);
    });

    test('canPlace returns false when cells overlap', () {
      final board = GameBoard();
      final oShape = getTetrominoShape(Tetromino.O, 0);

      // Place first piece at (0, 0)
      board.placePiece(oShape, 0, 0);

      // Try to place another piece at overlapping position
      expect(board.canPlace(oShape, 0, 0), isFalse);
      expect(board.canPlace(oShape, 0, 1), isFalse);
    });

    test('placePiece fills cells', () {
      final board = GameBoard();
      final iShape = getTetrominoShape(Tetromino.I, 0);

      board.placePiece(iShape, 5, 3);

      // Check that all 4 cells in row 5 at cols 3,4,5,6 are filled
      expect(board.grid[5][3], isNotNull);
      expect(board.grid[5][4], isNotNull);
      expect(board.grid[5][5], isNotNull);
      expect(board.grid[5][6], isNotNull);
    });

    test('clearLines removes completed rows', () {
      final board = GameBoard();

      // Fill row 0 completely
      for (int c = 0; c < GameBoard.columns; c++) {
        board.grid[0][c] = 0xFFFFFFFF;
      }

      final cleared = board.clearLines();
      expect(cleared, 1);

      // Row 0 should now be empty (new empty row inserted at top)
      for (int c = 0; c < GameBoard.columns; c++) {
        expect(board.grid[0][c], isNull);
      }
    });

    test('clearLines removes multiple rows', () {
      final board = GameBoard();

      // Fill two bottom rows
      for (int r = GameBoard.rows - 2; r < GameBoard.rows; r++) {
        for (int c = 0; c < GameBoard.columns; c++) {
          board.grid[r][c] = 0xFFFFFFFF;
        }
      }

      final cleared = board.clearLines();
      expect(cleared, 2);
    });

    test('canSpawnPiece returns false when spawn position is blocked', () {
      final board = GameBoard();
      final oShape = getTetrominoShape(Tetromino.O, 0);

      // Initially spawn should be possible
      expect(board.canSpawnPiece(oShape), isTrue);

      // Block spawn area
      board.placePiece(oShape, 0, 3);

      // Now spawn might fail depending on shape position
      // Spawn row is -1, col 3 - O shape is 2x2 so rows -1, 0 and cols 3, 4
      // After placing at (0, 3), row 0 cols 3,4 are filled
      // canSpawnPiece checks canPlace(shape, -1, 3) which needs (-1,3), (-1,4), (0,3), (0,4)
      // (0,3) and (0,4) are occupied
      expect(board.canSpawnPiece(oShape), isFalse);
    });

    test('copyWithGrid creates independent copy', () {
      final board = GameBoard();
      board.grid[0][0] = 0xFFFFFFFF;

      final copy = board.copyWithGrid(board.grid);
      copy.grid[0][0] = null;

      // Original should be unchanged
      expect(board.grid[0][0], 0xFFFFFFFF);
    });
  });
}