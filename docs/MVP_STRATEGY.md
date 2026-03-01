# MVP Strategy

## 1. Problem framing
- Define the primary user persona and their single critical pain point.
- Lock one measurable success metric for the first release.

## 2. Scope for MVP
- Build only one end-to-end happy path.
- Include only capabilities required to validate retention and utility.
- Track everything else in a post-MVP backlog with impact/effort scoring.

## 3. Engineering strategy
- Use feature-first Clean Architecture (`presentation/domain/data`).
- Prefer Bloc for event-driven state changes and deterministic transitions.
- Gate external services (Firebase, APIs) behind abstraction interfaces.

## 4. Delivery and quality gates
- Every PR: `flutter analyze` + `flutter test` must pass.
- Main branch: deploy release candidate to Firebase App Distribution.
- Keep commits small and scoped to a single concern.

## 5. Validation loop
- Weekly review of metric movement and user feedback.
- Re-scope backlog based on data, not assumptions.
