//
//  MenuToolbarItem.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/14/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import SwiftUI

@available(iOS 16.0, *)
public struct MenuToolbarItem: ToolbarContent {
    
    private let image: Image
    private let tapped: (() -> Void)
    private let color: Color
    
    public init(image: Image, tapped: @escaping () -> Void, color: Color = Color.black) {
        
        self.image = image
        self.tapped = tapped
        self.color = color
    }
    
    public var body: some ToolbarContent {
        
        AppToolbarItem(
            placement: AppToolbarItem.leadingPlacement,
            viewType: .image(value: image),
            color: color,
            accessibilityId: nil,
            tapped: tapped
        )
    }
}
