# Architecture Standards — M-Kemet

This document is the contract for new code and refactors. It reflects the
post-migration state (BLoC + Freezed pilot + Dio hardening).

## Layering (feature-first Clean Architecture)

```
lib/src/
  core/                  # cross-feature: network, DI, services, widgets
  config/                # theme, colors, typography, sizes
  features/<feature>/
    data/                # datasources, models, repository impls
    domain/              # entities, repository contracts, use cases
    presentation/
      bloc/              # BLoC + events + state
      widgets/           # feature widgets
      view/              # screens
```

Rules:
- `presentation` depends on `domain`; `data` implements `domain` contracts.
- Cross-feature reuse goes through `core/`, never by importing another
  feature's `data/` or `presentation/`.
- DI is GetIt (`sl`). Registration kind (singleton vs factory) mirrors the
  widget lifecycle: screen-scoped blocs are `registerFactory`, shared blocs are
  `registerLazySingleton`.

## BLoC conventions

- One `x_event.dart` per bloc: `sealed class XEvent` with one concrete
  subclass per operation. Events carry their parameters.
- One `x_bloc.dart`: `class XBloc extends Bloc<XEvent, XState>` with
  `on<ConcreteEvent>(_handler)` registrations.
- All states and domain entities use Freezed. `AuthState` keeps its
  message-reset semantics explicitly at call sites (pass `errorMessage: null`
  / `successMessage: null`). Errors and `Failure` remain plain Dart classes.
- Async handlers guard emissions with `if (emit.isDone) return;` after every
  `await`.
- Concurrency: `droppable()` only for operations where a duplicate is both
  harmful and safe to drop, and where no caller awaits a completer (dropping
  an awaited event would hang the completer). Currently used on
  LoadMore/contact-request style actions. `restartable()` is the right choice
  for superseding fetches.
- Public facades: widgets call `context.read<XBloc>()`, never the handlers.
  Facades that existed as Cubit methods keep their names and signatures and
  simply `add()` the corresponding event.

### Awaitable commands

Some call sites structurally need the result (`RefreshIndicator.onRefresh`,
`await logout()`, `await deleteAccount()` which returns `bool`). For those,
the event carries an optional `Completer`, the facade awaits it, and the
handler completes it in a `finally` block so cancellation/early-return cannot
hang the caller. Do not use `stream.firstWhere` for completion — no-op events
never emit.

## Networking

- `ApiEndpoints.baseUrl` is the single origin.
- `PrettyDioLogger(requestHeader: false)` — never log Authorization headers.
- One interceptor-free bare client is reused for token refresh/retry; retries
  are tagged via `extra['_auth_retried']` to prevent refresh loops.
- Repositories translate errors into typed `ServerException`s (via
  `ErrorInterceptor`) and return `Either<Failure, T>` (fpdart — kept by design).

## Rebuild discipline

- Use `BlocSelector` when a widget reads one field (counts, flags, a filter).
- Use `buildWhen` when a `BlocBuilder` legitimately needs several fields but
  can ignore the rest.
- Keep a whole-state `BlocBuilder` only when most of the state is consumed.

## Widget sizing

- Split widgets by responsibility, not line count. Extract a child class when
  it owns its own layout, data slice, or callback cluster.
- Never create `TextEditingController`/`AnimationController` inside `build`.
- Never dispatch network requests from `build`; use `initState` of a
  `StatefulWidget` or a user gesture.

## Naming

- `presentation/bloc/` (not `cubit/`), `XBloc`, `x_bloc.dart`, `x_event.dart`,
  `x_state.dart`.
- Use-case classes: `VerbNounUseCase`. Repository contracts: `XRepository`.

## Formatting / CI gates

`dart format`, `dart run build_runner build`, `flutter analyze` (must stay
"No issues found"), `flutter test`.
