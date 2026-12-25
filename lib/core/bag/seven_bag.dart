import 'dart:math';

import '../models/piece_type.dart';

class SevenBag {
  final Random _rng;
  List<Tetromino> _bag = [];

  SevenBag._internal([int? seed]) : _rng = seed != null ? Random(seed) : Random();

  factory SevenBag.seed(int seed) => SevenBag._internal(seed);
  factory SevenBag() => SevenBag._internal();

  Tetromino next() {
    if (_bag.isEmpty) _refill();
    return _bag.removeLast();
  }

  void _refill() {
    _bag = Tetromino.values.toList()..shuffle(_rng);
  }

  int get remaining => _bag.length;
}