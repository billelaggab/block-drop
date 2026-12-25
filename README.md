# 📚 Block Drop Documentation

Welcome! This folder contains plans and documentation for the **Block Drop** project (Tetris-style puzzle game).

## 📐 Document Index

| File | Purpose |
|------|---------|
| [ARCHITECTURE.md](./docs/ARCHITECTURE.md) | Project structure, layers, import rules, data flow |
| [GAME_DESIGN.md](./docs/GAME_DESIGN.md) | Internal mechanics: SRS, 7-bag, lock delay, gravity, scoring, modes |
| [DESIGN_SYSTEM.md](./docs/DESIGN_SYSTEM.md) | Design Tokens, colors, typography, spacing, motion, RTL, Dark-only |
| [ROADMAP.md](./docs/ROADMAP.md) | Technical phases + completion gates |
| [DECISIONS.md](./docs/DECISIONS.md) | Architecture Decision Records (ADR) with rationale and alternatives |

## 🚀 Quick Start for Developers

```bash
git clone https://github.com/billelaggab/block-drop.git
cd block-drop
flutter pub get
flutter analyze    # Should return clean
flutter test       # All tests green before proceeding
flutter run        # On Android or iOS
```

## 📱 Target

The project targets **Android and iOS only**; no web or desktop. All assets are in `assets/`, and platform builds are reasonable.

---

*This documentation was created as a baseline for the rebuild from scratch.*
