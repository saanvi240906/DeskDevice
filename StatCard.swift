//
//  StatCard.swift
//  DeskDevice
//
//  Created by Saanvi Soin on 06/08/26.
//

import SwiftUI
struct StatCard: View {
    let title: String
    let count: Int
    var body: some View {
        VStack(spacing: 8){
            Text(title)
                .font(.subheadline)
                .foregroundStyle(Color.secondary)
            Text("\(count)")
                .font(.title2)
                .bold()
        }
        .cardStyle()
    }
}
#Preview {
 StatCard(title: "Available", count: 2)
        .padding()
}
