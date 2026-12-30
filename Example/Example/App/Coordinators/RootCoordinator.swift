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
    }
    
    enum Action {
        case router(IndexedRouterActionOf<RootScreen>)
    }
    
    var body: some Reducer<State, Action> {
        
        Reduce<State, Action> { state, action in
            
            switch action {
            case .router(.routeAction(_, .home(.menuTapped))):
                return .run { [dragToRevealController] _ in
                    await dragToRevealController.toggle()
                }
                
            case .router(.routeAction(_, .home(.customButtonTapped))):
                state.routes.push(.customButton(.init()))
                
            case .router(.routeAction(_, .customButton(.backTapped))):
                state.routes.goBack()
                
            default:
                break
            }
            
            return .none
        }
        .forEachRoute(\.routes, action: \.router)
    }
}
