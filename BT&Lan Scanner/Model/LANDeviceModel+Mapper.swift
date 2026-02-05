//
//  LANDeviceModel+Mapper.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 05.02.2026.
//

import CoreData

extension LANDeviceModel {
    func toEntity(with context: NSManagedObjectContext) -> LANDeviceEntity {
        let device = getEntityFromDB(by: self.ipAddress, with: context) ?? LANDeviceEntity(context: context)
        device.brand = self.brand
        device.ipAddress = self.ipAddress
        device.macAddress = self.macAddress
        device.name = self.name
        return device
    }
    
    private func getEntityFromDB(by ipAddress: String, with context: NSManagedObjectContext) -> LANDeviceEntity? {
        let request = LANDeviceEntity.fetchRequest()
        request.fetchLimit = 1
        request.predicate = NSPredicate(format: "ipAddress = %@", ipAddress)
        
        guard
            let devices = try? context.fetch(request),
            !devices.isEmpty
        else { return nil }
        
        return devices[0]
    }
}
