class GameBoard {
  static const int columns = 10;
  static const int rows = 20;

  List<List<int?>> grid; // rows × cols, int? = ARGB or null for empty

  GameBoard() : grid = List.generate(rows, (_) => List.filled(columns, null));

  // Check if position is valid
  bool isValidPosition(int row, int col) =>
      row >= 0 && row < rows && col >= 0 && col < columns;

  // Can we place piece at given position?
  // Cells above the grid (row < 0) are ignored so pieces can spawn partially
  // off-screen. Cells at or below the grid (row >= rows) are out of bounds.
  bool canPlace(List<List<bool>> pieceShape, int pieceRow, int pieceCol) {
    for (int r = 0; r < pieceShape.length; r++) {
      for (int c = 0; c < pieceShape[r].length; c++) {
        if (pieceShape[r][c]) {
          final absRow = pieceRow + r;
          final absCol = pieceCol + c;

          // Above grid during spawn - ignore these cells
          if (absRow < 0) continue;

          // At or below grid, or out of bounds horizontally
          if (absRow >= rows) return false;
          if (absCol < 0 || absCol >= columns) return false;

          if (grid[absRow][absCol] != null) return false;
        }
      }
    }
    return true;
  }

  // Place piece onto grid (usually called after lock)
  void placePiece(List<List<bool>> pieceShape, int pieceRow, int pieceCol) {
    for (int r = 0; r < pieceShape.length; r++) {
      for (int c = 0; c < pieceShape[r].length; c++) {
        if (pieceShape[r][c]) {
          grid[pieceRow + r][pieceCol + c] = 0xFFFFFFFF; // Solid color placeholder
        }
      }
    }
  }

  // Remove completed lines, return count
  int clearLines() {
    int cleared = 0;
    // Check from bottom row upwards
    for (int r = rows - 1; r >= 0; r--) {
      bool isFull = true;
      for (int c = 0; c < columns; c++) {
        if (grid[r][c] == null) {
          isFull = false;
          break;
        }
      }
      if (isFull) {
        grid.removeAt(r);
        grid.insert(0, List.filled(columns, null));
        cleared++;
        r++; // Re-check this row index (new row shifted down)
      }
    }
    return cleared;
  }

  // Check if current piece can spawn (game over condition)
  bool canSpawnPiece(List<List<bool>> pieceShape) {
    // Spawn position: column 3-4 area, row -1 (above grid)
    return canPlace(pieceShape, -1, 3);
  }

  // Deep copy for testing
  GameBoard copyWithGrid(List<List<int?>> newGrid) {
    final copy = GameBoard();
    copy.grid = List.generate(rows, (i) => List.from(newGrid[i]));
    return copy;
  }

  @override
  String toString() {
    final sb = StringBuffer();
    for (int r = rows - 1; r >= 0; r--) {
      sb.writeln('| ');
      for (int c = 0; c < columns; c++) {
        sb.write(grid[r][c] != null ? '█' : '.');
      }
      sb.writeln(' |');
    }
    sb.writeln('+----------+');
    return sb.toString();
  }
}