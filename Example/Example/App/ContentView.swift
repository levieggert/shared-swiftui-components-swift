//
//  ContentView.swift
//  Example
//
//  Created by Levi Eggert on 12/30/26.
//

import SwiftUI
import ComposableArchitecture
import SharedSwiftUIComponents

struct ContentView: View {
    
    private let horizontalPadding: CGFloat = 30
    
    let store: StoreOf<ContentReducer>
    
    init(store: StoreOf<ContentReducer>) {
        self.store = store
    }
    
    var body: some View {
        GeometryReader { geometry in
            
            let buttonWidth: CGFloat = geometry.size.width - (horizontalPadding * 2)
            
            ScrollView(.vertical, showsIndicators: false) {
                
                VStack(alignment: .leading, spacing: 15) {
                    
                    Text("Shared SwiftUI Components")
                        .foregroundStyle(Color.primary)
                    
                    CustomButton(
                        attributes: CustomButtonAttributes(
                            width: buttonWidth,
                            height: 45,
                            color: Color.red,
                            cornerRadius: 12
                        ),
                        accessibilityId: nil,
                        highlightContent: {
                            Text("Custom Button")
                                .foregroundStyle(Color.white)
                        },
                        nonHighlightContent: {
                            
                        },
                        tappedClosure: {
                            store.send(.customButtonTapped)
                        }
                    )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.horizontal], horizontalPadding)
                .padding([.top], 15)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .navigationBarTitleDisplayMode(.inline)
        .navBar(
            color: Color.red,
            title: "Components",
            toolbarContent: {
                MenuToolbarItem(
                    image: Image(systemName: "line.3.horizontal"),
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
        ContentView(
            store: Store(initialState: ContentReducer.State()) {
                ContentReducer()
            }
        )
    }
}
