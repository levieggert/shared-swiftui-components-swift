//
//  CustomButtonView.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import SwiftUI
import ComposableArchitecture
import SharedSwiftUIComponents

struct CustomButtonView: View {
    
    private let horizontalPadding: CGFloat = 30
    
    let store: StoreOf<CustomButtonReducer>
    
    init(store: StoreOf<CustomButtonReducer>) {
        self.store = store
    }
    
    var body: some View {
        GeometryReader { geometry in
            
            let buttonWidth: CGFloat = geometry.size.width - (horizontalPadding * 2)
            
            ScrollView(.vertical, showsIndicators: false) {
                
                VStack(alignment: .leading, spacing: 10) {
                    
                    exampleButton(
                        title: "Filled",
                        titleColor: Color.white,
                        attributes: CustomButtonAttributes(
                            width: buttonWidth,
                            height: 45,
                            color: Color.red,
                            cornerRadius: 12
                        )
                    )
                    
                    exampleButton(
                        title: "Bordered",
                        titleColor: Color.red,
                        attributes: CustomButtonAttributes(
                            width: buttonWidth,
                            height: 45,
                            cornerRadius: 12,
                            borderColor: Color.red,
                            borderWidth: 2
                        )
                    )
                    
                    exampleButton(
                        title: "Sized to content",
                        titleColor: Color.white,
                        attributes: CustomButtonAttributes(
                            backgroundHorizontalPadding: 20,
                            backgroundVerticalPadding: 10,
                            color: Color.red,
                            cornerRadius: 12
                        )
                    )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.horizontal], horizontalPadding)
                .padding([.top], 15)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .navBar(
            color: Color.red,
            title: "Custom Button",
            toolbarContent: {
                MenuToolbarItem(
                    tapped: {
                        store.send(.menuTapped)
                    }
                )
            }
        )
    }
    
    private func exampleButton(title: String, titleColor: Color, attributes: CustomButtonAttributes) -> some View {
        CustomButton(
            attributes: attributes,
            accessibilityId: nil,
            highlightContent: {
                Text(title)
                    .foregroundStyle(titleColor)
            },
            nonHighlightContent: {
                
            },
            tappedClosure: nil
        )
    }
}

#Preview {
    NavigationStack {
        CustomButtonView(
            store: Store(initialState: CustomButtonReducer.State()) {
                CustomButtonReducer()
            }
        )
    }
}
