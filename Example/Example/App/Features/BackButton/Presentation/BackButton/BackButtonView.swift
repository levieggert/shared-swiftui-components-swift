//
//  BackButtonView.swift
//  Example
//
//  Created by Levi Eggert on 12/31/26.
//

import SwiftUI
import ComposableArchitecture
import SharedSwiftUIComponents

struct BackButtonView: View {
    
    private let horizontalPadding: CGFloat = 30
    
    let store: StoreOf<BackButtonReducer>
    
    init(store: StoreOf<BackButtonReducer>) {
        self.store = store
    }
    
    var body: some View {
        GeometryReader { geometry in
            
            let buttonWidth: CGFloat = geometry.size.width - (horizontalPadding * 2)
            
            ScrollView(.vertical, showsIndicators: false) {
                
                VStack(alignment: .leading, spacing: 10) {
                    
                    optionButton(title: "Custom Back Button", width: buttonWidth) {
                        store.send(.customBackButtonTapped)
                    }
                    
                    optionButton(title: "System Back Button", width: buttonWidth) {
                        store.send(.systemBackButtonTapped)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.horizontal], horizontalPadding)
                .padding([.top], 15)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .navBar(
            color: Color.red,
            title: "Back Button",
            toolbarContent: {
                MenuToolbarItem(
                    tapped: {
                        store.send(.menuTapped)
                    }
                )
            }
        )
    }
    
    private func optionButton(title: String, width: CGFloat, tapped: @escaping () -> Void) -> some View {
        CustomButton(
            attributes: CustomButtonAttributes(
                width: width,
                height: 45,
                color: Color.red,
                cornerRadius: 12
            ),
            accessibilityId: nil,
            highlightContent: {
                Text(title)
                    .foregroundStyle(Color.white)
            },
            nonHighlightContent: {
                
            },
            tappedClosure: tapped
        )
    }
}

#Preview {
    NavigationStack {
        BackButtonView(
            store: Store(initialState: BackButtonReducer.State()) {
                BackButtonReducer()
            }
        )
    }
}
