# ServerWhiz Flutter UI Architecture

## Goal

Build the screenshot-driven UI in Flutter first, with exact visual control, then wire real product behavior later.

## Structure

- `lib/app`
  - app bootstrap and root navigation shell
- `lib/core`
  - theme tokens, colors, reusable app-level enums and models
- `lib/features/status`
  - first production UI target
  - split into `data`, `presentation`, and `presentation/widgets`
- `lib/features/pods`
  - tab entry and later pod builder flow
- `lib/features/snippets`
  - snippets list, add snippet, execute
- `lib/features/servers`
  - servers list, add server, keychain
- `lib/shared/widgets`
  - screen scaffold and later reusable cards, chips, glass containers, modal shells

## Why This Structure

- It keeps each tab isolated.
- It allows the `Status` screen to be built with custom widgets without polluting app-level files.
- It leaves room for a later state-management choice without forcing one now.
- It keeps the shared dark/glass visual language centralized in `core/theme`.

## Near-Term UI Plan

1. Finish the `Status` screen first.
2. Replace the temporary `StatusServerCard` with an exact screenshot-matched implementation.
3. Add a reusable glass container system after the first card is correct.
4. Build the `Servers` screen next because it shares the same card/list language.
5. Build `Snippets` and `Pods` after the base shared components stabilize.

## State Strategy

- Start with local widget state and static mock data only.
- Do not introduce Bloc, Riverpod, or Provider yet.
- Add a state-management layer only after 2-3 screens share behavior and data lifecycles.

## Rendering Strategy For This Design

- Use custom painters for gauges and rings.
- Use explicit spacing and fixed-size metric columns where the screenshot demands pixel fidelity.
- Use normal Material navigation first, then layer custom glass surfaces and tab chrome after content fidelity is correct.

## Current Scaffold Status

- App shell is in place.
- Bottom navigation is in place.
- Theme tokens are in place.
- `Status` has a first structural mock, not final fidelity.
- Other tabs are placeholders only.
