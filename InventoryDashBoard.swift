
//
//  InventoryDashBoard.swift
//  DeskDevice
//
//  Created by Saanvi Soin on 06/08/26.
//

import SwiftUI

struct InventoryDashboard: View {
    @Environment(InventoryStore.self) private var store 
    
    let gridColumns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    @State private var hideAssigned: Bool = false
    var body: some View {
        @Bindable var store = store
        
        VStack(spacing: 20) {
            
            LazyVGrid(columns: gridColumns, spacing: 16) {
                StatCard(
                    title: "Available",
                    count: store.availableCount
                )
                
                StatCard(
                    title: "Assigned",
                    count: store.assignedCount
                )
            }
            .padding(.horizontal)
            
            FilterToggle(isOn: $hideAssigned)
            .padding(.horizontal)
            
            List {
                ForEach($store.devices) { $device in
                if !hideAssigned || !device.isAssigned {
                DeviceRow(device: $device)
                }
                }
            }
            .listStyle(.plain)
        }
        .padding(.top)
    }
}

#Preview {
    InventoryDashboard()
        .environment(InventoryStore())
}

