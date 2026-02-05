//
//  LANDeviceModel.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 04.02.2026.
//

struct LANDeviceModel: Identifiable {
    var id: String {
        get {
            ipAddress
        }
    }
    var name: String
    var brand: String
    var ipAddress: String
    var macAddress: String
}
