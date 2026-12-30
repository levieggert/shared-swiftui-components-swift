//
//  RootScreen.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import ComposableArchitecture
import Foundation

@Reducer
enum RootScreen: Sendable {
    case home(ContentReducer)
    case customButton(CustomButtonReducer)
}

extension RootScreen.State: Hashable { }
