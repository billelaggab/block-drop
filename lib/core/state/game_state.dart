import 'package:block_drop/core/models/piece_type.dart';
import 'package:block_drop/core/board/game_board.dart';
import 'package:block_drop/core/bag/seven_bag.dart';
import 'package:block_drop/core/scoring/scoring_engine.dart';

enum GameStatus { playing, paused, gameOver, cleared }

class GameState {
  final GameBoard board;
  final SevenBag bag;
  final ScoringEngine scoring;
  final Tetromino? currentPiece;
  final List<List<bool>>? currentPieceShape;
  final int pieceRow;
  final int pieceCol;
  final GameStatus status;

  const GameState({
    required this.board,
    required this.bag,
    required this.scoring,
    this.currentPiece,
    this.currentPieceShape,
    this.pieceRow = -1,
    this.pieceCol = 3,
    this.status = GameStatus.playing,
  });

  factory GameState.initial() => GameState(
        board: GameBoard(),
        bag: SevenBag(),
        scoring: ScoringEngine(),
      );

  // Copy with updated fields (immutable state pattern)
  GameState copyWith({
    GameBoard? board,
    SevenBag? bag,
    ScoringEngine? scoring,
    Tetromino? currentPiece,
    List<List<bool>>? currentPieceShape,
    int? pieceRow,
    int? pieceCol,
    GameStatus? status,
  }) {
    return GameState(
      board: board ?? this.board,
      bag: bag ?? this.bag,
      scoring: scoring ?? this.scoring,
      currentPiece: currentPiece ?? this.currentPiece,
      currentPieceShape: currentPieceShape ?? this.currentPieceShape,
      pieceRow: pieceRow ?? this.pieceRow,
      pieceCol: pieceCol ?? this.pieceCol,
      status: status ?? this.status,
    );
  }

  // Start a new game
  GameState newGame() {
    return copyWith(
      board: GameBoard(),
      bag: SevenBag(),
      scoring: ScoringEngine(),
      currentPiece: null,
      currentPieceShape: null,
      pieceRow: -1,
      pieceCol: 3,
      status: GameStatus.playing,
    );
  }

  // Try to move piece
  GameState tryMove(int dRow, int dCol) {
    if (status != GameStatus.playing) return this;

    final newRow = pieceRow + dRow;
    final newCol = pieceCol + dCol;

    if (board.canPlace(currentPieceShape!, newRow, newCol)) {
      return copyWith(
        pieceRow: newRow,
        pieceCol: newCol,
      );
    }

    return this;
  }

  // Try to rotate piece (basic SRS)
  GameState tryRotate() {
    if (status != GameStatus.playing) return this;

    // Simplified: just toggle horizontal/vertical
    // Full SRS rotation is handled at the Flame component level
    return copyWith(
      pieceCol: pieceCol,
    );
  }

  // Soft drop - fast fall one cell
  GameState softDrop() {
    if (status != GameStatus.playing) return this;

    return tryMove(1, 0);
  }

  // Hard drop - instant lock
  GameState hardDrop() {
    if (status != GameStatus.playing) return this;

    // Fall through all the way down (simplified for now)
    var state = this;
    while (true) {
      final next = state.tryMove(1, 0);
      if (next == state) break;
      state = next;
    }

    return state;
  }

  // Lock the current piece when it can't move down
  GameState lockPiece() {
    if (currentPiece == null) return this;

    board.placePiece(currentPieceShape!, pieceRow, pieceCol);
    board.clearLines();

    // Spawn next piece
    final nextPiece = bag.next();
    final nextShape = pieceTypeShape(nextPiece);

    return copyWith(
      currentPiece: nextPiece,
      currentPieceShape: nextShape,
      pieceRow: -1,
      pieceCol: 3,
      status: _checkGameOver(nextPiece, nextShape)
          ? GameStatus.gameOver
          : GameStatus.playing,
    );
  }

  // Toggle pause
  GameState togglePause() {
    return copyWith(
      status: status == GameStatus.playing ? GameStatus.paused : GameStatus.playing,
    );
  }

  bool get isGameOver => status == GameStatus.gameOver;

  List<List<bool>> getCurrentPieceShape() => currentPieceShape ?? [];

  int get currentRow => pieceRow;
  int get currentCol => pieceCol;
  GameStatus get statusObj => status;

  bool _checkGameOver(Tetromino piece, List<List<bool>> shape) {
    return !board.canSpawnPiece(shape);
  }
}

// Helper: get shape for a Tetromino (horizontal orientation)
List<List<bool>> pieceTypeShape(Tetromino piece) {
  return getTetrominoShape(piece, 0);
}