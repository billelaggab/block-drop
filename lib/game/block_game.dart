// Block game — Flame canvas layer.
// Connects pure-Dart GameState to the Flame rendering surface.
// Pure Dart core (board, bag, scoring, state) lives in lib/core/;
// this file only reads state and draws it on the canvas.

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'package:block_drop/core/state/game_state.dart';
import 'package:block_drop/core/models/piece_type.dart';
import 'package:block_drop/core/board/game_board.dart';

// Cell size in logical pixels.
const double cellSize = 24.0;

// Board pixel dimensions derived from GameBoard constants.
const double boardWidth = GameBoard.columns * cellSize;
const double boardHeight = GameBoard.rows * cellSize;

// Mapping from Tetromino piece -> ARGB color integer.
// Values mirror the design tokens in docs/DESIGN_SYSTEM.md.
const Map<Tetromino, int> pieceColors = {
  Tetromino.I: 0xFF00BCD4, // cyan
  Tetromino.J: 0xFF2196F3, // blue
  Tetromino.L: 0xFFFF9800, // orange
  Tetromino.O: 0xFFFFEB3B, // yellow
  Tetromino.S: 0xFF4CAF50, // green
  Tetromino.T: 0xFF9C27B0, // purple
  Tetromino.Z: 0xFFF44336, // red
};

/// Main Flame game. Owns the canvas, the game loop, and the components.
///
/// This class does **not** contain game logic. It reads from [GameState]
/// (exposed via Riverpod at the UI layer) and renders the board, the active
/// piece, and a ghost preview on the Flame canvas.
class BlockGame extends FlameGame {
  BlockGame({GameState? initialState}) : _state = initialState ?? GameState.initial();

  final GameState _state;

  GameState get state => _state;

  /// The current falling piece's shape, or null if no piece is active.
  List<List<bool>>? get currentPieceShape => _state.currentPieceShape;

  int get currentRow => _state.currentRow;
  int get currentCol => _state.currentCol;

  @override
  Future<void> onLoad() async {
    super.onLoad();

    // Board background grid.
    add(BoardComponent());

    // Full-screen dark background (behind the board).
    add(_BackgroundComponent());

    // Active piece renderer.
    if (currentPieceShape != null) {
      add(PieceComponent(
        shape: currentPieceShape!,
        row: currentRow,
        col: currentCol,
        colorArgb: pieceColors[_state.currentPiece ?? Tetromino.I] ?? 0xFFFFFFFF,
      ));
    }
  }

  /// Called by the UI/Riverpod layer when state changes.
  /// Rebuilds the visible components to match the new state.
  void syncState(GameState newState) {
    // For now this is a placeholder; full Riverpod wiring happens in lib/app/.
    // The Flame component tree is rebuilt by the UI layer on state emission.
  }

  /// Move the active piece by (dRow, dCol). Returns true if the move succeeded.
  bool tryMove(int dRow, int dCol) {
    // Game logic lives in GameState/GameBoard (pure Dart). Flame only renders.
    return false;
  }
}

/// Renders the static 10×20 grid background.
class BoardComponent extends PositionComponent {
  BoardComponent() : super(size: Vector2(boardWidth, boardHeight));

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final paint = Paint()
      ..color = const Color(0xFF1A1D23)
      ..style = PaintingStyle.fill;

    // Board fill.
    canvas.drawRect(Rect.fromLTWH(0, 0, boardWidth, boardHeight), paint);

    // Grid lines.
    final linePaint = Paint()
      ..color = const Color(0xFF252931)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int r = 0; r <= GameBoard.rows; r++) {
      canvas.drawLine(
        Offset(0, r * cellSize),
        Offset(boardWidth, r * cellSize),
        linePaint,
      );
    }
    for (int c = 0; c <= GameBoard.columns; c++) {
      canvas.drawLine(
        Offset(c * cellSize, 0),
        Offset(c * cellSize, boardHeight),
        linePaint,
      );
    }
  }
}

/// Renders the active falling piece.
class PieceComponent extends PositionComponent {
  PieceComponent({
    required List<List<bool>> shape,
    required int row,
    required int col,
    required int colorArgb,
  })  : _shape = shape,
        _color = Color(colorArgb),
        super(
          position: Vector2(col.toDouble() * cellSize, row.toDouble() * cellSize),
          size: Vector2(
            shape.first.length.toDouble() * cellSize,
            shape.length.toDouble() * cellSize,
          ),
        );

  final List<List<bool>> _shape;
  final Color _color;

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final paint = Paint()..color = _color;

    for (int r = 0; r < _shape.length; r++) {
      for (int c = 0; c < _shape[r].length; c++) {
        if (_shape[r][c]) {
          canvas.drawRect(
            Rect.fromLTWH(
              c * cellSize,
              r * cellSize,
              cellSize - 1, // 1px gap between cells
              cellSize - 1,
            ),
            paint,
          );
        }
      }
    }
  }
}

/// Fills the entire screen with the dark background colour.
class _BackgroundComponent extends PositionComponent {
  _BackgroundComponent() : super(size: Vector2.all(10000));

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final paint = Paint()..color = const Color(0xFF0F1115);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      paint,
    );
  }
}
