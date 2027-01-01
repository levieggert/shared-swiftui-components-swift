//
//  View+DragToReveal.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/14/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import SwiftUI

@available(iOS 17.0, *)
extension View {
    
    @MainActor public func dragToReveal(
        controller: DragToRevealController,
        isEnabled: Bool = true,
        overlayColor: Color? = nil,
        flickVelocityX: CGFloat = 240,
        dragEndAnimation: Animation = .easeOut(duration: 0.3)
    ) -> some View {
        
        modifier(
            DragToRevealModifier(
                controller: controller,
                flickVelocityX: flickVelocityX,
                dragEndAnimation: dragEndAnimation,
                isEnabled: isEnabled,
                overlayColor: overlayColor
            )
        )
    }
}
