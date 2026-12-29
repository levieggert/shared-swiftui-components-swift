//
//  SharedBackgroundVisibility.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/14/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import SwiftUI

extension ToolbarContent {
    @available(iOS 16.0, *)
    @ToolbarContentBuilder
    public func ifAvailableSharedBackgroundVisibility(_ value: Visibility) -> some ToolbarContent {
        if #available(iOS 26.0, *) {
            sharedBackgroundVisibility(value)
        } else {
            self
        }
    }
}
