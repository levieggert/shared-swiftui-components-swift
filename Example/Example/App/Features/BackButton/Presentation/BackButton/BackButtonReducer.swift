//
//  BackButtonReducer.swift
//  Example
//
//  Created by Levi Eggert on 12/31/26.
//

import Foundation
import ComposableArchitecture

@Reducer
struct BackButtonReducer {
    
    @ObservableState
    struct State: Hashable {
        let id = UUID()
    }
    
    enum Action {
        case menuTapped
        case customBackButtonTapped
        case systemBackButtonTapped
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .menuTapped:
                return .none
            case .customBackButtonTapped:
                return .none
            case .systemBackButtonTapped:
                return .none
            }
        }
    }
}
