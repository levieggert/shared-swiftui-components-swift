//
//  OptionalHorizontalPadding.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/1/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import SwiftUI

extension View {
    @ViewBuilder
    public func optionalHorizontalPoadding(_ value: CGFloat?) -> some View {
        if let value = value {
            padding([.horizontal], value)
        } else {
            self
        }
    }
}
