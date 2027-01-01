//
//  HomeView.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import SwiftUI
import ComposableArchitecture
import SharedSwiftUIComponents

struct HomeView: View {
    
    private let horizontalPadding: CGFloat = 30
    
    let store: StoreOf<HomeReducer>
    
    init(store: StoreOf<HomeReducer>) {
        self.store = store
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            
            VStack(alignment: .leading, spacing: 0) {
                
                Text("Shared SwiftUI Components")
                    .foregroundStyle(Color.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding([.horizontal], horizontalPadding)
            .padding([.top], 15)
        }
        .scrollBounceBehavior(.basedOnSize)
        .navBar(
            color: Color.red,
            title: "Components",
            toolbarContent: {
                MenuToolbarItem(
                    tapped: {
                        store.send(.menuTapped)
                    }
                )
            }
        )
    }
}

#Preview {
    NavigationStack {
        HomeView(
            store: Store(initialState: HomeReducer.State()) {
                HomeReducer()
            }
        )
    }
}
