# Architecture Baseline

## Structure (aligned with ally)
- `lib/core/config`: app bootstrap and dependency graph (`sl` with feature dependency modules).
- `lib/core/shared`: shared exports, failures, theme, and cross-cutting utilities.
- `lib/features/<feature>`: Clean Architecture slices (`data/domain/presentation`).
- `lib/features/<feature>/<feature>.dart`: feature barrel export file.

## Why Bloc
- Event-driven flow is explicit and testable.
- Side effects stay in bloc/usecase boundaries.
- Scales cleanly with separate bloc files (`*_bloc.dart` + part `*_event.dart` + `*_state.dart`).

## Layer boundaries
- `presentation`: UI + bloc.
- `domain`: entities, repository contracts, use cases.
- `data`: data sources and repository implementations.

## Dependency rule
- `presentation` -> `domain`
- `data` -> `domain`
- `domain` must stay framework-agnostic.
