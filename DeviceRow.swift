//
//  DeviceRow.swift
//  DeskDevice
//
//  Created by Saanvi Soin on 06/08/26.
//
import SwiftUI

struct DeviceRow: View {
    @Binding var device: Device
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(device.name)
                    .font(.body)
                    .bold()
                
                Text(device.type)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            
            Toggle("Assigned", isOn: $device.isAssigned)
                .labelsHidden()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    @Previewable @State var device = Device(
        name: "iPad Air",
        type: "Tablet",
        isAssigned: false
    )
    
    return DeviceRow(device: $device)
        .padding()
}

