import SwiftUI
import ComposableArchitecture
import SharedSwiftUIComponents

@main struct MyApp: App {
    
    private static let menuRevealedInsetX: CGFloat = 80
    
    private let dragToRevealController: DragToRevealController
    private let store: StoreOf<RootCoordinator>
    
    init() {
        
        let dragToRevealController = DragToRevealController(
            maximumOffsetX: UIScreen.main.bounds.width - Self.menuRevealedInsetX
        )
        
        self.dragToRevealController = dragToRevealController
        self.store = Store(initialState: .initialState) {
            RootCoordinator(
                dragToRevealController: dragToRevealController
            )
        }
    }
    
    var body: some Scene {
        WindowGroup {
            GeometryReader { geometry in
                ZStack(alignment: .topLeading) {
                    
                    MenuView(
                        store: store.scope(state: \.menu, action: \.menu)
                    )
                    
                    RootCoordinatorView(
                        store: store
                    )
                    .dragToReveal(
                        controller: dragToRevealController,
                        isEnabled: store.isMenuDragEnabled,
                        overlayColor: .black.opacity(0.3)
                    )
                }
            }
        }
    }
}
