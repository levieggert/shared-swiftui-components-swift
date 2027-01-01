//
//  CustomButtonAttributesTests.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/30/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import CoreGraphics
import Testing
@testable import SharedSwiftUIComponents

struct CustomButtonAttributesTests {
    
    @Test(arguments: [0.5, 45, 300] as [CGFloat])
    func validDimensionsAreKept(value: CGFloat) {
        
        #expect(CustomButtonAttributes(width: value).width == value)
        #expect(CustomButtonAttributes(height: value).height == value)
    }
    
    @Test(arguments: [nil, 0, -60, .infinity, -.infinity, .nan] as [CGFloat?])
    func invalidDimensionsAreIgnored(value: CGFloat?) {
        
        #expect(CustomButtonAttributes(width: value).width == nil)
        #expect(CustomButtonAttributes(height: value).height == nil)
    }
    
    @Test
    func widthAndHeightAreValidatedIndependently() {
        
        let invalidWidth = CustomButtonAttributes(width: -60, height: 45)
        
        #expect(invalidWidth.width == nil)
        #expect(invalidWidth.height == 45)
        
        let invalidHeight = CustomButtonAttributes(width: 300, height: -60)
        
        #expect(invalidHeight.width == 300)
        #expect(invalidHeight.height == nil)
    }
}
