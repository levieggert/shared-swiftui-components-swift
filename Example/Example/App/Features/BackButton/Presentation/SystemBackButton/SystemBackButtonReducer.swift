//
//  SystemBackButtonReducer.swift
//  Example
//
//  Created by Levi Eggert on 12/31/26.
//

import Foundation
import ComposableArchitecture

@Reducer
struct SystemBackButtonReducer {
    
    @ObservableState
    struct State: Hashable {
        let id = UUID()
    }
    
    enum Action {
        case noAction
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .noAction:
                return .none
            }
        }
    }
}
