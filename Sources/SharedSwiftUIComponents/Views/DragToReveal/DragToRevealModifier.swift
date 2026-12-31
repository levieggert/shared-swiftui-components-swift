//
//  DragToRevealModifier.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/14/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import SwiftUI

@available(iOS 17.0, *)
@MainActor
public struct DragToRevealModifier: ViewModifier {
    
    private enum DragAxis {
        case horizontal
        case vertical
    }
    
    private let controller: DragToRevealController
    private let flickVelocityX: CGFloat
    private let dragEndAnimation: Animation
    private let isEnabled: Bool
    private let minimumDragDistance: CGFloat = 10
    
    @State private var dragOffset: CGSize = .zero
    @State private var dragAxis: DragAxis?
    
    public init(
        controller: DragToRevealController,
        flickVelocityX: CGFloat,
        dragEndAnimation: Animation,
        isEnabled: Bool = true
    ) {
        
        self.controller = controller
        self.flickVelocityX = flickVelocityX
        self.dragEndAnimation = dragEndAnimation
        self.isEnabled = isEnabled
    }
    
    private var minimumOffsetX: CGFloat {
        controller.minimumOffsetX
    }
    
    private var maximumOffsetX: CGFloat {
        controller.maximumOffsetX
    }
    
    private var restingOffsetX: CGFloat {
        clampOffsetX(offsetX: controller.offsetX)
    }
    
    private var offsetX: CGFloat {
        clampOffsetX(offsetX: restingOffsetX + dragOffset.width)
    }
    
    private var isDragEnabled: Bool {
        isEnabled || controller.isRevealed
    }
    
    private var isDraggingHorizontally: Bool {
        dragAxis == .horizontal
    }
    
    public func body(content: Content) -> some View {
        
        content
            .scrollDisabled(isDraggingHorizontally)
            .offset(
                x: offsetX,
                y: 0
            )
            .animation(isDraggingHorizontally ? nil : dragEndAnimation, value: offsetX)
            .simultaneousGesture(
                DragGesture(minimumDistance: minimumDragDistance)
                    .onChanged { value in
                        
                        lockDragAxisIfNeeded(translation: value.translation)
                        
                        guard isDraggingHorizontally else {
                            return
                        }
                        
                        dragOffset = value.translation
                    }
                    .onEnded { value in
                        
                        let wasDraggingHorizontally: Bool = isDraggingHorizontally
                        
                        dragAxis = nil
                        
                        guard wasDraggingHorizontally else {
                            return
                        }
                        
                        completeDrag(
                            translationWidth: value.translation.width,
                            velocityX: value.velocity.width
                        )
                    },
                including: isDragEnabled ? .all : .subviews
            )
            .onChange(of: isDragEnabled) { _, isDragEnabled in
                
                guard !isDragEnabled else {
                    return
                }
                
                dragAxis = nil
                dragOffset = .zero
            }
    }
    
    private func lockDragAxisIfNeeded(translation: CGSize) {
        
        guard dragAxis == nil else {
            return
        }
        
        dragAxis = abs(translation.width) > abs(translation.height) ? .horizontal : .vertical
    }
    
    private func completeDrag(translationWidth: CGFloat, velocityX: CGFloat) {
        
        let endedOffsetX: CGFloat = clampOffsetX(offsetX: restingOffsetX + translationWidth)
        let shouldReveal: Bool
        
        if velocityX <= -flickVelocityX {
            shouldReveal = false
        }
        else if velocityX >= flickVelocityX {
            shouldReveal = true
        }
        else {
            shouldReveal = endedOffsetX > (minimumOffsetX + maximumOffsetX) / 2
        }
        
        if shouldReveal {
            controller.reveal()
        }
        else {
            controller.hide()
        }
        
        dragOffset = .zero
    }
    
    private func clampOffsetX(offsetX: CGFloat) -> CGFloat {
        min(max(offsetX, minimumOffsetX), maximumOffsetX)
    }
}
