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
                        .font(.headline)
                        .foregroundStyle(Color.primary)
                        .padding([.bottom], 10)
                    
                    menuOption(title: "Custom Button") {
                        // TODO: Handle custom button tapped.
                    }
                    
                    menuOption(title: "Custom Back Button") {
                        // TODO: Handle custom back button tapped.
                    }
                    
                    menuOption(title: "System Back Button") {
                        // TODO: Handle system back button tapped.
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.horizontal], 20)
                .padding([.top], 15)
            }
        }
    }
    
    private func menuOption(title: String, tapped: @escaping () -> Void) -> some View {
        Button(action: tapped) {
            Text(title)
                .foregroundStyle(Color.primary)
                .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                .contentShape(Rectangle())
        }
    }
}

#Preview {
    MenuView(
        store: Store(initialState: MenuReducer.State()) {
            MenuReducer()
        }
    )
}
