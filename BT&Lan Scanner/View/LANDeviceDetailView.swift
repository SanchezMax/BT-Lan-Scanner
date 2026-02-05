//
//  LANDeviceDetailView.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 04.02.2026.
//

import SwiftUI

struct LANDeviceDetailView: View {
    let device: LANDeviceModel
    
    var body: some View {
        List {
            CustomTextView("IP Address:", device.ipAddress)
            CustomTextView("MAC Address:", device.macAddress)
            CustomTextView("Brand:", device.brand)
        }
        .navigationTitle(device.name)
    }
}
