import SwiftUI
import ComposableArchitecture
import SharedSwiftUIComponents

@main struct MyApp: App {
    
    private static let menuRevealedInsetX: CGFloat = 80
    
    private let dragToRevealController = DragToRevealController(
        maximumOffsetX: UIScreen.main.bounds.width - Self.menuRevealedInsetX
    )
    
    var body: some Scene {
        WindowGroup {
            GeometryReader { geometry in
                ZStack(alignment: .topLeading) {
                    
                    MenuView(
                        store: Store(initialState: MenuReducer.State()) {
                            MenuReducer()
                        }
                    )
                    
                    RootCoordinatorView(
                        store: Store(initialState: .initialState) {
                            RootCoordinator(
                                dragToRevealController: dragToRevealController
                            )
                        }
                    )
                    .dragToReveal(
                        controller: dragToRevealController
                    )
                }
            }
        }
    }
}
