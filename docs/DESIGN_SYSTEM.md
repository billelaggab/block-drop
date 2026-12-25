# 🎨 Design System — Block Drop v2

## 1) Design Overview

- **Dark-first** — Bright colors on dark background
- **RTL (from layer)** — UI direction adapts automatically between Arabic and English
- **No Web** — Mobile-first UI exclusively
- **Modern** — Fixed primitives + considered motion (no copy-paste styling)

## 2) Design Tokens (`lib/ui/design/tokens.dart`)

### Colors

```dart
class AppColors {
  // Backgrounds
  static const bgBase = Color(0xFF0F1115);      // Charcoal black
  static const bgSurface = Color(0xFF1A1D23);    // Slightly darker surface
  static const bgInput = Color(0xFF252931);      // Input fields

  // Pieces (for interactive: Stencil / Sprite)
  static const colorI = Color(0xFF00BCD4);      // Cyan
  static const colorJ = Color(0xFF2196F3);      // Blue
  static const colorL = Color(0xFFFF9800);      // Orange
  static const colorO = Color(0xFFFFEB3B);      // Yellow
  static const colorS = Color(0xFF4CAF50);      // Green
  static const colorT = Color(0xFF9C27B0);      // Purple
  static const colorZ = Color(0xFFF44336);      // Red

  // UI Accents
  static const accent = Color(0xFFFF6B00);       // Bright orange (action/winner)
  static const secondary = Color(0xFF00BCD4);   // Cyan (Secondary UI)
  static const text = Color(0xFFF8F9FF);        // Near-white
  static const textMuted = Color(0xFF9AA0A6);   // Light gray
  static const ghost = Color(0x4DFFFFFF);       // 40% transparency (Ghost Piece)
  static const shadow = Color(0xFFFF000000);    // Seed for shadows
}
```

### Typography

```dart
class AppType {
  static const displayLarge = TextStyle(
    fontSize: 56,
    fontWeight: FontWeight.w700,
    fontFamily: 'Rubik',
  );
  static const headline = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    fontFamily: 'Rubik',
  );
  static const body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    fontFamily: 'Rubik',
  );
  static const label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    fontFamily: 'Rubik',
  );
  static const caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontFamily: 'Rubik',
    color: AppColors.textMuted,
  );
}
```

### Spacing

```dart
class AppSpacing {
  static const s4 = 4;   // 4px (small element)
  static const s8 = 8;
  static const s12 = 12;
  static const s16 = 16;
  static const s24 = 24;
  static const s32 = 32;
}
```

### Motion

```dart
class AppMotion {
  // UI Curves
  static const curveEaseOut = Curves.easeOutCubic;
  static const curveEaseIn = Curves.easeInCubic;
  static const curveBounce = Curves.elasticOut;

  // Durations (ms)
  static const durationQuick = 200;   // Hard drop flash, toggle switches
  static const durationMedium = 400;  // Smooth transitions, clear burst
  static const durationSlow = 600;    // Entry animations, full screen flash
}
```

## 3) Component Patterns

### Stat Card (24px margins, subtle shadow, 14px text)

```dart
@override
Widget build(BuildContext context) {
  return Container(
    padding: EdgeInsets.all(AppSpacing.s16),
    decoration: BoxDecoration(
      color: AppColors.bgSurface,
      borderRadius: BorderRadius.circular(AppSpacing.s12),
      boxShadow: [BoxShadow(
        color: AppColors.shadow,
        blurRadius: 8,
        offset: Offset(0, 2),
      )],
    ),
    child: Column(
      children: [
        Text(title, style: AppType.caption),
        SizedBox(height: AppSpacing.s4),
        Text(value, style: AppType.displayLarge),
      ],
    ),
  );
}
```

### Hold Slot (2×4 grid, 1px borders, real Ghost Piece)

### Buttons (Rounded 24px, minimum 48px touch target, no supported text)

## 4) RTL / Edge Cases

- `MaterialApp` enforces `localizationsDelegates: [GlobalMaterialLocalizations.delegate]`
- No side drawers (Scaffold without drawer)
- No floating FABs under the board (touch is the interface)

## 5) Dark Mode

- **No Light Mode** — Colors and blurs are built on a dark background. Any Light Mode is a design error.

## 6) UX Considerations

- **Haptic Hints:** Onboarding screen explains gestures with vibration for each one.
- **Hold Hold Highlight:** Real colored text gives the user a quick indicator (never leave it idle).
- **Ghost Piece Adaptive:** Fade control timeout (400 → delayed).
- **Screen Shake on Lock/Tetris:** Simple effect 4ms × 3 repetitions.

---

*Design inspired roughly by Tetris Effect + Tetronis names + Flat UI community.*
