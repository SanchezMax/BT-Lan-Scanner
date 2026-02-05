//
//  ScanResultListView.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 04.02.2026.
//

import SwiftUI

struct ScanResultListView: View {
    @Binding var btScanning: Bool
    @Binding var lanScanning: Bool
    
    @State private var searchString: String = ""
    
    let btDevices: [BTPeripheralModel]
    let lanDevices: [LANDeviceModel]
    
    var filteredBtDevices: [BTPeripheralModel] {
        if searchString.isEmpty {
            btDevices
        } else {
            btDevices.filter { $0.name.contains(searchString) }
        }
    }
    
    var filteredLanDevices: [LANDeviceModel] {
        if searchString.isEmpty {
            lanDevices
        } else {
            lanDevices.filter { $0.name.contains(searchString) }
        }
    }
    
    init(btScanning: Binding<Bool> = .constant(false), lanScanning: Binding<Bool> = .constant(false), btDevices: [BTPeripheralModel], lanDevices: [LANDeviceModel]) {
        self._btScanning = btScanning
        self._lanScanning = lanScanning
        self.btDevices = btDevices
        self.lanDevices = lanDevices
    }
    
    var body: some View {
        List {
            if !filteredBtDevices.isEmpty {
                Section {
                    ForEach(filteredBtDevices) { device in
                        NavigationLink {
                            BTPeripheralDetailView(device: device)
                        } label: {
                            ListRowView(
                                primaryText: device.name,
                                secondaryText: device.id.uuidString,
                                bottomLeadingText: "RSSI: \(device.rssi)",
                                bottomTrailingText: device.status.capitalized
                            )
                        }
                    }
                } header: {
                    HeaderWithLoading(isLoading: $btScanning, text: "BT devices")
                }
            }
            
            if !filteredLanDevices.isEmpty {
                Section {
                    ForEach(filteredLanDevices) { device in
                        NavigationLink {
                            LANDeviceDetailView(device: device)
                        } label: {
                            ListRowView(
                                primaryText: device.name,
                                secondaryText: device.macAddress,
                                bottomLeadingText: device.brand,
                                bottomTrailingText: device.ipAddress
                            )
                        }
                    }
                } header: {
                    HeaderWithLoading(isLoading: $lanScanning, text: "LAN devices")
                }
            }
        }
        .searchable(text: $searchString)
    }
}
