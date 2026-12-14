//
//  DragToRevealController.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/14/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import Foundation
import Observation

@available(iOS 17.0, *)
@MainActor
@Observable
public final class DragToRevealController {
    
    public let minimumOffsetX: CGFloat
    public let maximumOffsetX: CGFloat
    
    public private(set) var offsetX: CGFloat
    
    public init(minimumOffsetX: CGFloat = 0, maximumOffsetX: CGFloat) {
        
        self.minimumOffsetX = minimumOffsetX
        self.maximumOffsetX = max(minimumOffsetX, maximumOffsetX)
        self.offsetX = minimumOffsetX
    }
    
    public var isRevealed: Bool {
        offsetX >= maximumOffsetX
    }
    
    public func reveal() {
        offsetX = maximumOffsetX
    }
    
    public func hide() {
        offsetX = minimumOffsetX
    }
    
    public func toggle() {
        isRevealed ? hide() : reveal()
    }
}
