//
//  LANService.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 03.02.2026.
//

import Combine

class LANService: NSObject, MMLANScannerDelegate, ObservableObject {
    @Published var discoveredDevices = [LANDeviceModel]()
    @Published var isScanning = false
    var lanScanner : MMLANScanner!
    
    var errorHandler: (String, String) -> Void = { _, _ in }
    
    var isAvailable: Bool = true
    
    private var discoveredDeviceIpAddresses = Set<String>()
    
    private var lastUiUpdateByIpAddress: [String: Date] = [:]
    
    private let uiUpdateInterval: TimeInterval = 1
    
    override init() {
        super.init()
        lanScanner = MMLANScanner(delegate: self)
    }
    
    func startScan() {
        isScanning = true
        discoveredDevices.removeAll()
        discoveredDeviceIpAddresses.removeAll()
        lastUiUpdateByIpAddress.removeAll()
        
        self.lanScanner.start()
    }
    
    func stopScan() {
        isScanning = false
        self.lanScanner.stop()
    }
    
    func lanScanDidFindNewDevice(_ device: MMDevice!) {
        let now = Date()
        
        let name = device.hostname ?? "Unknown Device"
        let brand = device.brand ?? "Unknown Brand"
        let ipAddress = device.ipAddress ?? "Unknown IP Address"
        let macAddress = device.macAddress ?? "Unknown MAC Address"
        
        if !discoveredDeviceIpAddresses.contains(ipAddress) {
            discoveredDevices.append(
                LANDeviceModel(
                    name: name,
                    brand: brand,
                    ipAddress: ipAddress,
                    macAddress: macAddress
                )
            )
            discoveredDeviceIpAddresses.insert(ipAddress)
            lastUiUpdateByIpAddress[ipAddress] = now
        } else if let index = discoveredDevices.firstIndex(where: { $0.ipAddress == ipAddress }) {
            let previous = discoveredDevices[index]
            
            let lastUpdate = lastUiUpdateByIpAddress[ipAddress] ?? .distantPast
            let isDue = now.timeIntervalSince(lastUpdate) >= uiUpdateInterval
            
            let nameChanged = previous.name != name
            let brandChanged = previous.brand != brand
            let macAddressChanged = previous.macAddress != macAddress
            
            if isDue || nameChanged || brandChanged  || macAddressChanged {
                discoveredDevices[index].name = name
                discoveredDevices[index].brand = brand
                discoveredDevices[index].macAddress = macAddress
                lastUiUpdateByIpAddress[ipAddress] = now
            }
        }
    }
    
    func lanScanDidFinishScanning(with status: MMLanScannerStatus) { }
    
    func lanScanDidFailedToScan() {
        isAvailable = false
        errorHandler("Warning", "An unknown LAN error occured.")
    }
}
