//
//  BTPeripheralDetailView.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 04.02.2026.
//

import SwiftUI

struct BTPeripheralDetailView: View {
    let device: BTPeripheralModel
    
    var body: some View {
        List {
            CustomTextView("UUID:", device.id.uuidString)
            CustomTextView("RSSI:", device.rssi.description)
            CustomTextView("Status:", device.status.capitalized)
            
            Section {
                ForEach(device.details.sorted(by: >), id: \.key) { CustomTextView($0, $1) }
            }
        }
        .navigationTitle(device.name)
    }
}
