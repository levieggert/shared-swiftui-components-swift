//
//  CustomButtonAttributes.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/1/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import Foundation
import SwiftUI

public struct CustomButtonAttributes {
    
    public let width: CGFloat?
    public let height: CGFloat?
    public let backgroundHorizontalPadding: CGFloat?
    public let backgroundVerticalPadding: CGFloat?
    public let color: Color
    public let cornerRadius: CGFloat
    public let borderColor: Color
    public let borderWidth: CGFloat
    
    public init(
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        backgroundHorizontalPadding: CGFloat? = nil,
        backgroundVerticalPadding: CGFloat? = nil,
        color: Color = Color.clear,
        cornerRadius: CGFloat = 0,
        borderColor: Color = Color.clear,
        borderWidth: CGFloat = 0
    ) {
        
        self.width = width
        self.height = height
        self.backgroundHorizontalPadding = backgroundHorizontalPadding
        self.backgroundVerticalPadding = backgroundVerticalPadding
        self.color = color
        self.cornerRadius = cornerRadius
        self.borderColor = borderColor
        self.borderWidth = borderWidth
    }
}
