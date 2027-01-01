//
//  RootCoordinator.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import ComposableArchitecture
import SwiftUI
import TCACoordinators
import SharedSwiftUIComponents

@Reducer
struct RootCoordinator {
    
    private let dragToRevealController: DragToRevealController
    
    init(dragToRevealController: DragToRevealController) {
        self.dragToRevealController = dragToRevealController
    }
    
    @ObservableState
    struct State: Equatable, Sendable {
        static let initialState = State(
            routes: [.root(.home(.init()), withNavigation: true)]
        )
        
        var routes: [Route<RootScreen.State>]
        var menu = MenuReducer.State()
        
        var isMenuDragEnabled: Bool {
            routes.count == 1
        }
    }
    
    enum Action {
        case router(IndexedRouterActionOf<RootScreen>)
        case menu(MenuReducer.Action)
    }
    
    var body: some Reducer<State, Action> {
        
        Scope(state: \.menu, action: \.menu) {
            MenuReducer()
        }
        
        Reduce<State, Action> { state, action in
            
            switch action {
            case .router(.routeAction(_, .home(.menuTapped))),
                 .router(.routeAction(_, .customButton(.menuTapped))),
                 .router(.routeAction(_, .backButton(.menuTapped))):
                return .run { [dragToRevealController] _ in
                    await dragToRevealController.toggle()
                }
                
            case .menu(.homeTapped):
                return setRootScreen(.home(.init()), state: &state)
                
            case .menu(.customButtonTapped):
                return setRootScreen(.customButton(.init()), state: &state)
                
            case .menu(.backButtonTapped):
                return setRootScreen(.backButton(.init()), state: &state)
                
            case .router(.routeAction(_, .backButton(.customBackButtonTapped))):
                state.routes.push(.customBackButton(.init()))
                
            case .router(.routeAction(_, .backButton(.systemBackButtonTapped))):
                state.routes.push(.systemBackButton(.init()))
                
            case .router(.routeAction(_, .customBackButton(.backTapped))):
                state.routes.goBack()
                
            default:
                break
            }
            
            return .none
        }
        .forEachRoute(\.routes, action: \.router)
    }
    
    private func setRootScreen(_ screen: RootScreen.State, state: inout State) -> Effect<Action> {
        
        state.routes = [.root(screen, withNavigation: true)]
        
        return .run { [dragToRevealController] _ in
            await dragToRevealController.hide()
        }
    }
}
