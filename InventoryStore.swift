//
//  InventoryStore.swift
//  DeskDevice
//
//  Created by Saanvi Soin on 06/08/26.
//

import Foundation
import Observation
 @Observable
class InventoryStore{
    var devices: [Device] = [
        Device(name: "MacBook Pro 16", type: "Laptop", isAssigned: true),
        Device(name: "iPad Air", type: "Tablet", isAssigned: false),
        Device(name: "iPhone 15", type: "Phone", isAssigned: true),
        Device(name: "Magic Mouse", type: "Accessory", isAssigned: false),
    ]
    
    var availableCount: Int {
        return devices.filter{!$0.isAssigned}.count
    }
    var assignedCount: Int {
        return devices.filter{$0.isAssigned}.count
    }
}

