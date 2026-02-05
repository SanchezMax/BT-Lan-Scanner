//
//  BTPeripheralModel.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 04.02.2026.
//

struct BTPeripheralModel: Identifiable {
    let id: UUID
    var name: String
    var rssi: Int
    var status: String
    var details: [String : String]
}
