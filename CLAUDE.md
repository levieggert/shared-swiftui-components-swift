# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Swift package of reusable SwiftUI components (iOS only), plus an Example app that demonstrates them.

## Commands

Use `xcodebuild` with an iOS Simulator destination. `swift build` and `swift test` target macOS, which this package doesn't support. If `iPhone 17` isn't installed, pick another from `xcrun simctl list devices available`.

```sh
# Build the package
xcodebuild build -scheme SharedSwiftUIComponents -destination 'generic/platform=iOS Simulator'

# Run all tests
xcodebuild test -scheme SharedSwiftUIComponents -destination 'platform=iOS Simulator,name=iPhone 17'

# Run a single test (Swift Testing: keep the trailing parentheses, and include argument labels, e.g. `name(value:)`)
xcodebuild test -scheme SharedSwiftUIComponents -destination 'platform=iOS Simulator,name=iPhone 17' \
  '-only-testing:SharedSwiftUIComponentsTests/CustomButtonAttributesTests/widthAndHeightAreValidatedIndependently()'

# Build the Example app
xcodebuild build -project Example/Example.xcodeproj -scheme Example -destination 'generic/platform=iOS Simulator' -skipMacroValidation
```

`-skipMacroValidation` is for the Example's Composable Architecture macros. No linter is configured.

## Package

- The package supports iOS 15, so newer APIs need `@available` or an `if #available` fallback. NavBar components require iOS 16 and DragToReveal requires iOS 17.
- The package has no third-party dependencies. The Composable Architecture (TCA) is used only by the Example app.
- This is a library: new parameters on public APIs should have defaults that preserve existing behavior.

### NavBar

`View.navBar(...)` configures the title, background and toolbar. `BackToolbarItem` and `MenuToolbarItem` are thin wrappers around `AppToolbarItem`, so shared toolbar behavior belongs there. Passing a `backItem` hides the system back button; omitting it keeps the system one.

### DragToReveal

Slides a view sideways to reveal a menu placed behind it in a `ZStack`. State is split in two:

- `DragToRevealController` (`@Observable`) holds only the resting offset, and is what apps call to `reveal()`, `hide()` or `toggle()`.
- `DragToRevealModifier` holds the in-progress drag and derives the live offset from both. Anything that must track the finger, such as the overlay's opacity, belongs in the modifier.

Modifier order in `body` matters: the overlay comes before `.offset` so it moves with the content, and both come before `.animation` so they animate together. `isEnabled: false` blocks dragging the menu open, but a revealed menu can still be dragged closed.

## Example app

The Example app references the package locally, so package changes show up in it directly. It uses TCA with TCACoordinators:

- `RootScreen` is the reducer enum of all screens, `RootCoordinator` owns the route stack and handles navigation in response to child actions, and `RootCoordinatorView` maps each screen to its view. Feature reducers only declare actions; they don't navigate.
- Adding a screen means adding a reducer and view under `App/Features`, then updating those three files. If it is reached from the menu, also update `MenuReducer` and `MenuView`.
- `MyApp` creates one `DragToRevealController` and shares it between the `dragToReveal` modifier and `RootCoordinator`, which toggles it from effects.

## Branches and releases

Work happens on `develop`, and PRs target `main`, where CI runs the tests.

`VERSION` is the source of truth for releases. Every push to `main` runs "Build Library", which tags the commit with the version in that file and fails if the tag already exists. The manually triggered "Create Version" workflow only opens a PR that bumps `VERSION`; editing the file by hand is equivalent, so don't do both. Both workflows are defined in `levieggert/shared-workflows`. The install snippet in `README.md` also contains the version.
