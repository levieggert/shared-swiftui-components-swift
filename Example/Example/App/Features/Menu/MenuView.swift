//
//  MenuView.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import SwiftUI
import ComposableArchitecture

struct MenuView: View {
    
    let store: StoreOf<MenuReducer>
    
    init(store: StoreOf<MenuReducer>) {
        self.store = store
    }
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView(.vertical) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Menu")
                        .foregroundStyle(Color.primary)
                }
            }
        }
    }
}
