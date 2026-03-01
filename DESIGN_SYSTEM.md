# Pager Design System (shadcn-inspired)

## Principles
- Neutral-first color palette, high contrast typography, low-noise surfaces.
- Token-driven styling to keep UI consistent and scalable.
- Components are composition-first; variants are explicit and strongly typed.

## Source of Truth
- Theme tokens: `lib/core/shared/theme/scheme.dart`
- Theme mapping: `lib/core/config/config.dart` (`AppConfig.themeData`)

## Rules
- No direct hex colors inside feature UI code.
- Shared UI primitives belong under `lib/core/shared`.
- Feature pages should only consume theme values, never define app-wide tokens.
