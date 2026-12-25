import 'package:block_drop/core/bag/seven_bag.dart';
import 'package:block_drop/core/models/piece_type.dart';
import 'package:test/test.dart';

void main() {
  group('SevenBag', () {
    test('next returns a valid Tetromino', () {
      final bag = SevenBag();
      final piece = bag.next();
      expect(piece, isA<Tetromino>());
    });

    test('7-bag distributes all 7 pieces before repeating', () {
      final bag = SevenBag.seed(42);
      final pieces = <Tetromino>{};

      // Draw 7 pieces - all should be unique
      for (int i = 0; i < 7; i++) {
        final piece = bag.next();
        pieces.add(piece);
      }

      expect(pieces.length, 7); // All 7 unique pieces
    });

    test('seeded bag is deterministic', () {
      final bag1 = SevenBag.seed(123);
      final bag2 = SevenBag.seed(123);

      for (int i = 0; i < 10; i++) {
        expect(bag1.next(), bag2.next());
      }
    });

    test('different seeds produce different sequences', () {
      final bag1 = SevenBag.seed(1);
      final bag2 = SevenBag.seed(2);

      // With high probability they differ within first 7 draws
      bool allSame = true;
      for (int i = 0; i < 7; i++) {
        if (bag1.next() != bag2.next()) {
          allSame = false;
          break;
        }
      }

      expect(allSame, isFalse);
    });

    test('remaining count decreases after each draw', () {
      final bag = SevenBag();

      expect(bag.remaining, 0); // Empty initially, triggers refill on first next

      bag.next(); // Triggers refill
      expect(bag.remaining, 6);

      bag.next();
      expect(bag.remaining, 5);
    });

    test('refill happens when bag is empty', () {
      final bag = SevenBag.seed(99);

      // Draw all 7
      for (int i = 0; i < 7; i++) {
        bag.next();
      }

      expect(bag.remaining, 0);

      // Next draw triggers refill
      bag.next();
      expect(bag.remaining, 6);
    });

    test('no duplicates within a single bag refill', () {
      final bag = SevenBag.seed(55);
      final seen = <Tetromino>{};

      for (int i = 0; i < 7; i++) {
        final piece = bag.next();
        expect(seen.contains(piece), isFalse);
        seen.add(piece);
      }
    });
  });
}