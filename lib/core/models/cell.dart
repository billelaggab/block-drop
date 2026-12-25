// Cell represents a single grid cell on the game board
// Pure Dart - no Flutter dependencies

class Cell {
  final int row;
  final int col;
  final int? colorArgb; // ARGB integer or null for empty

  Cell({required this.row, required this.col, this.colorArgb});

  Cell copyWith({int? colorArgb}) => Cell(
        row: row,
        col: col,
        colorArgb: colorArgb ?? this.colorArgb,
      );

  @override
  bool operator ==(Object other) =>
      other is Cell && other.row == row && other.col == col;

  @override
  int get hashCode => row.hashCode ^ col.hashCode;
}