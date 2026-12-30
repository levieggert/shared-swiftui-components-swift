//
//  MenuReducer.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import Foundation
import ComposableArchitecture

@Reducer
struct MenuReducer {
    
    @ObservableState
    struct State: Hashable {
        let id = UUID()
    }
    
    enum Action {
        case homeTapped
        case customButtonTapped
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .homeTapped:
                return .none
            case .customButtonTapped:
                return .none
            }
        }
    }
}
