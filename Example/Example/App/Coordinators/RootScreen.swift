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
    case home(HomeReducer)
    case customButton(CustomButtonReducer)
    case backButton(BackButtonReducer)
    case customBackButton(CustomBackButtonReducer)
    case systemBackButton(SystemBackButtonReducer)
}

extension RootScreen.State: Hashable { }
