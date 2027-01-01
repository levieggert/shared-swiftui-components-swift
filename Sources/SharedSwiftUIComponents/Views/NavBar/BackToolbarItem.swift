//
//  BackToolbarItem.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/14/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import SwiftUI

@available(iOS 16.0, *)
public struct BackToolbarItem: ToolbarContent {
    
    private static let arrowLeftSystemImageName: String = "arrow.left"
    
    private let tapped: (() -> Void)
    private let image: Image
    private let color: Color
    private let sharedBackgroundVisibility: Visibility
    
    public init(
        tapped: @escaping () -> Void,
        image: Image? = nil,
        color: Color = Color.black,
        sharedBackgroundVisibility: Visibility = AppToolbarItem.defaultBackgroundVisibility
    ) {
        
        self.tapped = tapped
        self.image = image ?? Image(systemName: Self.arrowLeftSystemImageName)
        self.color = color
        self.sharedBackgroundVisibility = sharedBackgroundVisibility
    }
    
    public var body: some ToolbarContent {
        
        AppToolbarItem(
            placement: AppToolbarItem.leadingPlacement,
            viewType: .image(value: image),
            color: color,
            accessibilityId: nil,
            tapped: tapped,
            sharedBackgroundVisibility: sharedBackgroundVisibility
        )
    }
}
