//
//  BTPeripheralModel+Mapper.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 05.02.2026.
//

import CoreData

extension BTPeripheralModel {
    func toEntity(with context: NSManagedObjectContext) -> BTPeripheralEntity {
        let peripheral = getEntityFromDB(by: self.id.uuidString, with: context) ?? BTPeripheralEntity(context: context)
        peripheral.id = self.id.uuidString
        peripheral.name = self.name
        peripheral.status = self.status
        peripheral.rssi = Int32(self.rssi)
        peripheral.details = self.details
        return peripheral
    }
    
    private func getEntityFromDB(by id: String, with context: NSManagedObjectContext) -> BTPeripheralEntity? {
        let request = BTPeripheralEntity.fetchRequest()
        request.fetchLimit = 1
        request.predicate = NSPredicate(format: "id = %@", id)
        
        guard
            let peripherals = try? context.fetch(request),
            !peripherals.isEmpty
        else { return nil }
        
        return peripherals[0]
    }
}
