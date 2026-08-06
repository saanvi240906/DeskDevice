//
//  DeskDeviceApp.swift
//  DeskDevice
//
//  Created by Saanvi Soin on 06/08/26.
//

import SwiftUI

@main
struct DeskDeviceApp: App {
    @State private var store = InventoryStore()
    var body: some Scene {
        WindowGroup {
           InventoryDashboard()
                .environment(store)
        }
    }
}
