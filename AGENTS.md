# Agent Guidelines — M-Kemet

Before refactoring or building any feature, read [`docs/architecture/feature-blueprint.md`](docs/architecture/feature-blueprint.md) and follow it. `lib/features/job_seeker/` is the reference implementation.

## Working Rules

- **Behavior-preserving by default:** keep existing behavior unchanged unless new behavior is explicitly approved.
- **Gate every task:** run whole-project `flutter analyze` and `flutter test` (without `.env`) and confirm both stay green.
- **Never weaken tests** or characterization assertions to make a gate pass.

- **Stop after each gate:** report changed/created/deleted files, exact command results, and literal `git status --short`, then wait for approval before starting the next task.
