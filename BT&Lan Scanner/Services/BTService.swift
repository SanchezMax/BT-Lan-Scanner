//
//  BTService.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 03.02.2026.
//

import CoreBluetooth
import Combine

class BTService: NSObject, CBCentralManagerDelegate, ObservableObject {
    @Published var discoveredPeripherals = [BTPeripheralModel]()
    @Published var isScanning = false
    var centralManager: CBCentralManager!
    
    var errorHandler: (String, String) -> Void = { _, _ in }
    
    var isAvailable: Bool {
        centralManager.state == .poweredOn
    }
    
    private var discoveredPeripheralIds = Set<UUID>()
    
    private var lastUiUpdateById: [UUID: Date] = [:]
    
    private let uiUpdateInterval: TimeInterval = 1
    
    override init() {
        super.init()
        centralManager = CBCentralManager(delegate: self, queue: nil)
    }
    
    func startScan() {
        guard centralManager.state == .poweredOn else { return }
        isScanning = true
        discoveredPeripherals.removeAll()
        discoveredPeripheralIds.removeAll()
        lastUiUpdateById.removeAll()
        
        centralManager.scanForPeripherals(withServices: nil)
    }
    
    func stopScan() {
        isScanning = false
        centralManager.stopScan()
    }
    
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        switch central.state {
        case .unknown:
            print("central.state is .unknown")
            errorHandler("Warning", "An unknown Bluetooth error occured.")
        case .resetting:
            print("central.state is .resetting")
            errorHandler("Warning", "The connection with the system service was momentarily lost..")
        case .unsupported:
            print("central.state is .unsupported")
            errorHandler("Warning", "This device doesn’t support Bluetooth.")
        case .unauthorized:
            print("central.state is .unauthorized")
            errorHandler("Warning", "This application isn’t authorized to use Bluetooth.")
        case .poweredOff:
            print("central.state is .poweredOff")
        case .poweredOn:
            print("central.state is .poweredOn")
        @unknown default:
            print("central.state is unknown")
            errorHandler("Warning", "An unknown Bluetooth error occured.")
        }
    }
    
    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String : Any], rssi RSSI: NSNumber) {
        let now = Date()
        let rssiValue = RSSI.intValue
        
        let name = peripheral.name?.trimmingCharacters(in: .whitespacesAndNewlines)
        let displayName = (name?.isEmpty == false) ? name! : "Unknown Device"
        let status = peripheral.state.description
        let details = advertisementData.mapValues { "\($0)" }
        
        let id = peripheral.identifier
        
        if !discoveredPeripheralIds.contains(id) {
            discoveredPeripherals.append(
                BTPeripheralModel(
                    id: id,
                    name: displayName,
                    rssi: rssiValue,
                    status: status,
                    details: details
                )
            )
            discoveredPeripheralIds.insert(id)
            lastUiUpdateById[id] = now
        } else if let index = discoveredPeripherals.firstIndex(where: { $0.id == id }) {
            let previous = discoveredPeripherals[index]
            
            let lastUpdate = lastUiUpdateById[id] ?? .distantPast
            let isDue = now.timeIntervalSince(lastUpdate) >= uiUpdateInterval
            
            let rssiChangedSignificantly = abs(previous.rssi - rssiValue) >= 3
            let nameChanged = previous.name != displayName
            let statusChanged = previous.status != status
            let detailsChanged = previous.details != details
            
            if isDue || rssiChangedSignificantly || nameChanged || statusChanged || detailsChanged {
                discoveredPeripherals[index].name = displayName
                discoveredPeripherals[index].rssi = rssiValue
                discoveredPeripherals[index].status = status
                discoveredPeripherals[index].details = details
                lastUiUpdateById[id] = now
            }
        }
    }
    
    func centralManager(_ central: CBCentralManager, didFailToConnect peripheral: CBPeripheral, error: (any Error)?) {
        errorHandler("Warning", "A Bluetooth error occured: \(error?.localizedDescription ?? "unknown")")
    }
}

extension CBPeripheralState: @retroactive CustomStringConvertible {
    public var description: String {
        switch self {
        case .disconnected: "disconnected"
        case .connecting: "connecting"
        case .connected: "connected"
        case .disconnecting: "disconnecting"
        @unknown default: "unknown"
        }
    }
}
