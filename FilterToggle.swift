//
//  FilterToggle.swift
//  DeskDevice
//
//  Created by Saanvi Soin on 06/08/26.
//
import SwiftUI

struct FilterToggle: View {
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            Text("Inventory List")
                .font(.headline)
            
            Spacer()
            
            Toggle("Hide Assigned", isOn: $isOn)
                .labelsHidden()
            
            Text("Hide Assigned")
                .font(.subheadline)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    @Previewable @State var isOn = false
    
    return FilterToggle(isOn: $isOn)
        .padding()
}

