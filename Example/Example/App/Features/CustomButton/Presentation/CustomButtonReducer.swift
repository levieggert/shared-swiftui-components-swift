//
//  CustomButtonReducer.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import Foundation
import ComposableArchitecture

@Reducer
struct CustomButtonReducer {
    
    @ObservableState
    struct State: Hashable {
        let id = UUID()
    }
    
    enum Action {
        case menuTapped
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .menuTapped:
                return .none
            }
        }
    }
}
