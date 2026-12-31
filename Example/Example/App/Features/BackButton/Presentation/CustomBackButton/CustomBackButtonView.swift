//
//  CustomBackButtonView.swift
//  Example
//
//  Created by Levi Eggert on 12/31/26.
//

import SwiftUI
import ComposableArchitecture
import SharedSwiftUIComponents

struct CustomBackButtonView: View {
    
    private let horizontalPadding: CGFloat = 30
    
    let store: StoreOf<CustomBackButtonReducer>
    
    init(store: StoreOf<CustomBackButtonReducer>) {
        self.store = store
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            
            VStack(alignment: .leading, spacing: 0) {
                
                Text("This screen passes a backItem to navBar, which replaces the system back button.")
                    .foregroundStyle(Color.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding([.horizontal], horizontalPadding)
            .padding([.top], 15)
        }
        .scrollBounceBehavior(.basedOnSize)
        .navBar(
            color: Color.red,
            title: "Custom Back Button",
            backItem: BackToolbarItem(
                tapped: {
                    store.send(.backTapped)
                }
            )
        )
    }
}

#Preview {
    NavigationStack {
        CustomBackButtonView(
            store: Store(initialState: CustomBackButtonReducer.State()) {
                CustomBackButtonReducer()
            }
        )
    }
}
