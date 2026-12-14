//
//  AppNavBar.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/14/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import SwiftUI

extension View {
    
    @available(iOS 16.0, *)
    public func navBar<Content: ToolbarContent>(
        color: Color,
        title: String?,
        backItem: BackToolbarItem? = nil,
        @ToolbarContentBuilder toolbarContent: () -> Content = { AppToolbarItem?.none }
    ) -> some View {
        
        navigationTitle(title ?? "")
            .navigationBarBackButtonHidden(true)
            .toolbarBackground(color, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                
                if let backItem = backItem {
                    
                    backItem
                }
                
                toolbarContent()
            }
    }
}
