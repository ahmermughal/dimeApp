//
//  WidgetHelper.swift
//  dime
//
//  Created by Ahmer Mughal on 11.05.25.
//
import SwiftUI
import WidgetKit

@available(iOS 16.0, *)
struct ConditionalAccentMask: ViewModifier {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.widgetRenderingMode) private var widgetRendering
    
    func body(content: Content) -> some View {
        if widgetRendering == .accented {
            content
                .luminanceToAlpha()
                .widgetAccentable()
        } else {
            content
        }
    }
}

extension View {
    @ViewBuilder
    func accentMaskIfAvailable() -> some View {
        if #available(iOS 16.0, *) {
            self.modifier(ConditionalAccentMask())
        } else {
            self
        }
    }
}
