//
//  RootCoordinatorView.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import ComposableArchitecture
import SwiftUI
import TCACoordinators

struct RootCoordinatorView: View {
  @State var store: StoreOf<RootCoordinator>

  var body: some View {
      TCARouter(store.scope(state: \.routes, action: \.router)) { screen in
          switch screen.case {
          case let .home(store):
              HomeView(store: store)
          case let .customButton(store):
              CustomButtonView(store: store)
          case let .backButton(store):
              BackButtonView(store: store)
          case let .customBackButton(store):
              CustomBackButtonView(store: store)
          case let .systemBackButton(store):
              SystemBackButtonView(store: store)
          }
      }
  }
}
