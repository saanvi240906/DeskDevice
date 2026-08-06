//
//  CardStyle.swift
//  DeskDevice
//
//  Created by Saanvi Soin on 06/08/26.
//

import SwiftUI

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
extension View {
    public func cardStyle() -> some View {
        modifier(CardStyle())
    }
}


