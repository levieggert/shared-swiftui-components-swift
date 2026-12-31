//
//  SystemBackButtonView.swift
//  Example
//
//  Created by Levi Eggert on 12/31/26.
//

import SwiftUI
import ComposableArchitecture
import SharedSwiftUIComponents

struct SystemBackButtonView: View {
    
    private let horizontalPadding: CGFloat = 30
    
    let store: StoreOf<SystemBackButtonReducer>
    
    init(store: StoreOf<SystemBackButtonReducer>) {
        self.store = store
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            
            VStack(alignment: .leading, spacing: 0) {
                
                Text("This screen doesn't pass a backItem to navBar, so the system back button is shown.")
                    .foregroundStyle(Color.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding([.horizontal], horizontalPadding)
            .padding([.top], 15)
        }
        .scrollBounceBehavior(.basedOnSize)
        .navBar(
            color: Color.red,
            title: "System Back Button"
        )
    }
}

#Preview {
    NavigationStack {
        SystemBackButtonView(
            store: Store(initialState: SystemBackButtonReducer.State()) {
                SystemBackButtonReducer()
            }
        )
    }
}
