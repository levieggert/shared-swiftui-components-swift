//
//  AppToolbarItem.swift
//  SharedSwiftUIComponents
//
//  Created by Levi Eggert on 12/14/26.
//  Copyright © 2026 Levi Eggert. All rights reserved.
//

import SwiftUI

@available(iOS 16.0, *)
public struct AppToolbarItem: ToolbarContent {
    
    public static let defaultBackgroundVisibility: Visibility = .hidden
    
    private static let minSize: CGFloat = 40
    
    public enum ViewType: Sendable {
        case image(value: Image)
        case imageName(value: String)
        case text(value: String)
    }
    
    private let placement: ToolbarItemPlacement
    private let viewType: ViewType
    private let color: Color?
    private let accessibilityId: String?
    private let tapped: (() -> Void)
    private let sharedBackgroundVisibility: Visibility
    
    public init(
        placement: ToolbarItemPlacement,
        viewType: ViewType,
        color: Color?,
        accessibilityId: String?,
        tapped: @escaping (() -> Void),
        sharedBackgroundVisibility: Visibility = Self.defaultBackgroundVisibility
    ) {
        
        self.placement = placement
        self.viewType = viewType
        self.color = color
        self.accessibilityId = accessibilityId
        self.tapped = tapped
        self.sharedBackgroundVisibility = sharedBackgroundVisibility
    }
    
    public var body: some ToolbarContent {
        
        ToolbarItem(placement: placement) {
            
            Button(action: {
                
                tapped()
            }) {
                
                switch viewType {
                
                case .image(let value):
                    renderImage(image: value)
                
                case .imageName(let value):
                    renderImage(image: Image(value))
                
                case .text(let value):
                    Text(value)
                        .foregroundColor(color)
                }
            }
            .accessibilityIdentifier(accessibilityId ?? "")
            .buttonStyle(.borderless)
        }
        .ifAvailableSharedBackgroundVisibility(sharedBackgroundVisibility)
    }
    
    @ViewBuilder private func renderImage(image: Image) -> some View {
        
        image
            .renderingMode(.template)
            .foregroundColor(color)
            .frame(minWidth: Self.minSize, minHeight: Self.minSize)
    }
}

@available(iOS 16.0, *)
extension AppToolbarItem {
    public static var leadingPlacement: ToolbarItemPlacement {
        
        if #available(iOS 17.0, *) {
            return .topBarLeading
        }
        
        return .navigationBarLeading
    }
    
    public static var trailingPlacement: ToolbarItemPlacement {
        
        if #available(iOS 17.0, *) {
            return .topBarTrailing
        }
        
        return .navigationBarTrailing
    }
}
