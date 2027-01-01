# shared-swiftui-components-swift

Swift package containing reusable SwiftUI components for iOS.

## Requirements

- Swift tools 6.4 or later
- iOS 15 or later. Some components need a newer version:

| Component | Minimum iOS |
| --- | --- |
| `CustomButton`, optional padding modifiers | 15 |
| `navBar` and toolbar items | 16 |
| `dragToReveal` | 17 |

## Installation

In Xcode, choose **File > Add Package Dependencies** and enter the repository URL, or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/levieggert/shared-swiftui-components-swift.git", from: "0.1.0")
]
```

Then add `SharedSwiftUIComponents` to your target's dependencies and import it:

```swift
import SharedSwiftUIComponents
```

## Components

### CustomButton

A button with configurable size, padding, color, corner radius and border. Highlight content dims while the button is pressed; non-highlight content is drawn on top and doesn't.

```swift
CustomButton(
    attributes: CustomButtonAttributes(
        width: 200,
        height: 45,
        color: .blue,
        cornerRadius: 8
    ),
    accessibilityId: "continue",
    highlightContent: {
        Text("Continue")
            .foregroundStyle(Color.white)
    },
    nonHighlightContent: {
        EmptyView()
    },
    tappedClosure: {
        print("Tapped")
    }
)
```

Leave out `width` or `height` to size the button to its content.

### Navigation bar

`navBar` sets the navigation bar's color, title and toolbar items. Use it on a view inside a `NavigationStack`.

```swift
Text("Details")
    .navBar(
        color: .white,
        title: "Details",
        backItem: BackToolbarItem(tapped: {
            print("Back")
        })
    )
```

Passing a `backItem` replaces the system back button. Without one, the system back button is kept.

Add other items with `toolbarContent`, using `MenuToolbarItem` for a menu button or `AppToolbarItem` for a custom image or text:

```swift
Text("Home")
    .navBar(
        color: .white,
        title: "Home",
        toolbarContent: {
            MenuToolbarItem(tapped: {
                print("Menu")
            })
            AppToolbarItem(
                placement: AppToolbarItem.trailingPlacement,
                viewType: .text(value: "Edit"),
                color: .blue,
                accessibilityId: "edit",
                tapped: {
                    print("Edit")
                }
            )
        }
    )
```

### Drag to reveal

Lets a view be dragged sideways to reveal a menu behind it.

```swift
struct RootView: View {
    
    @State private var controller = DragToRevealController(maximumOffsetX: 300)
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            
            Text("Menu")
            
            Button("Toggle menu") {
                controller.toggle()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
            .dragToReveal(
                controller: controller,
                overlayColor: .black.opacity(0.3)
            )
        }
    }
}
```

- Call `reveal()`, `hide()` or `toggle()` on the controller to open or close the menu from code.
- `overlayColor` is optional. It fades in over the view as the menu is revealed, and tapping it closes the menu.
- Set `isEnabled` to `false` to stop the menu from being dragged open. A menu that is already open can still be dragged closed.

### Optional padding

`optionalHorizontalPadding` and `optionalVerticalPadding` apply padding only when the value isn't `nil`.

```swift
Text("Hello")
    .optionalHorizontalPadding(20)
    .optionalVerticalPadding(nil)
```

## Example app

Open `Example/Example.xcodeproj` and run the `Example` scheme to see the components in use.

## License

See [LICENSE](LICENSE).
