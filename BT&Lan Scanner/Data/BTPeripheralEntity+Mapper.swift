//
//  BTPeripheralEntity+Mapper.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 05.02.2026.
//

extension BTPeripheralEntity {
    func toModel() -> BTPeripheralModel {
        return BTPeripheralModel(
            id: UUID(uuidString: self.id!)!,
            name: self.name!,
            rssi: Int(self.rssi),
            status: self.status!,
            details: self.details!
        )
    }
}
