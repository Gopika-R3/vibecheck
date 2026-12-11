# VibeCheck

VibeCheck is a mobile-first business operating system foundation for founders and product builders.

## Architecture

- `core/` application composition
- `theme/` Material 3 design system
- `navigation/` GoRouter shell navigation
- `widgets/` reusable presentation primitives
- `features/` isolated feature presentation and data layers
- `services/` external service configuration
- `models/` shared domain models

Run it with a Flutter SDK:

```powershell
flutter create . --platforms android,ios,web
flutter pub get
flutter analyze
flutter run
```
