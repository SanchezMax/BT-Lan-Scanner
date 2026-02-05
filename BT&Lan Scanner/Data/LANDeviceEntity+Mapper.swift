//
//  LANDeviceEntity+Mapper.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 05.02.2026.
//


extension LANDeviceEntity {
    func toModel() -> LANDeviceModel {
        return LANDeviceModel(
            name: self.name!,
            brand: self.brand!,
            ipAddress: self.ipAddress!,
            macAddress: self.macAddress!
        )
    }
}