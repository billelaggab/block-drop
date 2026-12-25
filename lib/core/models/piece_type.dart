// Tetromino piece types for Block Drop
// Pure Dart - no Flutter dependencies

enum Tetromino { I, J, L, O, S, T, Z }

/// Shape definitions for each tetromino
/// Returns a 2D boolean matrix where true = block filled
List<List<bool>> getTetrominoShape(Tetromino piece, int rotation) {
  // rotation: 0, 1, 2, 3 (for 90-degree increments, clockwise)
  // Standard Tetromino definitions in their spawn orientation (horizontal I, etc.)

  switch (piece) {
    case Tetromino.I:
      return [
        [true, true, true, true], // horizontal
      ];

    case Tetromino.J:
      return [
        [true, false, false],
        [true, true, true],
      ];

    case Tetromino.L:
      return [
        [false, false, true],
        [true, true, true],
      ];

    case Tetromino.O:
      return [
        [true, true],
        [true, true],
      ];

    case Tetromino.S:
      return [
        [false, true, true],
        [true, true, false],
      ];

    case Tetromino.T:
      return [
        [false, true, false],
        [true, true, true],
      ];

    case Tetromino.Z:
      return [
        [true, true, false],
        [false, true, true],
      ];
  }
}