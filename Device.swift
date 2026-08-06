//
//  Device.swift
//  DeskDevice
//
//  Created by Saanvi Soin on 06/08/26.
//

import Foundation
struct Device:Identifiable {
    let id = UUID()
    var name: String
    var type: String
    var isAssigned: Bool
}
